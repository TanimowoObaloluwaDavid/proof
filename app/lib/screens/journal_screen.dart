import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(journalStatsProvider);
    final bakes = ref.watch(filteredJournalProvider);
    final filter = ref.watch(journalFilterProvider);

    return ProofPage(
      bottomNav: const ProofBottomNav(index: 1),
      header: ProofHeader(
        eyebrow: 'THE LEDGER  /  ALL BAKES',
        title: 'The journal.',
        subtitle: 'Every loaf, with its numbers and its small lessons.',
        trailing: IconSquare(
          icon: Icons.add_rounded,
          onTap: () => context.push('/log'),
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          color: ProofColors.paper,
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
                  value: '${stats.average}',
                  label: 'average',
                  align: CrossAxisAlignment.center,
                ),
              ),
              Container(width: 1, height: 31, color: ProofColors.line),
              Expanded(
                child: StatBlock(
                  value: '${stats.best}',
                  label: 'best',
                  align: CrossAxisAlignment.center,
                ),
              ),
              Container(width: 1, height: 31, color: ProofColors.line),
              Expanded(
                child: StatBlock(
                  value: '${stats.repeat}',
                  label: 'to repeat',
                  align: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final item in ['All', 'Country', 'Rye', 'Seeded'])
                Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: _FilterChip(
                    label: item,
                    selected: filter == item,
                    onTap: () {
                      ref.read(journalFilterProvider.notifier).state = item;
                    },
                  ),
                ),
            ],
          ),
        ),
        SectionLabel(
          '${bakes.length} LOAVES',
          trailing: Text(
            'NEWEST FIRST',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        if (bakes.isEmpty)
          ProofCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                const Icon(
                  Icons.menu_book_outlined,
                  size: 28,
                  color: ProofColors.muted,
                ),
                const SizedBox(height: 10),
                Text(
                  'No loaves here yet.',
                  style: ProofText.display(
                    context,
                    size: 22,
                    height: 1,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Log a bake and it will appear in the journal.',
                  textAlign: TextAlign.center,
                  style: ProofText.body(
                    context,
                    size: 12,
                    color: ProofColors.muted,
                  ),
                ),
              ],
            ),
          )
        else
          for (final bake in bakes)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: BakeListCard(
                bake: bake,
                onTap: () {
                  ref.read(selectedBakeIdProvider.notifier).state = bake.id;
                  context.push('/recap');
                },
              ),
            ),
        const SizedBox(height: 8),
        GhostButton(
          label: 'Log today’s bake',
          icon: Icons.add_rounded,
          onTap: () => context.push('/log'),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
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
      borderRadius: BorderRadius.circular(100),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 170),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? ProofColors.ink : ProofColors.paper,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: selected ? ProofColors.ink : ProofColors.line,
          ),
        ),
        child: Text(
          label.toUpperCase(),
          style: ProofText.mono(
            context,
            size: 8,
            letterSpacing: 1,
            color: selected ? ProofColors.paper : ProofColors.muted,
          ),
        ),
      ),
    );
  }
}
