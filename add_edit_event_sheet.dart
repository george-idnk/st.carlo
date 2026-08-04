import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../models/church_event.dart';
import '../../../providers/auth_provider.dart';
import '../../../providers/event_provider.dart';

/// نموذج إضافة/تعديل موعد - متاح فقط لأب الرعية (Admin)
class AddEditEventSheet extends StatefulWidget {
  final DateTime? initialDate;
  final ChurchEvent? existingEvent;

  const AddEditEventSheet({super.key, this.initialDate, this.existingEvent});

  @override
  State<AddEditEventSheet> createState() => _AddEditEventSheetState();
}

class _AddEditEventSheetState extends State<AddEditEventSheet> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  late DateTime _date;
  late TimeOfDay _time;
  EventType _type = EventType.other;
  Color _color = EventType.other.defaultColor;
  final Set<int> _reminders = {60};

  @override
  void initState() {
    super.initState();
    final e = widget.existingEvent;
    _date = e?.dateTime ?? widget.initialDate ?? DateTime.now();
    _time = TimeOfDay.fromDateTime(e?.dateTime ?? DateTime.now());
    if (e != null) {
      _titleController.text = e.title;
      _descController.text = e.description ?? '';
      _type = e.type;
      _color = e.color;
      _reminders
        ..clear()
        ..addAll(e.reminderMinutesBefore);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final adminUid = context.read<AuthProvider>().admin?.uid ?? 'admin';

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: onSurface.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(widget.existingEvent == null ? 'إضافة موعد جديد' : 'تعديل الموعد',
                  style: AppTextStyles.headline(onSurface)),
              const SizedBox(height: 18),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'عنوان الموعد'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'الوصف (اختياري)'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<EventType>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'نوع النشاط'),
                items: EventType.values
                    .map((t) => DropdownMenuItem(value: t, child: Text(t.labelAr)))
                    .toList(),
                onChanged: (v) => setState(() {
                  _type = v!;
                  _color = v.defaultColor;
                }),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('التاريخ: ${_date.year}/${_date.month}/${_date.day}'),
                      trailing: const Icon(Icons.calendar_today, size: 18),
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _date,
                          firstDate: DateTime.now().subtract(const Duration(days: 30)),
                          lastDate: DateTime.now().add(const Duration(days: 730)),
                        );
                        if (picked != null) setState(() => _date = picked);
                      },
                    ),
                  ),
                ],
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('الوقت: ${_time.format(context)}'),
                trailing: const Icon(Icons.access_time, size: 18),
                onTap: () async {
                  final picked = await showTimePicker(context: context, initialTime: _time);
                  if (picked != null) setState(() => _time = picked);
                },
              ),
              const SizedBox(height: 8),
              Text('لون النشاط', style: AppTextStyles.bodyBold(onSurface)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                children: [
                  AppColors.deepRoyalBlue,
                  AppColors.royalGold,
                  AppColors.deepRed,
                  AppColors.woodBrown,
                  AppColors.royalBlue,
                ].map((c) {
                  final selected = c.toARGB32() == _color.toARGB32();
                  return GestureDetector(
                    onTap: () => setState(() => _color = c),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: c,
                      child: selected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              Text('التذكير قبل', style: AppTextStyles.bodyBold(onSurface)),
              Wrap(
                spacing: 8,
                children: [
                  _reminderChip(60, 'ساعة'),
                  _reminderChip(180, '3 ساعات'),
                  _reminderChip(1440, 'يوم'),
                ],
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_titleController.text.trim().isEmpty) return;
                    final dt = DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);
                    final provider = context.read<EventProvider>();
                    if (widget.existingEvent == null) {
                      await provider.addEvent(ChurchEvent(
                        id: '',
                        title: _titleController.text.trim(),
                        description: _descController.text.trim().isEmpty
                            ? null
                            : _descController.text.trim(),
                        dateTime: dt,
                        type: _type,
                        colorValue: _color.toARGB32(),
                        reminderMinutesBefore: _reminders.toList(),
                        createdBy: adminUid,
                      ));
                    } else {
                      await provider.updateEvent(ChurchEvent(
                        id: widget.existingEvent!.id,
                        title: _titleController.text.trim(),
                        description: _descController.text.trim().isEmpty
                            ? null
                            : _descController.text.trim(),
                        dateTime: dt,
                        type: _type,
                        colorValue: _color.toARGB32(),
                        reminderMinutesBefore: _reminders.toList(),
                        createdBy: widget.existingEvent!.createdBy,
                      ));
                    }
                    if (context.mounted) Navigator.pop(context);
                  },
                  child: const Text('حفظ الموعد'),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _reminderChip(int minutes, String label) {
    final selected = _reminders.contains(minutes);
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (v) => setState(() => v ? _reminders.add(minutes) : _reminders.remove(minutes)),
      selectedColor: AppColors.royalGold.withValues(alpha: 0.3),
    );
  }
}
