import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

class TimelineScreen extends ConsumerWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(activeStepIndexProvider);
    final step = activeBakeSteps[index.clamp(0, activeBakeSteps.length - 1)];
    final progress = (index + 1) / activeBakeSteps.length;

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'SATURDAY COUNTRY  /  TIMELINE',
        title: 'The day,\nin steps.',
        subtitle: 'A loose schedule for a cool kitchen. Let the dough tell you when.',
        trailing: IconSquare(
          icon: Icons.timer_outlined,
          onTap: () => context.push('/bake'),
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.all(18),
          color: ProofColors.butterSoft.withValues(alpha: 0.62),
          borderColor: ProofColors.butter.withValues(alpha: 0.5),
          child: Row(
            children: [
              ProgressRing(
                value: progress,
                size: 94,
                stroke: 7,
                color: ProofColors.crust,
                track: ProofColors.paper,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${index + 1}/${activeBakeSteps.length}',
                      style: ProofText.display(
                        context,
                        size: 22,
                        height: 1,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                    Text(
                      'STEPS',
                      style: ProofText.mono(
                        context,
                        size: 7,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.label,
                      style: ProofText.display(
                        context,
                        size: 27,
                        height: 0.98,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${step.time}  ·  ${step.duration}',
                      style: ProofText.mono(
                        context,
                        size: 8.5,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      step.detail,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: ProofText.body(
                        context,
                        size: 11.5,
                        height: 1.4,
                        color: ProofColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'The schedule',
          trailing: Text(
            '24 HOURS',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.fromLTRB(14, 16, 14, 8),
          child: Column(
            children: [
              for (var i = 0; i < activeBakeSteps.length; i++)
                TimelineStep(
                  step: activeBakeSteps[i],
                  index: i,
                  currentIndex: index,
                  onTap: () {
                    ref.read(activeStepIndexProvider.notifier).state = i;
                  },
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: index == activeBakeSteps.length - 1
              ? 'Finish the bake'
              : 'Start next step',
          icon: index == activeBakeSteps.length - 1
              ? Icons.check_rounded
              : Icons.play_arrow_rounded,
          onTap: () {
            if (index < activeBakeSteps.length - 1) {
              ref.read(activeStepIndexProvider.notifier).state = index + 1;
            } else {
              context.push('/log');
            }
          },
        ),
        const SizedBox(height: 10),
        GhostButton(
          label: 'Open live bake timer',
          icon: Icons.timer_outlined,
          onTap: () => context.push('/bake'),
        ),
        const SizedBox(height: 14),
        Center(
          child: Text(
            'TIMES SHIFT WITH DOUGH TEMPERATURE',
            style: ProofText.mono(
              context,
              size: 7.5,
              letterSpacing: 1.2,
              color: ProofColors.muted,
            ),
          ),
        ),
      ],
    );
  }
}
