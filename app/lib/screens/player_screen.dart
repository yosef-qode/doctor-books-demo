import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/demo_state.dart';
import '../widgets/states.dart';

/// Mock player: no video file, a fake timeline that runs while "playing".
class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 60),
    value: 0.12,
  );

  bool get _playing => _controller.isAnimating;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      if (_controller.isAnimating) {
        _controller.stop();
      } else {
        _controller.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Lesson? lesson = MockData.lessonById(widget.lessonId);
    final Subject? subject = MockData.subjectOfLesson(widget.lessonId);

    if (lesson == null || subject == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyView(
          icon: Icons.videocam_off_outlined,
          title: 'المحاضرة مش موجودة',
          message: 'اللينك ده مش متاح.',
        ),
      );
    }

    final Student student = DemoState.instance.student;
    final List<Lesson> nextLessons = subject.lessons
        .skip(subject.lessons.indexOf(lesson) + 1)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(subject.title, style: const TextStyle(fontSize: 16)),
        actions: <Widget>[
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('التحميل للمشاهدة أوفلاين هيتضاف بعدين.')),
            ),
            tooltip: 'تحميل المحاضرة',
            icon: const Icon(Icons.download_outlined),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: <Widget>[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Semantics(button: true, label: 'تشغيل أو إيقاف المحاضرة', child: GestureDetector(
                      onTap: _toggle,
                      child: Stack(
                        fit: StackFit.expand,
                        children: <Widget>[
                          const ColoredBox(color: Color(0xFF12141A)),
                          Center(
                            child: Transform.rotate(
                              angle: -0.35,
                              child: Text(
                                '${student.name} • ${student.phone}',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.22),
                                ),
                              ),
                            ),
                          ),
                          Center(
                            child: Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.10),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white24),
                              ),
                              child: Icon(
                                _playing
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              padding: const EdgeInsets.fromLTRB(12, 24, 12, 10),
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: <Color>[
                                    Colors.transparent,
                                    Colors.black87,
                                  ],
                                ),
                              ),
                              child: AnimatedBuilder(
                                animation: _controller,
                                builder: (BuildContext context, Widget? _) {
                                  final double value = _controller.value;
                                  final int total = lesson.minutes * 60;
                                  final int position = (total * value).round();
                                  return Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: LinearProgressIndicator(
                                          value: value,
                                          minHeight: 4,
                                          backgroundColor: Colors.white24,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: <Widget>[
                                          Icon(
                                            _playing
                                                ? Icons.pause_rounded
                                                : Icons.play_arrow_rounded,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${_clock(position)} / ${_clock(total)}',
                                            textDirection: TextDirection.ltr,
                                            style: const TextStyle(
                                              fontFamily: 'Cairo',
                                              fontSize: 11,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const Spacer(),
                                          const Icon(Icons.speed_rounded,
                                              color: Colors.white, size: 16),
                                          const SizedBox(width: 4),
                                          const Text(
                                            '1x',
                                            style: TextStyle(
                                              fontFamily: 'Cairo',
                                              fontSize: 11,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ) ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(lesson.title,
                    style: theme.textTheme.titleLarge?.copyWith(fontSize: 18)),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text('${subject.teacher} • ${lesson.minutes} دقيقة',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(fontSize: 12.5)),
                    ),
                    const SizedBox(width: 8),
                    Pill(
                      label:
                          'الدرس ${subject.lessons.indexOf(lesson) + 1} من ${subject.lessons.length}',
                      color: subject.color,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints c) {
                    final Widget notes = OutlinedButton.icon(
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('الملاحظات هتتضاف بعدين.')),
                      ),
                      icon: const Icon(Icons.edit_note_rounded, size: 18),
                      label: const Text('ملاحظاتي'),
                    );
                    final Widget quiz = OutlinedButton.icon(
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content:
                                Text('الكويز هيتفتح بعد ما تخلص المحاضرة.')),
                      ),
                      icon: const Icon(Icons.quiz_outlined, size: 18),
                      label: const Text('كويز'),
                    );
                    if (c.maxWidth < 340) {
                      return Column(
                        children: <Widget>[
                          notes,
                          const SizedBox(height: 10),
                          quiz,
                        ],
                      );
                    }
                    return Row(
                      children: <Widget>[
                        Expanded(child: notes),
                        const SizedBox(width: 10),
                        Expanded(child: quiz),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 22),
                const SectionHeader(title: 'الوصف'),
                Text(lesson.summary, style: theme.textTheme.bodyMedium),
                if (lesson.attachments.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 22),
                  const SectionHeader(title: 'ملفات المحاضرة'),
                ],
              ]),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: lesson.attachments.length,
              itemBuilder: (BuildContext context, int index) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.picture_as_pdf_outlined,
                          size: 22, color: theme.colorScheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(lesson.attachments[index],
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontSize: 13.5)),
                      ),
                      const Icon(Icons.download_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                const SectionHeader(title: 'بعدها'),
              ]),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
            sliver: SliverList.builder(
              itemCount: nextLessons.length,
              itemBuilder: (BuildContext context, int index) {
                final Lesson next = nextLessons[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  trailing: Icon(Icons.play_circle_outline,
                      color: theme.colorScheme.primary),
                  title: Text(next.title,
                      style:
                          theme.textTheme.titleMedium?.copyWith(fontSize: 13.5)),
                  subtitle: Text('${next.minutes} دقيقة',
                      style:
                          theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5)),
                  onTap: () => Navigator.of(context)
                      .pushReplacementNamed('/player/${next.id}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _clock(int seconds) {
    final int m = seconds ~/ 60;
    final int s = seconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}
