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
          child: CustomScrollView(
            slivers: <Widget>[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(<Widget>[
                    Semantics(
                        header: true,
                        child:
                            Text('تقدمي', style: theme.textTheme.displaySmall)),
                    const SizedBox(height: 4),
                    Text('كل أرقامك في مكان واحد',
                        style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppTheme.tonal(context, theme.colorScheme.primary),
                        borderRadius: BorderRadius.circular(AppTheme.radius),
                      ),
                      child: LayoutBuilder(
                        builder: (BuildContext context, BoxConstraints c) {
                          final bool narrow = c.maxWidth < 320;
                          final Widget ring = SizedBox(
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
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                                Text(
                                  '${(overall * 100).round()}%',
                                  style: theme.textTheme.titleLarge,
                                ),
                              ],
                            ),
                          );
                          final Widget copy = Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text('معدل الإنجاز',
                                  style: theme.textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(
                                'خلصت $doneLessons من $totalLessons محاضرة',
                                style: theme.textTheme.bodyMedium
                                    ?.copyWith(fontSize: 12.5),
                              ),
                              const SizedBox(height: 10),
                              Pill(
                                label: 'أفضل أسبوع ليك',
                                icon: Icons.trending_up_rounded,
                                color: theme.colorScheme.primary,
                              ),
                            ],
                          );
                          if (narrow) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Center(child: ring),
                                const SizedBox(height: 14),
                                copy,
                              ],
                            );
                          }
                          return Row(
                            children: <Widget>[
                              ring,
                              const SizedBox(width: 18),
                              Expanded(child: copy),
                            ],
                          );
                        },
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
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList.builder(
                  itemCount: subjects.length,
                  itemBuilder: (BuildContext context, int index) {
                    final Subject s = subjects[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.cardTheme.color,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                SubjectBar(color: s.color, height: 26),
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
                    );
                  },
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(<Widget>[
                    const SectionHeader(title: 'نتايج الكويزات'),
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                sliver: SliverList.builder(
                  itemCount: MockData.quizzes.length,
                  itemBuilder: (BuildContext context, int index) {
                    final QuizScore q = MockData.quizzes[index];
                    final bool good = q.ratio >= 0.7;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.cardTheme.color,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: <Widget>[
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
                            Text(
                              '${q.score}/${q.total}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 14,
                                color: good
                                    ? const Color(0xFF17A98F)
                                    : const Color(0xFFB8752A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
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
