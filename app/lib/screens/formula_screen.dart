import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

class FormulaScreen extends ConsumerWidget {
  const FormulaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formula = ref.watch(formulaProvider);
    final style = ref.watch(selectedLoafStyleProvider);
    final hydration = ref.watch(hydrationProvider);
    final wholeGrain = ref.watch(wholeGrainProvider);
    final salt = ref.watch(saltProvider);
    final starter = ref.watch(starterPercentProvider);

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'NEW BAKE  /  FORMULA',
        title: 'The formula.',
        subtitle: 'Start with a loaf in mind. The numbers will follow the feel.',
        trailing: IconSquare(
          icon: Icons.bookmark_border_rounded,
          onTap: () {},
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.all(18),
          color: ProofColors.proofSoft.withValues(alpha: 0.48),
          borderColor: ProofColors.proof.withValues(alpha: 0.16),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${formula.loafWeight}',
                    style: ProofText.display(
                      context,
                      size: 66,
                      height: 0.82,
                      letterSpacing: -2.2,
                      color: ProofColors.proofDeep,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Text(
                      'G',
                      style: ProofText.mono(
                        context,
                        size: 12,
                        color: ProofColors.proof,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'TOTAL DOUGH',
                        style: ProofText.mono(
                          context,
                          size: 8,
                          letterSpacing: 1.2,
                          color: ProofColors.proof,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$hydration% hydration',
                        style: ProofText.body(
                          context,
                          size: 11,
                          color: ProofColors.proofDeep,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: LinearProgressIndicator(
                  value: hydration / 100,
                  minHeight: 8,
                  backgroundColor: ProofColors.paper.withValues(alpha: 0.7),
                  valueColor: const AlwaysStoppedAnimation(ProofColors.proof),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const ProofPill(
                    label: 'Country',
                    color: ProofColors.proofDeep,
                    background: ProofColors.paper,
                    compact: true,
                  ),
                  const SizedBox(width: 7),
                  ProofPill(
                    label: '${formula.whiteFlour} g white',
                    color: ProofColors.muted,
                    background: ProofColors.paper.withValues(alpha: 0.7),
                    compact: true,
                  ),
                  const Spacer(),
                  Text(
                    '${formula.starter} g levain',
                    style: ProofText.mono(
                      context,
                      size: 8,
                      color: ProofColors.proof,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionLabel('Loaf style'),
        Row(
          children: [
            for (final item in ['Country', 'Rye', 'Olive'])
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: item == 'Olive' ? 0 : 8,
                  ),
                  child: _StyleChip(
                    label: item,
                    selected: style == item,
                    onTap: () {
                      ref.read(selectedLoafStyleProvider.notifier).state = item;
                      if (item == 'Country') {
                        ref.read(hydrationProvider.notifier).state = 78;
                        ref.read(wholeGrainProvider.notifier).state = 20;
                        ref.read(starterPercentProvider.notifier).state = 20;
                      } else if (item == 'Rye') {
                        ref.read(hydrationProvider.notifier).state = 72;
                        ref.read(wholeGrainProvider.notifier).state = 30;
                        ref.read(starterPercentProvider.notifier).state = 18;
                      } else {
                        ref.read(hydrationProvider.notifier).state = 80;
                        ref.read(wholeGrainProvider.notifier).state = 15;
                        ref.read(starterPercentProvider.notifier).state = 20;
                      }
                    },
                  ),
                ),
              ),
          ],
        ),
        SectionLabel('Dial it in'),
        ProofCard(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
          child: Column(
            children: [
              _FormulaSlider(
                label: 'Hydration',
                value: '$hydration%',
                sliderValue: hydration.toDouble(),
                min: 65,
                max: 90,
                divisions: 25,
                onChanged: (value) {
                  ref.read(hydrationProvider.notifier).state = value.round();
                },
              ),
              const Divider(height: 18),
              _FormulaSlider(
                label: 'Whole grain',
                value: '$wholeGrain%',
                sliderValue: wholeGrain.toDouble(),
                min: 0,
                max: 50,
                divisions: 10,
                onChanged: (value) {
                  ref.read(wholeGrainProvider.notifier).state = value.round();
                },
              ),
              const Divider(height: 18),
              _FormulaSlider(
                label: 'Salt',
                value: '${salt.toStringAsFixed(1)}%',
                sliderValue: salt,
                min: 1.5,
                max: 3.0,
                divisions: 15,
                onChanged: (value) {
                  ref.read(saltProvider.notifier).state =
                      (value * 10).round() / 10;
                },
              ),
              const Divider(height: 18),
              _FormulaSlider(
                label: 'Levain',
                value: '$starter%',
                sliderValue: starter.toDouble(),
                min: 10,
                max: 30,
                divisions: 20,
                onChanged: (value) {
                  ref.read(starterPercentProvider.notifier).state = value.round();
                },
              ),
            ],
          ),
        ),
        SectionLabel(
          'Ingredient list',
          trailing: Text(
            'BAKER’S %',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _IngredientRow(
                name: 'Stoneground white',
                detail: 'base flour',
                grams: formula.whiteFlour,
                color: ProofColors.butter,
                percent: '${formula.whiteFlourPercent}%',
              ),
              const Divider(height: 18),
              _IngredientRow(
                name: 'Whole wheat',
                detail: 'stoneground',
                grams: formula.wholeGrainFlour,
                color: ProofColors.crust,
                percent: '${formula.wholeGrainFlourPercent}%',
              ),
              const Divider(height: 18),
              _IngredientRow(
                name: 'Water',
                detail: 'added · $hydration% total',
                grams: formula.water,
                color: ProofColors.proof,
                percent: '${formula.waterPercent}%',
              ),
              const Divider(height: 18),
              _IngredientRow(
                name: 'Levain',
                detail: '100% hydration',
                grams: formula.starter,
                color: ProofColors.sage,
                percent: '$starter%',
              ),
              const Divider(height: 18),
              _IngredientRow(
                name: 'Fine sea salt',
                detail: 'add after autolyse',
                grams: formula.salt,
                color: ProofColors.lineStrong,
                percent: '${salt.toStringAsFixed(1)}%',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Use this formula',
          icon: Icons.arrow_forward_rounded,
          onTap: () => context.push('/timeline'),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            'Hydration includes the water in your levain.',
            style: ProofText.mono(
              context,
              size: 7.5,
              letterSpacing: 0.6,
              color: ProofColors.muted,
            ),
          ),
        ),
      ],
    );
  }
}

class _StyleChip extends StatelessWidget {
  const _StyleChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? ProofColors.ink : ProofColors.paper,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected ? ProofColors.ink : ProofColors.line,
          ),
        ),
        child: Column(
          children: [
            Icon(
              label == 'Country'
                  ? Icons.circle_outlined
                  : label == 'Rye'
                  ? Icons.grain_rounded
                  : Icons.eco_outlined,
              size: 17,
              color: selected ? ProofColors.butter : ProofColors.muted,
            ),
            const SizedBox(height: 5),
            Text(
              label.toUpperCase(),
              style: ProofText.mono(
                context,
                size: 8,
                letterSpacing: 1,
                color: selected ? ProofColors.paper : ProofColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormulaSlider extends StatelessWidget {
  const _FormulaSlider({
    required this.label,
    required this.value,
    required this.sliderValue,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String label;
  final String value;
  final double sliderValue;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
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
            Text(
              value,
              style: ProofText.mono(
                context,
                size: 10,
                color: ProofColors.crust,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: ProofColors.crust,
            inactiveTrackColor: ProofColors.flourDeep,
            thumbColor: ProofColors.paper,
            overlayColor: ProofColors.crustSoft,
            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 7,
              elevation: 2,
            ),
            trackHeight: 3,
            tickMarkShape: SliderTickMarkShape.noTickMark,
          ),
          child: Slider(
            value: sliderValue.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({
    required this.name,
    required this.detail,
    required this.grams,
    required this.color,
    required this.percent,
  });

  final String name;
  final String detail;
  final int grams;
  final Color color;
  final String percent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: ProofText.body(
                  context,
                  size: 12.5,
                  weight: FontWeight.w500,
                ),
              ),
              Text(
                detail,
                style: ProofText.body(
                  context,
                  size: 10,
                  color: ProofColors.muted,
                ),
              ),
            ],
          ),
        ),
        Text(
          percent,
          style: ProofText.mono(
            context,
            size: 8,
            color: ProofColors.muted,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          '$grams g',
          style: ProofText.mono(
            context,
            size: 10.5,
            color: ProofColors.ink,
          ),
        ),
      ],
    );
  }
}
