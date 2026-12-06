import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/ui.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(journalStatsProvider);

    return ProofPage(
      bottomNav: const ProofBottomNav(index: 0),
      header: ProofHeader(
        eyebrow: '$todayShort  /  TODAY',
        title: 'Good morning,\nbaker.',
        subtitle: 'The kitchen is cool, the starter is awake, and there is bread to be made.',
        trailing: IconSquare(
          icon: Icons.notifications_none_rounded,
          onTap: () {},
        ),
      ),
      children: [
        ProofCard(
          onTap: () => context.push('/starter'),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 86,
                height: 104,
                decoration: BoxDecoration(
                  color: ProofColors.proofSoft.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Center(
                  child: StarterJar(
                    width: 72,
                    height: 94,
                    health: 86,
                    animate: false,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          starterName,
                          style: ProofText.display(
                            context,
                            size: 24,
                            height: 1,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const ProofPill(
                          label: 'Ready',
                          color: ProofColors.proof,
                          background: ProofColors.proofSoft,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'Peaked 2 hr ago  ·  $starterTemp°C',
                      style: ProofText.body(
                        context,
                        size: 11.5,
                        color: ProofColors.muted,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: LinearProgressIndicator(
                              value: starterHealth / 100,
                              minHeight: 7,
                              backgroundColor: ProofColors.flourDeep,
                              valueColor: const AlwaysStoppedAnimation(
                                ProofColors.proof,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '$starterHealth%',
                          style: ProofText.mono(
                            context,
                            size: 9,
                            color: ProofColors.proof,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 17,
                color: ProofColors.muted,
              ),
            ],
          ),
        ),
        SectionLabel(
          "Today's plan",
          trailing: Text(
            '3 STEPS',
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
              for (var i = 0; i < todayTasks.length; i++) ...[
                TaskRow(
                  task: todayTasks[i],
                  onTap: todayTasks[i].active
                      ? () => context.push('/timeline')
                      : null,
                ),
                if (i < todayTasks.length - 1)
                  const Divider(height: 1, indent: 42),
              ],
            ],
          ),
        ),
        SectionLabel(
          'On the bench',
          trailing: Text(
            '42% COMPLETE',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.proof,
            ),
          ),
        ),
        ProofCard(
          onTap: () => context.push('/bake'),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 116,
                    height: 104,
                    decoration: BoxDecoration(
                      color: ProofColors.flourDeep,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: BreadPortrait(seed: 4, width: 112, height: 92),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SATURDAY COUNTRY',
                          style: ProofText.mono(
                            context,
                            size: 8,
                            letterSpacing: 1.2,
                            color: ProofColors.crust,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Saturday\ncountry',
                          style: ProofText.display(
                            context,
                            size: 25,
                            height: 0.92,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Bulk ferment, 2 hr 10 min in',
                          style: ProofText.body(
                            context,
                            size: 11,
                            color: ProofColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ProgressRing(
                    value: 0.42,
                    size: 54,
                    stroke: 5,
                    color: ProofColors.crust,
                    child: Text(
                      '42',
                      style: ProofText.mono(
                        context,
                        size: 9,
                        color: ProofColors.crust,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ProofColors.butterSoft.withValues(alpha: 0.62),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: ProofColors.crustDeep,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Next stretch & fold in 18 min',
                        style: ProofText.body(
                          context,
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: ProofColors.crustDeep,
                        ),
                      ),
                    ),
                    Text(
                      'OPEN  →',
                      style: ProofText.mono(
                        context,
                        size: 8,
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
          'Your ledger',
          trailing: Text(
            'ALL BAKES  →',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.crust,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          child: Row(
            children: [
              Expanded(
                child: StatBlock(
                  value: '${stats.bakes}',
                  label: 'bakes logged',
                ),
              ),
              Container(width: 1, height: 30, color: ProofColors.line),
              Expanded(
                child: StatBlock(
                  value: '${stats.average}',
                  label: 'average score',
                  align: CrossAxisAlignment.center,
                ),
              ),
              Container(width: 1, height: 30, color: ProofColors.line),
              Expanded(
                child: StatBlock(
                  value: '${stats.best}',
                  label: 'personal best',
                  align: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'One good read',
          trailing: Text(
            'LEARN  →',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.crust,
            ),
          ),
        ),
        ArticleListCard(
          article: articles.first,
          variant: 0,
          onTap: () => context.go('/learn'),
        ),
      ],
    );
  }
}
