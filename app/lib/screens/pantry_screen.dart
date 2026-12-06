import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

class PantryScreen extends ConsumerWidget {
  const PantryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(shoppingListProvider);
    final remaining = ref.watch(shoppingRemainingProvider);
    final totalKg = flours.fold<double>(
      0,
      (total, flour) => total + flour.remaining,
    );

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'PANTRY  /  FLOURS & SUPPLIES',
        title: 'The pantry.',
        subtitle: 'What is on the shelf, what is running low, and what the next loaf needs.',
        trailing: IconSquare(
          icon: Icons.add_rounded,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'New pantry item sheet coming next.',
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
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.all(18),
          color: ProofColors.proofSoft.withValues(alpha: 0.5),
          borderColor: ProofColors.proof.withValues(alpha: 0.15),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ON THE SHELF',
                      style: ProofText.mono(
                        context,
                        size: 8,
                        letterSpacing: 1.2,
                        color: ProofColors.proof,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${totalKg.toStringAsFixed(1)} kg',
                      style: ProofText.display(
                        context,
                        size: 40,
                        height: 0.9,
                        letterSpacing: -1.2,
                        color: ProofColors.proofDeep,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'enough for about 6 loaves',
                      style: ProofText.body(
                        context,
                        size: 11,
                        color: ProofColors.proof,
                      ),
                    ),
                  ],
                ),
              ),
              Container(width: 1, height: 56, color: ProofColors.proof.withValues(alpha: 0.18)),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SHOPPING LIST',
                      style: ProofText.mono(
                        context,
                        size: 8,
                        letterSpacing: 1.2,
                        color: ProofColors.crust,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '$remaining items',
                      style: ProofText.display(
                        context,
                        size: 40,
                        height: 0.9,
                        letterSpacing: -1.2,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'for the next bake',
                      style: ProofText.body(
                        context,
                        size: 11,
                        color: ProofColors.crustDeep,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'Flours',
          trailing: Text(
            '4 OPEN BAGS',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        for (final flour in flours)
          Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: FlourCard(flour: flour),
          ),
        SectionLabel(
          'Shopping list',
          trailing: Text(
            '$remaining LEFT',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.crust,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                _ShoppingRow(
                  item: items[i],
                  onTap: () {
                    final updated = [...items];
                    updated[i] = items[i].copyWith(done: !items[i].done);
                    ref.read(shoppingListProvider.notifier).state = updated;
                  },
                ),
                if (i < items.length - 1)
                  const Divider(height: 1, indent: 34),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        GhostButton(
          label: 'Add something to the list',
          icon: Icons.add_rounded,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Pantry quick-add is ready for the next build.',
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
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'BUY LESS  ·  BAKE OFTEN  ·  SHARE THE LOAF',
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

class _ShoppingRow extends StatelessWidget {
  const _ShoppingRow({required this.item, required this.onTap});

  final ShoppingItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 21,
              height: 21,
              decoration: BoxDecoration(
                color: item.done ? ProofColors.proof : ProofColors.paper,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: item.done ? ProofColors.proof : ProofColors.lineStrong,
                ),
              ),
              child: item.done
                  ? const Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: ProofColors.paper,
                    )
                  : null,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Text(
                item.name,
                style: ProofText.body(
                  context,
                  size: 12.5,
                  color: item.done ? ProofColors.muted : ProofColors.ink,
                ),
              ),
            ),
            Text(
              item.amount,
              style: ProofText.mono(
                context,
                size: 8.5,
                color: ProofColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
