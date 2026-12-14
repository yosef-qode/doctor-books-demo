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
    final Plan selectedPlan =
        MockData.plans.firstWhere((Plan p) => p.id == _selected);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'رجوع',
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('الاشتراك', style: TextStyle(fontSize: 17)),
      ),
      body: CustomScrollView(
        slivers: <Widget>[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppTheme.tonal(context, theme.colorScheme.primary),
                    borderRadius: BorderRadius.circular(AppTheme.radius),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Icon(Icons.verified_rounded,
                              color: theme.colorScheme.primary, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            'اشتراكك الحالي',
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(student.planName, style: theme.textTheme.titleLarge),
                      const SizedBox(height: 2),
                      Text(
                        'بيتجدد في ${student.planEndsOn} • كل المواد مفتوحة',
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(fontSize: 12.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                const SectionHeader(title: 'اختار الخطة'),
              ]),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList.builder(
              itemCount: MockData.plans.length,
              itemBuilder: (BuildContext context, int index) {
                final Plan plan = MockData.plans[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PlanCard(
                    plan: plan,
                    selected: _selected == plan.id,
                    onTap: () => setState(() => _selected = plan.id),
                  ),
                );
              },
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                Text('كل الخطط بتفتح:', style: theme.textTheme.titleMedium),
                const SizedBox(height: 10),
              ]),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList.builder(
              itemCount: selectedPlan.features.length,
              itemBuilder: (BuildContext context, int index) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: <Widget>[
                    Icon(Icons.check_circle_rounded,
                        size: 18, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(selectedPlan.features[index],
                          style: theme.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            sliver: SliverList(
              delegate: SliverChildListDelegate(<Widget>[
                FilledButton(
                  onPressed: () => _confirm(selectedPlan),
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
              ]),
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

    return Semantics(button: true, child: InkWell(
      borderRadius: BorderRadius.circular(AppTheme.radius),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.tonal(context, tint, strength: 1.6)
              : theme.cardTheme.color,
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(
            color: selected ? tint : Colors.transparent,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool narrow = constraints.maxWidth < 300;
            final Widget radio = Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: selected
                  ? tint
                  : theme.colorScheme.onSurface.withOpacity(0.4),
              size: 22,
            );
            final Widget nameRow = Row(
              children: <Widget>[
                Flexible(
                  child: Text(plan.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium),
                ),
                if (plan.highlighted) ...<Widget>[
                  const SizedBox(width: 8),
                  const Pill(
                    label: 'الأوفر',
                    icon: Icons.local_offer_outlined,
                    color: Color(0xFF17A98F),
                  ),
                ],
              ],
            );
            final Widget note = Text(plan.note,
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11.5));
            final Widget price = Text(
              '${plan.price}',
              style: theme.textTheme.titleLarge?.copyWith(fontSize: 19),
            );
            final Widget period = Text('جنيه / ${plan.period}',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11));

            if (narrow) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      radio,
                      const SizedBox(width: 10),
                      Expanded(child: nameRow),
                    ],
                  ),
                  const SizedBox(height: 4),
                  note,
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      price,
                      const SizedBox(width: 6),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 2),
                        child: period,
                      ),
                    ],
                  ),
                ],
              );
            }
            return Row(
              children: <Widget>[
                radio,
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      nameRow,
                      const SizedBox(height: 2),
                      note,
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[price, period],
                ),
              ],
            );
          },
        ),
      ),
    ) );
  }
}
