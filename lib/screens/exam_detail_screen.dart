import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../utils/date_formatter.dart';
import '../widgets/detail_row.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    final Color accent = isPast ? Colors.grey.shade600 : Colors.green.shade700;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.menu_book, color: accent, size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            exam.subjectName,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    DetailRow(
                      icon: Icons.calendar_today,
                      label: 'Датум',
                      value:
                          '${DateFormatter.formatDate(exam.dateTime)} (${DateFormatter.weekday(exam.dateTime)})',
                    ),
                    DetailRow(
                      icon: Icons.access_time,
                      label: 'Време',
                      value: DateFormatter.formatTime(exam.dateTime),
                    ),
                    DetailRow(
                      icon: Icons.meeting_room,
                      label: exam.rooms.length > 1 ? 'Простории' : 'Просторија',
                      value: exam.rooms.join(', '),
                    ),
                    DetailRow(
                      icon: isPast ? Icons.check_circle : Icons.schedule,
                      label: 'Статус',
                      value: isPast ? 'Поминат' : 'Претстоен',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: isPast ? Colors.grey.shade200 : Colors.green.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.hourglass_bottom, color: accent, size: 40),
                    const SizedBox(height: 8),
                    Text(
                      isPast ? 'Испитот е поминат' : 'Преостанато време',
                      style: TextStyle(fontSize: 16, color: accent),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isPast
                          ? 'пред ${DateFormatter.formatRemaining(-exam.timeRemaining)}'
                          : DateFormatter.formatRemaining(exam.timeRemaining),
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: accent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
