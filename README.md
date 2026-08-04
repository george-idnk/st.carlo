# تطبيق كنيسة الروم الملكيين الكاثوليك

تطبيق Flutter + Firebase احترافي لرعية كنيسة الروم الملكيين الكاثوليك، بتصميم بيزنطي حديث وبسيط.

## بنية المشروع

```
lib/
  core/
    theme/        # الألوان، الخطوط، الثيم الفاتح/الداكن
    routes/
    constants/
  models/          # ChurchEvent, PrayerRequest, PrayerText, DailyReading, GalleryPhoto, AppUser
  services/        # طبقة Firebase: Auth, Firestore, Storage, Messaging
  providers/       # إدارة الحالة عبر Provider (Theme, Locale, Auth, Events, Prayers, Readings, Gallery)
  widgets/         # عناصر مشتركة: ByzantineHeader (الزخرفة العلوية), EventCard, SectionCard, ...
  screens/
    splash/        home/        calendar/        prayer_request/
    gallery/       prayers/     readings/         settings/
    about/         auth/ (تسجيل دخول الأب)        admin/ (لوحة الإدارة)
```

Clean Architecture مبسّطة: **Models ← Services (Firebase) ← Providers (State) ← Screens (UI)**

## خطوات التشغيل

### 1. المتطلبات
- Flutter SDK 3.3+ 
- حساب Firebase

### 2. تثبيت الحزم
```bash
flutter pub get
```

### 3. ربط Firebase
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
هذا يولّد `lib/firebase_options.dart` الحقيقي (الملف الحالي هو نائب placeholder) ويضيف
`google-services.json` و `GoogleService-Info.plist`.

فعّل هذه الخدمات من Firebase Console:
- **Authentication** → تفعيل تسجيل الدخول بالبريد وكلمة المرور (لحساب الأب فقط)
- **Cloud Firestore** → إنشاء قاعدة بيانات، ثم نشر القواعد من `firestore.rules`
- **Storage** → لتخزين صور المعرض، نشر القواعد من `storage.rules`
- **Cloud Messaging** → للإشعارات

```bash
firebase deploy --only firestore:rules,storage:rules
```

### 4. إنشاء حساب أب الرعية (Admin)
1. أنشئ مستخدماً من Firebase Console → Authentication (بريد + كلمة مرور)
2. في Firestore، أنشئ وثيقة يدوياً:
   `admins/{uid}` → `{ email, displayName, isAdmin: true }`
   حيث `{uid}` هو معرّف المستخدم الذي أنشأته.

### 5. تشغيل التطبيق
```bash
flutter run
```

## القراءات اليومية (الطقس البيزنطي)

قسم `DailyReading` (`lib/models/daily_reading.dart`) و `ReadingProvider` جاهزان حالياً بمحتوى نائب
(placeholder). لا يوجد حالياً مصدر عام موثوق ومهيكل لقراءات الروم الملكيين الكاثوليك اليومية
يمكن استدعاؤه تلقائياً، لذا الخيار المقترح:

- **الخيار أ (موصى به):** الأب أو المسؤول يُدخل يدوياً كل صباح (أو مسبقاً لأسبوع كامل) القراءات
  عبر لوحة الإدارة إلى مجموعة Firestore `daily_readings/{yyyy-MM-dd}` — الكود جاهز للربط بها،
  فقط استبدل جسم `ReadingProvider.loadToday()` باستعلام Firestore بدل `DailyReading.placeholder`.
- **الخيار ب:** ربط API خارجي لاحقاً إن توفر مصدر رسمي (مثال: موقع أبرشية أو مطرانية توفر تغذية JSON)
  عبر استبدال نفس الدالة باستدعاء http.

## الإشعارات (Firebase Cloud Messaging)

الإرسال الفعلي للإشعارات (عند إضافة موعد، أو نشر آية تشجيعية) يجب أن يتم من طرف الخادم عبر
**Cloud Functions** تستمع لأحداث Firestore (`onCreate` على `events`، أو استدعاء مباشر من
لوحة الإدارة) ثم ترسل عبر Admin SDK إلى الموضوع المناسب (`general`, `youth`, `mass_reminders`...).
مثال مبسّط لدالة (يُضاف في مجلد `functions/` منفصل بمشروع Firebase):

```js
exports.onNewEvent = functions.firestore
  .document('events/{eventId}')
  .onCreate(async (snap) => {
    const event = snap.data();
    await admin.messaging().send({
      topic: 'general',
      notification: {
        title: 'موعد جديد',
        body: `${event.title} - ${new Date(event.dateTime.toDate()).toLocaleString('ar')}`,
      },
    });
  });
```

جدولة التذكيرات (قبل ساعة / 3 ساعات / يوم حسب `reminderMinutesBefore`) تحتاج دالة مجدولة
(Cloud Scheduler + Pub/Sub) تفحص الفعاليات القادمة كل بضع دقائق.

## الخطوات التالية المقترحة

- [ ] استبدال `firebase_options.dart` بالملف الحقيقي عبر `flutterfire configure`
- [ ] رفع خط Cairo الفعلي إلى `assets/fonts/` (أو الإبقاء على `google_fonts` الذي يجلبه تلقائياً)
- [ ] إعداد Cloud Functions لإرسال الإشعارات وجدولة التذكيرات
- [ ] تفعيل `image_picker` فعلياً في `GalleryScreen` و `AdminDashboardScreen` لرفع الصور
- [ ] إضافة `flutter_localizations` وملفات ترجمة `.arb` عند تفعيل الإنجليزية بالكامل
- [ ] ربط مصدر القراءات اليومية الرسمي (انظر القسم أعلاه)
- [ ] اختبار قواعد أمان Firestore/Storage جيداً قبل الإطلاق
