import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/demo_state.dart';
import '../theme/app_theme.dart';
import '../widgets/states.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return StatusGate(
      emptyTitle: 'لسه مفيش تقدم',
      emptyMessage: 'أول ما تبدأ محاضرة، تقدمك هيظهر هنا.',
      builder: (BuildContext context) {
        final List<Subject> subjects = DemoState.instance.subjects;
        final int totalLessons =
            subjects.fold<int>(0, (int s, Subject x) => s + x.lessons.length);
        final int doneLessons = subjects.fold<int>(
            0, (int s, Subject x) => s + x.completedLessons);
        final double overall =
            totalLessons == 0 ? 0 : doneLessons / totalLessons;

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            children: <Widget>[
              Text('تقدمي', style: theme.textTheme.displaySmall),
              const SizedBox(height: 4),
              Text('كل أرقامك في مكان واحد', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppTheme.radius),
                  gradient: LinearGradient(
                    colors: <Color>[
                      AppTheme.seed.withOpacity(0.85),
                      AppTheme.accent.withOpacity(0.65),
                    ],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    SizedBox(
                      width: 92,
                      height: 92,
                      child: Stack(
                        alignment: Alignment.center,
                        children: <Widget>[
                          SizedBox(
                            width: 92,
                            height: 92,
                            child: CircularProgressIndicator(
                              value: overall,
                              strokeWidth: 8,
                              backgroundColor: Colors.white24,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '${(overall * 100).round()}%',
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const Text(
                            'معدل الإنجاز',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.w700,
                              fontSize: 17,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'خلصت $doneLessons من $totalLessons محاضرة',
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 12.5,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Pill(
                            label: 'أفضل أسبوع ليك',
                            icon: Icons.trending_up_rounded,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const SectionHeader(title: 'مشاهدة آخر 7 أيام'),
              const Card(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 18, 16, 12),
                  child: _WeekChart(days: MockData.week),
                ),
              ),
              const SizedBox(height: 24),
              const SectionHeader(title: 'تقدمك في كل مادة'),
              ...subjects.map((Subject s) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.cardTheme.color,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: theme.dividerTheme.color ?? Colors.black12),
                      ),
                      child: Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              TintedIcon(
                                  icon: s.icon, color: s.color, size: 36),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(s.title,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontSize: 13.5)),
                              ),
                              Text('${(s.progress * 100).round()}%',
                                  style: theme.textTheme.titleMedium
                                      ?.copyWith(fontSize: 13)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: LinearProgressIndicator(
                              value: s.progress,
                              minHeight: 6,
                              color: s.color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
              const SizedBox(height: 14),
              const SectionHeader(title: 'نتايج الكويزات'),
              ...MockData.quizzes.map((QuizScore q) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.cardTheme.color,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: theme.dividerTheme.color ?? Colors.black12),
                      ),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 46,
                            height: 46,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: (q.ratio >= 0.7
                                      ? AppTheme.accent
                                      : const Color(0xFFFFA94D))
                                  .withOpacity(0.16),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${q.score}/${q.total}',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: q.ratio >= 0.7
                                    ? AppTheme.accent
                                    : const Color(0xFFFFA94D),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(q.title,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontSize: 13.5)),
                                Text(q.subject,
                                    style: theme.textTheme.bodyMedium
                                        ?.copyWith(fontSize: 11.5)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }
}

class _WeekChart extends StatelessWidget {
  const _WeekChart({required this.days});

  final List<DayActivity> days;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int maxMinutes = days.fold<int>(
        1, (int m, DayActivity d) => d.minutes > m ? d.minutes : m);

    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: days.map((DayActivity day) {
          final double ratio = day.minutes / maxMinutes;
          final bool isTop = day.minutes == maxMinutes;
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                Text(
                  day.minutes == 0 ? '-' : '${day.minutes}',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10.5),
                ),
                const SizedBox(height: 6),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8 + ratio * 78,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isTop
                        ? theme.colorScheme.primary
                        : theme.colorScheme.primary.withOpacity(0.30),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  day.label,
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
