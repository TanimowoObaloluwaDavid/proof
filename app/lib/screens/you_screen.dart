import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/ui.dart';

class YouScreen extends ConsumerStatefulWidget {
  const YouScreen({super.key});

  @override
  ConsumerState<YouScreen> createState() => _YouScreenState();
}

class _YouScreenState extends ConsumerState<YouScreen> {
  bool _feedReminders = true;
  bool _bakeMode = true;
  bool _grams = true;

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(journalStatsProvider);

    return ProofPage(
      bottomNav: const ProofBottomNav(index: 3),
      header: ProofHeader(
        eyebrow: 'YOU  /  BAKER’S LEDGER',
        title: 'Your corner\nof the kitchen.',
        subtitle: 'A few settings, a little history, and the shape of your baking.',
        trailing: IconSquare(
          icon: Icons.settings_outlined,
          onTap: () {},
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.all(18),
          color: ProofColors.paper,
          child: Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: ProofColors.butterSoft,
                  shape: BoxShape.circle,
                  border: Border.all(color: ProofColors.butter),
                ),
                child: const Center(child: ProofMark(size: 50)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tanimowo',
                      style: ProofText.display(
                        context,
                        size: 30,
                        height: 1,
                        letterSpacing: -0.6,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'BAKING SINCE SEP 2026',
                      style: ProofText.mono(
                        context,
                        size: 8,
                        letterSpacing: 1,
                        color: ProofColors.muted,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const ProofPill(
                      label: 'Home baker',
                      color: ProofColors.proof,
                      background: ProofColors.proofSoft,
                      compact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionLabel('The ledger'),
        ProofCard(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          child: Row(
            children: [
              Expanded(
                child: StatBlock(
                  value: '${stats.bakes}',
                  label: 'bakes',
                ),
              ),
              Container(width: 1, height: 31, color: ProofColors.line),
              Expanded(
                child: StatBlock(
                  value: '${stats.best}',
                  label: 'best score',
                  align: CrossAxisAlignment.center,
                ),
              ),
              Container(width: 1, height: 31, color: ProofColors.line),
              Expanded(
                child: StatBlock(
                  value: '${stats.repeat}',
                  label: 'repeat bakes',
                  align: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
        ),
        SectionLabel('Your baking signature'),
        ProofCard(
          color: ProofColors.crustSoft.withValues(alpha: 0.48),
          borderColor: ProofColors.crust.withValues(alpha: 0.22),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '“Open crumb, dark crust, a little rye in the corner.”',
                style: ProofText.display(
                  context,
                  size: 22,
                  height: 1.2,
                  style: FontStyle.italic,
                  color: ProofColors.crustDeep,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(
                    Icons.edit_outlined,
                    size: 13,
                    color: ProofColors.crustDeep,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'EDIT SIGNATURE',
                    style: ProofText.mono(
                      context,
                      size: 8,
                      letterSpacing: 0.9,
                      color: ProofColors.crustDeep,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionLabel('Kitchen preferences'),
        ProofCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Column(
            children: [
              _SettingRow(
                icon: Icons.notifications_none_rounded,
                title: 'Feed reminders',
                subtitle: 'A quiet nudge when the starter is peaking',
                value: _feedReminders,
                onChanged: (value) => setState(() => _feedReminders = value),
              ),
              const Divider(height: 1, indent: 44),
              _SettingRow(
                icon: Icons.timer_outlined,
                title: 'Bake mode',
                subtitle: 'Keep the screen awake during a bake',
                value: _bakeMode,
                onChanged: (value) => setState(() => _bakeMode = value),
              ),
              const Divider(height: 1, indent: 44),
              _SettingRow(
                icon: Icons.straighten_rounded,
                title: 'Grams, always',
                subtitle: 'Use metric weights for every ingredient',
                value: _grams,
                onChanged: (value) => setState(() => _grams = value),
              ),
            ],
          ),
        ),
        SectionLabel('The kitchen shelf'),
        ProofCard(
          onTap: () => context.push('/pantry'),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: ProofColors.butterSoft,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.kitchen_outlined,
                  size: 19,
                  color: ProofColors.crustDeep,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pantry & supplies',
                      style: ProofText.body(
                        context,
                        size: 13,
                        weight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Flours, levain food, the shopping list',
                      style: ProofText.body(
                        context,
                        size: 10.5,
                        color: ProofColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 16,
                color: ProofColors.muted,
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Center(
          child: Column(
            children: [
              const ProofMark(size: 30),
              const SizedBox(height: 9),
              Text(
                'PROOF  ·  VERSION 0.1',
                style: ProofText.mono(
                  context,
                  size: 7.5,
                  letterSpacing: 1.2,
                  color: ProofColors.muted,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Made for the quiet hours before the bread.',
                style: ProofText.body(
                  context,
                  size: 10,
                  color: ProofColors.muted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Icon(icon, size: 18, color: ProofColors.muted),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ProofText.body(
                    context,
                    size: 12.5,
                    weight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: ProofText.body(
                    context,
                    size: 10,
                    color: ProofColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: ProofColors.paper,
            activeTrackColor: ProofColors.proof,
          ),
        ],
      ),
    );
  }
}
