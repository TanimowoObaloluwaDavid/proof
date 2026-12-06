import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/illustrations.dart';
import '../widgets/ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProofPage(
      bottomNav: null,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
      children: [
        Row(
          children: [
            const ProofMark(size: 42),
            const SizedBox(width: 11),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PROOF',
                  style: ProofText.mono(
                    context,
                    size: 15,
                    letterSpacing: 3.2,
                    color: ProofColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'SOURDOUGH FIELD NOTES',
                  style: ProofText.mono(
                    context,
                    size: 7.5,
                    letterSpacing: 1.6,
                    color: ProofColors.muted,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              'NO. 01',
              style: ProofText.mono(
                context,
                size: 8,
                color: ProofColors.muted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 48),
        Text(
          'A QUIET COMPANION\nFOR PEOPLE WHO BAKE BY FEEL',
          style: ProofText.mono(
            context,
            size: 8.5,
            height: 1.55,
            letterSpacing: 1.35,
            color: ProofColors.crust,
          ),
        ),
        const SizedBox(height: 16),
        RichText(
          text: TextSpan(
            style: ProofText.display(
              context,
              size: 52,
              height: 0.92,
              letterSpacing: -2,
              weight: FontWeight.w500,
            ),
            children: [
              const TextSpan(text: 'Good bread,\n'),
              TextSpan(
                text: 'remembered.',
                style: ProofText.display(
                  context,
                  size: 52,
                  height: 0.92,
                  letterSpacing: -2,
                  weight: FontWeight.w400,
                  style: FontStyle.italic,
                  color: ProofColors.crust,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'A journal for your starter, your formulas, and every loaf that taught you something.',
          style: ProofText.body(
            context,
            size: 14,
            height: 1.5,
            color: ProofColors.inkSoft,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 285,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 245,
                height: 245,
                decoration: BoxDecoration(
                  color: ProofColors.proofSoft.withValues(alpha: 0.55),
                  shape: BoxShape.circle,
                ),
              ),
              const StarterJar(height: 238, width: 185),
              Positioned(
                left: 0,
                top: 38,
                child: _FloatTag(
                  eyebrow: 'STARTER',
                  label: '412 days',
                  color: ProofColors.butter,
                  align: CrossAxisAlignment.start,
                ),
              ),
              Positioned(
                right: 0,
                top: 92,
                child: _FloatTag(
                  eyebrow: 'HYDRATION',
                  label: '100%',
                  color: ProofColors.proof,
                  align: CrossAxisAlignment.end,
                ),
              ),
              Positioned(
                right: 8,
                bottom: 22,
                child: _FloatTag(
                  eyebrow: 'KITCHEN',
                  label: '24°C',
                  color: ProofColors.crust,
                  align: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: "Open today's bake",
          onTap: () => context.go('/today'),
        ),
        const SizedBox(height: 10),
        GhostButton(
          label: 'Read the method',
          icon: Icons.menu_book_outlined,
          onTap: () => context.go('/learn'),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            'NO ACCOUNTS  ·  NO STREAKS  ·  JUST BREAD',
            style: ProofText.mono(
              context,
              size: 7.5,
              letterSpacing: 1.3,
              color: ProofColors.muted,
            ),
          ),
        ),
      ],
    );
  }
}

class _FloatTag extends StatelessWidget {
  const _FloatTag({
    required this.eyebrow,
    required this.label,
    required this.color,
    required this.align,
  });

  final String eyebrow;
  final String label;
  final Color color;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: ProofColors.paper.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ProofColors.line),
        boxShadow: [
          BoxShadow(
            color: ProofColors.ink.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: align,
        children: [
          Text(
            eyebrow,
            style: ProofText.mono(
              context,
              size: 7,
              letterSpacing: 1.1,
              color: ProofColors.muted,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: ProofText.display(
              context,
              size: 20,
              height: 1,
              letterSpacing: -0.4,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
