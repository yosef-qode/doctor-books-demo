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

    return StatusGate(
      emptyTitle: 'لسه مش مشترك في أي مادة',
      emptyMessage: 'اختار مادة من تاب المواد وابدأ أول محاضرة مجانية.',
      emptyActionLabel: 'روح للمواد',
      onEmptyAction: () => Navigator.of(context).pushReplacementNamed('/subjects'),
      builder: (BuildContext context) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withOpacity(0.16),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    student.initials,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('أهلاً، ${student.name.split(' ').first}',
                          style: theme.textTheme.titleMedium),
                      Text('كمّل من حيث ما وقفت',
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(fontSize: 12.5)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('مفيش إشعارات جديدة.')),
                  ),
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
              onAction: () => Navigator.of(context).pushReplacementNamed('/subjects'),
            ),
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: DemoState.instance.subjects.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (BuildContext context, int index) {
                  final Subject subject = DemoState.instance.subjects[index];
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
              onAction: () => Navigator.of(context).pushReplacementNamed('/subjects'),
            ),
            ...DemoState.instance.subjects
                .where((Subject s) => s.progress > 0 && s.progress < 1)
                .map((Subject s) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _LessonRow(subject: s, lesson: s.nextLesson),
                    )),
            const SizedBox(height: 8),
            _SubscriptionBanner(student: student),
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
    final Lesson lesson = subject.nextLesson;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radius),
        gradient: LinearGradient(
          colors: <Color>[subject.color, subject.color.withOpacity(0.62)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Pill(
                label: 'أكمل من حيث وقفت',
                icon: Icons.play_circle_outline,
                color: Colors.white,
              ),
              const Spacer(),
              Text('${(subject.progress * 100).round()}%',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    fontSize: 13,
                  )),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            lesson.title,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.w700,
              fontSize: 19,
              color: Colors.white,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${subject.title} • ${lesson.minutes} دقيقة',
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12.5,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: subject.progress,
              minHeight: 6,
              backgroundColor: Colors.white24,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: subject.color,
                    minimumSize: const Size.fromHeight(46),
                  ),
                  onPressed: () => Navigator.of(context)
                      .pushNamed('/player/${lesson.id}'),
                  icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  label: const Text('كمّل المحاضرة'),
                ),
              ),
            ],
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
        border: Border.all(color: theme.dividerTheme.color ?? Colors.black12),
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
    return InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: () => Navigator.of(context).pushNamed('/subjects/${subject.id}'),
      child: Container(
        width: 210,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: subject.color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(color: subject.color.withOpacity(0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TintedIcon(icon: subject.icon, color: subject.color),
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
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({required this.subject, required this.lesson});

  final Subject subject;
  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.of(context).pushNamed('/player/${lesson.id}'),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.dividerTheme.color ?? Colors.black12),
        ),
        child: Row(
          children: <Widget>[
            TintedIcon(icon: subject.icon, color: subject.color, size: 42),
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
            const Icon(Icons.play_circle_fill_rounded, size: 28),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionBanner extends StatelessWidget {
  const _SubscriptionBanner({required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: () => Navigator.of(context).pushNamed('/subscription'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.10),
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(color: theme.colorScheme.primary.withOpacity(0.28)),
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
    );
  }
}
