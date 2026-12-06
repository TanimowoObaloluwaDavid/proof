import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/ui.dart';

class RecapScreen extends ConsumerWidget {
  const RecapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bake = ref.watch(selectedBakeProvider);

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'JOURNAL  /  ${bake.date.toUpperCase()}',
        title: bake.title,
        subtitle: bake.subtitle,
        trailing: IconSquare(
          icon: Icons.ios_share_rounded,
          onTap: () {},
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.all(16),
          color: ProofColors.butterSoft.withValues(alpha: 0.5),
          borderColor: ProofColors.butter.withValues(alpha: 0.45),
          child: Row(
            children: [
              CrumbSlice(seed: bake.seed, size: 148),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'THE SCORE',
                      style: ProofText.mono(
                        context,
                        size: 8,
                        letterSpacing: 1.2,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${bake.score}',
                      style: ProofText.display(
                        context,
                        size: 64,
                        height: 0.82,
                        letterSpacing: -2,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                    Text(
                      'out of 100',
                      style: ProofText.body(
                        context,
                        size: 11,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ProofPill(
                      label: bake.wouldRepeat ? 'WOULD BAKE AGAIN' : 'ONE TO LEARN FROM',
                      color: bake.wouldRepeat
                          ? ProofColors.proof
                          : ProofColors.crustDeep,
                      background: ProofColors.paper.withValues(alpha: 0.8),
                      compact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'The numbers',
          trailing: Text(
            '${bake.hydration}% HYDRATION',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.all(17),
          child: Column(
            children: [
              _ScoreRow(label: 'Crumb', value: bake.crumb),
              const Divider(height: 16),
              _ScoreRow(label: 'Crust', value: bake.crust),
              const Divider(height: 16),
              _ScoreRow(label: 'Flavour', value: bake.flavor),
            ],
          ),
        ),
        SectionLabel('Baker’s note'),
        ProofCard(
          color: ProofColors.paper,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.format_quote_rounded,
                size: 24,
                color: ProofColors.crust,
              ),
              const SizedBox(height: 8),
              Text(
                bake.notes,
                style: ProofText.display(
                  context,
                  size: 21,
                  height: 1.22,
                  style: FontStyle.italic,
                  color: ProofColors.inkSoft,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    '${bake.duration}  ·  ${bake.wholeGrain}% whole grain',
                    style: ProofText.mono(
                      context,
                      size: 8,
                      color: ProofColors.muted,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.edit_outlined,
                    size: 14,
                    color: ProofColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionLabel(
          'The day',
          trailing: Text(
            '6 STEPS',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            children: [
              for (var i = 0; i < recapSteps.length; i++)
                _RecapStep(
                  time: recapSteps[i].$1,
                  label: recapSteps[i].$2,
                  note: recapSteps[i].$3,
                  last: i == recapSteps.length - 1,
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Bake this again',
          icon: Icons.replay_rounded,
          onTap: () => context.push('/formula'),
        ),
        const SizedBox(height: 10),
        GhostButton(
          label: 'Back to journal',
          icon: Icons.menu_book_outlined,
          onTap: () => context.go('/journal'),
        ),
      ],
    );
  }
}

class _ScoreRow extends StatelessWidget {
  const _ScoreRow({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: ProofText.body(
            context,
            size: 12.5,
            weight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: value / 5,
              minHeight: 6,
              backgroundColor: ProofColors.flourDeep,
              valueColor: const AlwaysStoppedAnimation(ProofColors.crust),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value.toStringAsFixed(1),
          style: ProofText.mono(
            context,
            size: 9,
            color: ProofColors.crust,
          ),
        ),
      ],
    );
  }
}

class _RecapStep extends StatelessWidget {
  const _RecapStep({
    required this.time,
    required this.label,
    required this.note,
    required this.last,
  });

  final String time;
  final String label;
  final String note;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 54,
          child: Text(
            time,
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        SizedBox(
          width: 20,
          child: Column(
            children: [
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 3),
                decoration: const BoxDecoration(
                  color: ProofColors.crust,
                  shape: BoxShape.circle,
                ),
              ),
              if (!last)
                Container(
                  width: 1,
                  height: 34,
                  color: ProofColors.line,
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Text(
                  label,
                  style: ProofText.body(
                    context,
                    size: 12,
                    weight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  note,
                  style: ProofText.body(
                    context,
                    size: 10.5,
                    color: ProofColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
