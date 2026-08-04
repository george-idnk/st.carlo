import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/event_provider.dart';
import '../../widgets/byzantine_header.dart';
import '../../widgets/event_card.dart';
import 'widgets/add_edit_event_sheet.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final eventProvider = context.watch<EventProvider>();
    final isAdmin = context.watch<AuthProvider>().isAdminLoggedIn;
    final dayEvents = eventProvider.eventsForDay(_selectedDay);
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text('روزنامة الكنيسة'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(16),
          child: ByzantineHeader(height: 16),
        ),
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
              backgroundColor: AppColors.royalGold,
              child: const Icon(Icons.add, color: AppColors.deepRoyalBlue),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => AddEditEventSheet(initialDate: _selectedDay),
              ),
            )
          : null,
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(14),
            child: TableCalendar(
              locale: 'ar',
              firstDay: DateTime.now().subtract(const Duration(days: 365)),
              lastDay: DateTime.now().add(const Duration(days: 365)),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              eventLoader: eventProvider.eventsForDay,
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: AppColors.royalGold.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: const BoxDecoration(
                  color: AppColors.deepRoyalBlue,
                  shape: BoxShape.circle,
                ),
                markerDecoration: const BoxDecoration(
                  color: AppColors.deepRed,
                  shape: BoxShape.circle,
                ),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: AppTextStyles.title(onSurface),
              ),
              onDaySelected: (selected, focused) {
                setState(() {
                  _selectedDay = selected;
                  _focusedDay = focused;
                });
              },
            ),
          ),
          Expanded(
            child: dayEvents.isEmpty
                ? Center(
                    child: Text('لا توجد مواعيد في هذا اليوم',
                        style: AppTextStyles.body(onSurface.withValues(alpha: 0.6))),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    itemCount: dayEvents.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final event = dayEvents[i];
                      return EventCard(
                        event: event,
                        isAdmin: isAdmin,
                        onEdit: () => showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => AddEditEventSheet(existingEvent: event),
                        ),
                        onDelete: () => context.read<EventProvider>().deleteEvent(event.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
