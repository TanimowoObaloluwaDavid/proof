import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/ui.dart';

class LogScreen extends ConsumerStatefulWidget {
  const LogScreen({super.key});

  @override
  ConsumerState<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends ConsumerState<LogScreen> {
  final _worked = TextEditingController();
  final _change = TextEditingController();
  double _crumb = 4.5;
  double _crust = 4.0;
  double _flavor = 4.5;
  bool _repeat = true;

  @override
  void dispose() {
    _worked.dispose();
    _change.dispose();
    super.dispose();
  }

  int get _score => ((_crumb + _crust + _flavor) / 3 * 20).round();

  @override
  Widget build(BuildContext context) {
    final formula = ref.watch(formulaProvider);

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'JOURNAL  /  LOG A BAKE',
        title: 'How did it go?',
        subtitle: 'The loaf is already a fact. The notes are how the next one gets better.',
        trailing: ScoreBadge(score: _score, size: 44),
      ),
      children: [
        Container(
          height: 210,
          decoration: BoxDecoration(
            color: ProofColors.flourDeep,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: ProofColors.line),
          ),
          child: Stack(
            children: [
              const Center(
                child: BreadPortrait(
                  seed: 3,
                  width: 260,
                  height: 190,
                  showCrumb: true,
                ),
              ),
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: ProofColors.paper.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: ProofColors.line),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.add_a_photo_outlined,
                        size: 13,
                        color: ProofColors.inkSoft,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'ADD PHOTO',
                        style: ProofText.mono(
                          context,
                          size: 7,
                          letterSpacing: 0.8,
                          color: ProofColors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'The scores',
          trailing: Text(
            'TAP TO RATE',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            children: [
              _RatingRow(
                label: 'Crumb',
                value: _crumb,
                onChanged: (value) => setState(() => _crumb = value),
              ),
              const Divider(height: 16),
              _RatingRow(
                label: 'Crust',
                value: _crust,
                onChanged: (value) => setState(() => _crust = value),
              ),
              const Divider(height: 16),
              _RatingRow(
                label: 'Flavour',
                value: _flavor,
                onChanged: (value) => setState(() => _flavor = value),
              ),
            ],
          ),
        ),
        SectionLabel('Baker’s notes'),
        ProofCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _worked,
                maxLines: 3,
                style: ProofText.body(context, size: 13),
                decoration: const InputDecoration(
                  hintText: 'What worked? The fold, the heat, the timing...',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const Divider(height: 20),
              TextField(
                controller: _change,
                maxLines: 2,
                style: ProofText.body(context, size: 13),
                decoration: const InputDecoration(
                  hintText: 'What would you change next time?',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ProofCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: ProofColors.proofSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.replay_rounded,
                  size: 18,
                  color: ProofColors.proof,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bake this again?',
                      style: ProofText.body(
                        context,
                        size: 13,
                        weight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Save it to your repeat list',
                      style: ProofText.body(
                        context,
                        size: 10.5,
                        color: ProofColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _repeat,
                onChanged: (value) => setState(() => _repeat = value),
                activeThumbColor: ProofColors.paper,
                activeTrackColor: ProofColors.proof,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Save to journal',
          icon: Icons.check_rounded,
          onTap: () {
            final journal = ref.read(journalProvider);
            final bake = Bake(
              id: 'bake-${journal.length + 1}',
              title: 'Sunday country',
              subtitle: '${formula.hydration}% hydration · ${formula.wholeGrain}% whole wheat',
              date: '6 Dec 2026',
              hydration: formula.hydration,
              wholeGrain: formula.wholeGrain,
              salt: formula.saltPercent,
              starter: formula.starterPercent,
              score: _score,
              crumb: _crumb,
              crust: _crust,
              flavor: _flavor,
              notes: [
                if (_worked.text.trim().isNotEmpty) _worked.text.trim(),
                if (_change.text.trim().isNotEmpty) _change.text.trim(),
                if (_worked.text.trim().isEmpty && _change.text.trim().isEmpty)
                  'A quiet bake. The crumb was open and the crust sang.',
              ].join(' '),
              status: BakeStatus.complete,
              seed: journal.length % 6,
              duration: '23 hr',
              wouldRepeat: _repeat,
            );
            ref.read(journalProvider.notifier).state = [bake, ...journal];
            ref.read(selectedBakeIdProvider.notifier).state = bake.id;
            context.go('/recap');
          },
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            'EVERY LOAF IS A NOTE TO THE NEXT ONE',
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

class _RatingRow extends StatelessWidget {
  const _RatingRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final double value;
  final ValueChanged<double> onChanged;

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
        const Spacer(),
        RatingDots(value: value, onChanged: onChanged),
      ],
    );
  }
}
