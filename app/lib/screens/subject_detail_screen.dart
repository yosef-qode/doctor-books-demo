import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../widgets/states.dart';

class SubjectDetailScreen extends StatelessWidget {
  const SubjectDetailScreen({super.key, required this.subjectId});

  final String subjectId;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Subject? subject = MockData.subjectById(subjectId);

    if (subject == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyView(
          icon: Icons.help_outline,
          title: 'المادة مش موجودة',
          message: 'يمكن اللينك قديم. ارجع للمواد واختار مادة تانية.',
          actionLabel: 'رجوع للمواد',
          onAction: () => Navigator.of(context).pushReplacementNamed('/subjects'),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            backgroundColor: theme.scaffoldBackgroundColor,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: <Color>[
                      subject.color.withOpacity(0.85),
                      subject.color.withOpacity(0.35),
                    ],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        Icon(subject.icon, color: Colors.white, size: 34),
                        const SizedBox(height: 10),
                        Text(
                          subject.title,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subject.teacher,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _InfoTile(
                        label: 'محاضرات',
                        value: '${subject.lessons.length}',
                        icon: Icons.play_lesson_outlined,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _InfoTile(
                        label: 'ساعات',
                        value: '${subject.totalMinutes ~/ 60}',
                        icon: Icons.schedule_outlined,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _InfoTile(
                        label: 'خلصت',
                        value: '${subject.completedLessons}',
                        icon: Icons.check_circle_outline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text('عن المادة', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(subject.description, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 18),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: subject.progress,
                    minHeight: 8,
                    color: subject.color,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'خلصت ${subject.completedLessons} من ${subject.lessons.length} محاضرة',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 24),
                const SectionHeader(title: 'المحاضرات'),
                ...subject.lessons.asMap().entries.map(
                      (MapEntry<int, Lesson> entry) => _LessonTile(
                        index: entry.key,
                        lesson: entry.value,
                        subject: subject,
                      ),
                    ),
                if (!subject.unlocked) ...<Widget>[
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () =>
                        Navigator.of(context).pushNamed('/subscription'),
                    icon: const Icon(Icons.workspace_premium_outlined, size: 20),
                    label: const Text('افتح المادة بالاشتراك'),
                  ),
                ],
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerTheme.color ?? Colors.black12),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(height: 6),
          Text(value, style: theme.textTheme.titleMedium),
          Text(label, style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.index,
    required this.lesson,
    required this.subject,
  });

  final int index;
  final Lesson lesson;
  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool done = index < subject.completedLessons;
    final bool locked = !subject.unlocked && !lesson.isFree;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          if (locked) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('المحاضرة دي للمشتركين. اشترك عشان تفتحها.'),
              ),
            );
            return;
          }
          Navigator.of(context).pushNamed('/player/${lesson.id}');
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.dividerTheme.color ?? Colors.black12),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: done
                      ? subject.color.withOpacity(0.16)
                      : theme.colorScheme.primary.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: done
                    ? Icon(Icons.check_rounded, size: 20, color: subject.color)
                    : Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.primary,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      lesson.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: <Widget>[
                        Text('${lesson.minutes} دقيقة',
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(fontSize: 11.5)),
                        if (lesson.isFree) ...<Widget>[
                          const SizedBox(width: 8),
                          const Pill(label: 'مجانية', color: Color(0xFF2ED3B7)),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                locked ? Icons.lock_outline : Icons.play_circle_fill_rounded,
                size: 24,
                color: locked
                    ? theme.colorScheme.onSurface.withOpacity(0.35)
                    : theme.colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
