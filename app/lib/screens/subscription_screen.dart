import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/demo_state.dart';
import '../theme/app_theme.dart';
import '../widgets/states.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  String _selected = 'yearly';

  void _confirm(Plan plan) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('ده نموذج تجريبي'),
        content: Text(
          'اخترت الخطة ${plan.name} بـ ${plan.price} جنيه / ${plan.period}.\n'
          'مفيش دفع حقيقي هنا. بوابة الدفع (Paymob) هتتوصل في مرحلة الباك إند.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('تمام'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Student student = DemoState.instance.student;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('الاشتراك', style: TextStyle(fontSize: 17)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radius),
              gradient: const LinearGradient(
                colors: <Color>[AppTheme.seed, Color(0xFF4B3FCF)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Row(
                  children: <Widget>[
                    Icon(Icons.verified_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'اشتراكك الحالي',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  student.planName,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'بيتجدد في ${student.planEndsOn} • كل المواد مفتوحة',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12.5,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const SectionHeader(title: 'اختار الخطة'),
          ...MockData.plans.map(
            (Plan plan) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _PlanCard(
                plan: plan,
                selected: _selected == plan.id,
                onTap: () => setState(() => _selected = plan.id),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text('كل الخطط بتفتح:', style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),
          ...MockData.plans
              .firstWhere((Plan p) => p.id == _selected)
              .features
              .map(
                (String f) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: <Widget>[
                      const Icon(Icons.check_circle_rounded,
                          size: 18, color: AppTheme.accent),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(f, style: theme.textTheme.bodyMedium),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => _confirm(
              MockData.plans.firstWhere((Plan p) => p.id == _selected),
            ),
            child: Text(
              _selected == 'yearly' ? 'اشترك سنويًا' : 'اشترك شهريًا',
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'الدفع شكلي في النسخة التجريبية',
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.selected,
    required this.onTap,
  });

  final Plan plan;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color tint = theme.colorScheme.primary;

    return InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? tint.withOpacity(0.10) : theme.cardTheme.color,
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(
            color: selected ? tint : (theme.dividerTheme.color ?? Colors.black12),
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected ? tint : theme.colorScheme.onSurface.withOpacity(0.4),
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(plan.name, style: theme.textTheme.titleMedium),
                      if (plan.highlighted) ...<Widget>[
                        const SizedBox(width: 8),
                        const Pill(
                          label: 'الأوفر',
                          icon: Icons.local_offer_outlined,
                          color: AppTheme.accent,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(plan.note,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  '${plan.price}',
                  style: theme.textTheme.titleLarge?.copyWith(fontSize: 19),
                ),
                Text('جنيه / ${plan.period}',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
