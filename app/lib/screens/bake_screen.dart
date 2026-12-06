import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

class BakeScreen extends ConsumerStatefulWidget {
  const BakeScreen({super.key});

  @override
  ConsumerState<BakeScreen> createState() => _BakeScreenState();
}

class _BakeScreenState extends ConsumerState<BakeScreen> {
  int _seconds = 18 * 60 + 24;
  bool _running = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_running || !mounted) return;
      if (_seconds <= 0) {
        setState(() => _running = false);
        return;
      }
      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _clock {
    final minutes = (_seconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final stepIndex = ref.watch(activeStepIndexProvider);
    final step = activeBakeSteps[stepIndex.clamp(0, activeBakeSteps.length - 1)];
    final next = stepIndex < activeBakeSteps.length - 1
        ? activeBakeSteps[stepIndex + 1]
        : activeBakeSteps.last;

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'LIVE BAKE  /  SATURDAY COUNTRY',
        title: 'Hold the heat.',
        subtitle: 'One timer, one step, and a kitchen that smells like it is working.',
        trailing: IconSquare(
          icon: Icons.notifications_none_rounded,
          onTap: () {},
        ),
      ),
      children: [
        Center(
          child: ProgressRing(
            value: 0.42,
            size: 238,
            stroke: 11,
            color: ProofColors.crust,
            track: ProofColors.flourDeep,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'BULK FERMENT',
                  style: ProofText.mono(
                    context,
                    size: 8,
                    letterSpacing: 1.3,
                    color: ProofColors.crust,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  _clock,
                  style: ProofText.display(
                    context,
                    size: 58,
                    height: 0.9,
                    letterSpacing: -2.4,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _running
                            ? ProofColors.proof
                            : ProofColors.lineStrong,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      _running ? 'RUNNING' : 'PAUSED',
                      style: ProofText.mono(
                        context,
                        size: 7.5,
                        letterSpacing: 1,
                        color: _running ? ProofColors.proof : ProofColors.muted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: () => setState(() => _running = !_running),
                  style: FilledButton.styleFrom(
                    backgroundColor: ProofColors.ink,
                    foregroundColor: ProofColors.paper,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _running
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 18,
                      ),
                      const SizedBox(width: 7),
                      Text(
                        _running ? 'Pause' : 'Resume',
                        style: ProofText.body(
                          context,
                          size: 12.5,
                          weight: FontWeight.w700,
                          color: ProofColors.paper,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Note added to the bake.',
                          style: ProofText.body(
                            context,
                            size: 12,
                            color: ProofColors.paper,
                          ),
                        ),
                        backgroundColor: ProofColors.proofDeep,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ProofColors.ink,
                    side: const BorderSide(color: ProofColors.line),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.edit_note_rounded, size: 18),
                      const SizedBox(width: 7),
                      Text(
                        'Add note',
                        style: ProofText.body(
                          context,
                          size: 12.5,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        SectionLabel('Right now'),
        ProofCard(
          padding: const EdgeInsets.all(18),
          color: ProofColors.paper,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ProofPill(
                    label: '${stepIndex + 1} OF ${activeBakeSteps.length}',
                    color: ProofColors.crust,
                    background: ProofColors.crustSoft,
                    compact: true,
                  ),
                  const Spacer(),
                  Text(
                    step.time,
                    style: ProofText.mono(
                      context,
                      size: 9,
                      color: ProofColors.muted,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                step.label,
                style: ProofText.display(
                  context,
                  size: 29,
                  height: 1,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                step.detail,
                style: ProofText.body(
                  context,
                  size: 12.5,
                  height: 1.45,
                  color: ProofColors.muted,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _QuickStat(
                    icon: Icons.thermostat_rounded,
                    value: '24°C',
                    label: 'dough',
                  ),
                  _QuickStat(
                    icon: Icons.water_drop_outlined,
                    value: '78%',
                    label: 'hydration',
                  ),
                  _QuickStat(
                    icon: Icons.schedule_rounded,
                    value: step.duration,
                    label: 'duration',
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionLabel('Next up'),
        ProofCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: ProofColors.proofSoft,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.gesture_rounded,
                  size: 20,
                  color: ProofColors.proof,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      next.label,
                      style: ProofText.body(
                        context,
                        size: 13.5,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${next.time}  ·  ${next.duration}',
                      style: ProofText.mono(
                        context,
                        size: 8.5,
                        color: ProofColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => context.push('/timeline'),
                child: Text(
                  'VIEW',
                  style: ProofText.mono(
                    context,
                    size: 8,
                    color: ProofColors.crust,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        PrimaryButton(
          label: 'Finish this step',
          icon: Icons.check_rounded,
          onTap: () {
            if (stepIndex < activeBakeSteps.length - 1) {
              ref.read(activeStepIndexProvider.notifier).state = stepIndex + 1;
              setState(() {
                _seconds = 18 * 60 + 24;
                _running = true;
              });
            } else {
              context.push('/log');
            }
          },
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            'THE DOUGH IS IN CHARGE NOW',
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

class _QuickStat extends StatelessWidget {
  const _QuickStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: ProofColors.muted),
          const SizedBox(height: 5),
          Text(
            value,
            style: ProofText.mono(
              context,
              size: 10,
              color: ProofColors.ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label.toUpperCase(),
            style: ProofText.mono(
              context,
              size: 7,
              letterSpacing: 0.7,
              color: ProofColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
