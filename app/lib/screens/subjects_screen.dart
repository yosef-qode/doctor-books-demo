import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/demo_state.dart';
import '../theme/app_theme.dart';
import '../widgets/states.dart';

class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return StatusGate(
      emptyTitle: 'مفيش مواد متاحة ليك',
      emptyMessage: 'كل المواد هتظهر هنا أول ما الاشتراك يتفعّل.',
      emptyActionLabel: 'شوف الاشتراك',
      onEmptyAction: () => Navigator.of(context).pushNamed('/subscription'),
      builder: (BuildContext context) {
        final List<Subject> all = DemoState.instance.subjects;
        final List<Subject> shown = _query.isEmpty
            ? all
            : all
                .where((Subject s) =>
                    s.title.contains(_query) || s.teacher.contains(_query))
                .toList();

        return SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Semantics(
                        header: true,
                        child:
                            Text('المواد', style: theme.textTheme.displaySmall)),
                    const SizedBox(height: 4),
                    Text('${all.length} مواد متاحة في اشتراكك',
                        style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _search,
                      onChanged: (String value) =>
                          setState(() => _query = value.trim()),
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: 'دوّر على مادة أو دكتور',
                        prefixIcon: const Icon(Icons.search_rounded, size: 20),
                        suffixIcon: _query.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'مسح البحث',
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () {
                                  _search.clear();
                                  setState(() => _query = '');
                                },
                              ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
              Expanded(
                child: shown.isEmpty
                    ? EmptyView(
                        icon: Icons.search_off_rounded,
                        title: 'مفيش نتائج لـ "$_query"',
                        message: 'جرّب كلمة تانية أو شيل البحث.',
                        actionLabel: 'امسح البحث',
                        onAction: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                        itemCount: shown.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (BuildContext context, int index) =>
                            SubjectCard(subject: shown[index]),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class SubjectCard extends StatelessWidget {
  const SubjectCard({super.key, required this.subject});

  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Semantics(button: true, child: InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: () => Navigator.of(context).pushNamed('/subjects/${subject.id}'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(AppTheme.radius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(subject.icon, color: subject.color, size: 26),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(subject.title,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontSize: 15.5)),
                      const SizedBox(height: 2),
                      Text(subject.teacher,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(Icons.play_lesson_outlined,
                        size: 15,
                        color: theme.colorScheme.onSurface.withOpacity(0.6)),
                    const SizedBox(width: 5),
                    Text('${subject.lessons.length} محاضرة',
                        style:
                            theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(Icons.schedule_outlined,
                        size: 15,
                        color: theme.colorScheme.onSurface.withOpacity(0.6)),
                    const SizedBox(width: 5),
                    Text('${subject.totalMinutes ~/ 60} ساعة',
                        style:
                            theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
                  ],
                ),
                if (!subject.unlocked)
                  const Pill(
                    label: 'مقفولة',
                    icon: Icons.lock_outline,
                    color: Color(0xFFFF6B8A),
                  )
                else
                  Text('${(subject.progress * 100).round()}%',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 12.5,
                        color: subject.color,
                      )),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: subject.progress,
                minHeight: 6,
                color: subject.color,
              ),
            ),
          ],
        ),
      ),
    ) );
  }
}
