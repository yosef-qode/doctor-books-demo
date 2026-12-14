import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/demo_state.dart';
import '../theme/app_theme.dart';
import '../widgets/states.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Student student = DemoState.instance.student;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
        children: <Widget>[
          Semantics(
              header: true,
              child: Text('حسابي', style: theme.textTheme.displaySmall)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(AppTheme.radius),
              border: Border.all(color: theme.dividerTheme.color ?? Colors.black12),
            ),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final bool narrow = constraints.maxWidth < 260;
                final Widget avatar = Container(
                  width: 58,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    student.initials,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                );
                final Widget details = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(student.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(student.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
                    Text(student.phone,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textDirection: TextDirection.ltr,
                        style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
                  ],
                );
                if (narrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      avatar,
                      const SizedBox(height: 12),
                      details,
                    ],
                  );
                }
                return Row(
                  children: <Widget>[
                    avatar,
                    const SizedBox(width: 14),
                    Expanded(child: details),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 14),
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              Semantics(button: true, child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Navigator.of(context).pushNamed('/subscription'),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.10),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: theme.colorScheme.primary.withOpacity(0.28)),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.workspace_premium_outlined,
                      color: AppTheme.seed),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(student.planName,
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontSize: 14)),
                        Text('بيتجدد في ${student.planEndsOn}',
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(fontSize: 11.5)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ) ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'الإعدادات'),
          _Tile(
            icon: Icons.dark_mode_outlined,
            label: 'الوضع الداكن',
            trailing: Switch(
              value: DemoState.instance.isDark,
              onChanged: (bool value) => DemoState.instance.setTheme(value),
            ),
          ),
          _Tile(
            icon: Icons.notifications_none_rounded,
            label: 'الإشعارات',
            subtitle: 'تنبيه قبل كل محاضرة',
            onTap: () => _soon(context),
          ),
          _Tile(
            icon: Icons.language_rounded,
            label: 'اللغة',
            subtitle: 'العربية (RTL)',
            onTap: () => _soon(context),
          ),
          _Tile(
            icon: Icons.lock_outline_rounded,
            label: 'تغيير كلمة السر',
            onTap: () => _soon(context),
          ),
          const SizedBox(height: 22),
          const SectionHeader(title: 'حالات الشاشات (تجربة)'),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.cardTheme.color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerTheme.color ?? Colors.black12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'بدّل بين الحالة الطبيعية، الفراغ، والخطأ عشان تشوف الشاشات في كل حالة.',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 12),
                AnimatedBuilder(
                  animation: DemoState.instance,
                  builder: (BuildContext context, Widget? _) {
                    final ViewStatus status = DemoState.instance.status;
                    return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        _StateChip(
                          label: 'عادي',
                          selected: status == ViewStatus.ready,
                          onTap: () => DemoState.instance.load(),
                        ),
                        _StateChip(
                          label: 'تحميل',
                          selected: status == ViewStatus.loading,
                          onTap: () => DemoState.instance.load(forced: ViewStatus.loading),
                        ),
                        _StateChip(
                          label: 'فراغ',
                          selected: status == ViewStatus.empty,
                          onTap: () =>
                              DemoState.instance.load(forced: ViewStatus.empty),
                        ),
                        _StateChip(
                          label: 'خطأ',
                          selected: status == ViewStatus.error,
                          onTap: () =>
                              DemoState.instance.load(forced: ViewStatus.error),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context)
                .pushNamedAndRemoveUntil('/login', (Route<dynamic> r) => false),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('تسجيل الخروج'),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              'نسخة تجريبية 0.1.0 • Phase 0 • بيانات وهمية',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  void _soon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('الشاشة دي هتتضاف في مرحلة بعدين.')),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.label,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(button: onTap != null, child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, size: 20, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(label,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontSize: 13.5)),
                    if (subtitle != null)
                      Text(subtitle!,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(fontSize: 11.5)),
                  ],
                ),
              ),
              trailing ??
                  Icon(Icons.chevron_right_rounded,
                      size: 20,
                      color: theme.colorScheme.onSurface.withOpacity(0.4)),
            ],
          ),
        ),
      ) ),
    );
  }
}

class _StateChip extends StatelessWidget {
  const _StateChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary
              : theme.colorScheme.primary.withOpacity(0.10),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
