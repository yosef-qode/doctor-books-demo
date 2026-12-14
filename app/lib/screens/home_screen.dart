import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/demo_state.dart';
import '../theme/app_theme.dart';
import '../widgets/states.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Student student = DemoState.instance.student;
    final List<Subject> inProgress = DemoState.instance.subjects
        .where((Subject s) => s.progress > 0 && s.progress < 1)
        .toList();

    return StatusGate(
      emptyTitle: 'لسه مش مشترك في أي مادة',
      emptyMessage: 'اختار مادة من تاب المواد وابدأ أول محاضرة مجانية.',
      emptyActionLabel: 'روح للمواد',
      onEmptyAction: () => Navigator.of(context).pushReplacementNamed('/subjects'),
      builder: (BuildContext context) => SafeArea(
        child: CustomScrollView(
          slivers: <Widget>[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              sliver: SliverList(
                delegate: SliverChildListDelegate(<Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 46,
                        height: 46,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          student.initials,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'أهلاً، ${student.name.split(' ').first}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'كمّل من حيث ما وقفت',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(fontSize: 12.5),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('مفيش إشعارات جديدة.')),
                        ),
                        tooltip: 'الإشعارات',
                        icon: const Icon(Icons.notifications_none_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _ContinueCard(subject: DemoState.instance.subjects.first),
                  const SizedBox(height: 18),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _StatBox(
                          value: '${student.streakDays}',
                          label: 'أيام متواصلة',
                          icon: Icons.local_fire_department_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatBox(
                          value: student.totalHours.toStringAsFixed(1),
                          label: 'ساعة مشاهدة',
                          icon: Icons.schedule_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _StatBox(
                          value: '${DemoState.instance.subjects.length}',
                          label: 'مواد مشترك فيها',
                          icon: Icons.menu_book_outlined,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  SectionHeader(
                    title: 'موادك',
                    actionLabel: 'عرض الكل',
                    onAction: () =>
                        Navigator.of(context).pushReplacementNamed('/subjects'),
                  ),
                  SizedBox(
                    height: 200,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: DemoState.instance.subjects.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (BuildContext context, int index) {
                        final Subject subject =
                            DemoState.instance.subjects[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _SubjectMiniCard(subject: subject),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 26),
                  SectionHeader(
                    title: 'محاضرات لسه مخلصتهاش',
                    actionLabel: 'كل المحاضرات',
                    onAction: () =>
                        Navigator.of(context).pushReplacementNamed('/subjects'),
                  ),
                ]),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList.builder(
                itemCount: inProgress.length,
                itemBuilder: (BuildContext context, int index) {
                  final Subject subject = inProgress[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _LessonRow(
                        subject: subject, lesson: subject.nextLesson),
                  );
                },
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              sliver: SliverList(
                delegate: SliverChildListDelegate(<Widget>[
                  _SubscriptionBanner(student: student),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({required this.subject});

  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Lesson lesson = subject.nextLesson;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.tonal(context, subject.color),
        borderRadius: BorderRadius.circular(AppTheme.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                child: Pill(
                  label: 'أكمل من حيث وقفت',
                  icon: Icons.play_circle_outline,
                  color: subject.color,
                ),
              ),
              const SizedBox(width: 8),
              Text('${(subject.progress * 100).round()}%',
                  style: theme.textTheme.titleMedium?.copyWith(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 14),
          Text(lesson.title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 2),
          Text('${subject.title} • ${lesson.minutes} دقيقة',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.5)),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: subject.progress,
              minHeight: 6,
              color: subject.color,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () =>
                Navigator.of(context).pushNamed('/player/${lesson.id}'),
            icon: const Icon(Icons.play_arrow_rounded, size: 20),
            label: const Text('كمّل المحاضرة',
                maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(height: 8),
          Text(value,
              style: theme.textTheme.titleMedium?.copyWith(fontSize: 17)),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _SubjectMiniCard extends StatelessWidget {
  const _SubjectMiniCard({required this.subject});

  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Semantics(button: true, child: InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: () => Navigator.of(context).pushNamed('/subjects/${subject.id}'),
      child: Container(
        width: 210,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.tonal(context, subject.color),
          borderRadius: BorderRadius.circular(AppTheme.radius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(subject.icon, size: 22, color: subject.color),
            const Spacer(),
            Text(subject.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(fontSize: 15)),
            const SizedBox(height: 2),
            Text(
              '${subject.completedLessons} من ${subject.lessons.length} محاضرة',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: subject.progress,
                minHeight: 5,
                color: subject.color,
              ),
            ),
          ],
        ),
      ),
    ) );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({required this.subject, required this.lesson});

  final Subject subject;
  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Semantics(button: true, child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.of(context).pushNamed('/player/${lesson.id}'),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: <Widget>[
            SubjectBar(color: subject.color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(lesson.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(fontSize: 14)),
                  const SizedBox(height: 2),
                  Text('${subject.title} • ${lesson.minutes} دقيقة',
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.play_circle_fill_rounded,
                size: 26, color: theme.colorScheme.primary),
          ],
        ),
      ),
    ) );
  }
}

class _SubscriptionBanner extends StatelessWidget {
  const _SubscriptionBanner({required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Semantics(button: true, child: InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: () => Navigator.of(context).pushNamed('/subscription'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.tonal(context, theme.colorScheme.primary),
          borderRadius: BorderRadius.circular(AppTheme.radius),
        ),
        child: Row(
          children: <Widget>[
            Icon(Icons.workspace_premium_outlined,
                color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(student.planName, style: theme.textTheme.titleMedium),
                  Text('بيتجدد في ${student.planEndsOn}',
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    ) );
  }
}
