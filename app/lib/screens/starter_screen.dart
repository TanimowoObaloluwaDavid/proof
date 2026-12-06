import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/ui.dart';

class StarterScreen extends ConsumerWidget {
  const StarterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lastFed = ref.watch(lastFedLabelProvider);
    final feeds = ref.watch(feedCountProvider);

    return ProofPage(
      header: ProofHeader(
        onBack: () => context.pop(),
        eyebrow: 'STARTER  /  $starterName',
        title: 'A living thing.',
        subtitle: 'The smallest part of the bake, and the one that decides everything.',
        trailing: IconSquare(
          icon: Icons.more_horiz_rounded,
          onTap: () {},
        ),
      ),
      children: [
        ProofCard(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
          color: ProofColors.proofSoft.withValues(alpha: 0.58),
          borderColor: ProofColors.proof.withValues(alpha: 0.18),
          child: Column(
            children: [
              Row(
                children: [
                  const StarterJar(width: 136, height: 172, health: starterHealth),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProofPill(
                          label: 'FERMENTING WELL',
                          color: ProofColors.proof,
                          background: ProofColors.paper.withValues(alpha: 0.8),
                          icon: Icons.trending_up_rounded,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$starterHealth / 100',
                          style: ProofText.display(
                            context,
                            size: 38,
                            height: 1,
                            color: ProofColors.proofDeep,
                            letterSpacing: -1,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'starter health',
                          style: ProofText.mono(
                            context,
                            size: 8,
                            color: ProofColors.proof,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Domed, bubbly, and smelling of green apple. Use it in the next two hours.',
                          style: ProofText.body(
                            context,
                            size: 11.5,
                            height: 1.4,
                            color: ProofColors.proofDeep,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: ProofColors.paper.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: StatBlock(
                        value: '100%',
                        label: 'hydration',
                        align: CrossAxisAlignment.center,
                      ),
                    ),
                    Container(width: 1, height: 28, color: ProofColors.line),
                    Expanded(
                      child: StatBlock(
                        value: '24°',
                        label: 'kitchen',
                        align: CrossAxisAlignment.center,
                      ),
                    ),
                    Container(width: 1, height: 28, color: ProofColors.line),
                    Expanded(
                      child: StatBlock(
                        value: lastFed,
                        label: 'last fed',
                        align: CrossAxisAlignment.center,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'Next feed',
          trailing: Text(
            '$feeds ${feeds == 1 ? 'FEED' : 'FEEDS'} THIS WEEK',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.muted,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ProofColors.butterSoft,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: ProofColors.butter),
                ),
                child: const Icon(
                  Icons.schedule_rounded,
                  color: ProofColors.crustDeep,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Feed in about 5 hours',
                      style: ProofText.body(
                        context,
                        size: 14,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '1 : 1 : 1  ·  stoneground white',
                      style: ProofText.mono(
                        context,
                        size: 8.5,
                        color: ProofColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 40,
                child: FilledButton(
                  onPressed: () {
                    ref.read(lastFedLabelProvider.notifier).state = 'just now';
                    ref.read(feedCountProvider.notifier).state++;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Doughlene has been fed. See you in 5 hours.',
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
                  style: FilledButton.styleFrom(
                    backgroundColor: ProofColors.crust,
                    foregroundColor: ProofColors.paper,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  child: Text(
                    'Feed',
                    style: ProofText.body(
                      context,
                      size: 12,
                      weight: FontWeight.w700,
                      color: ProofColors.paper,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionLabel(
          'Feed history',
          trailing: Text(
            '412 DAYS STRONG',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.proof,
            ),
          ),
        ),
        ProofCard(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 6),
          child: Column(
            children: [
              for (var i = 0; i < starterFeeds.length; i++)
                _FeedRow(
                  feed: starterFeeds[i],
                  last: i == starterFeeds.length - 1,
                  highlight: i == 0 && lastFed == 'just now',
                ),
            ],
          ),
        ),
        SectionLabel('Today’s note'),
        ProofCard(
          color: ProofColors.butterSoft.withValues(alpha: 0.55),
          borderColor: ProofColors.butter.withValues(alpha: 0.45),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.format_quote_rounded,
                size: 22,
                color: ProofColors.crust,
              ),
              const SizedBox(height: 8),
              Text(
                'It smells like a green apple and a warm kitchen. The dome held for nearly an hour before it started to fall.',
                style: ProofText.display(
                  context,
                  size: 20,
                  height: 1.2,
                  style: FontStyle.italic,
                  color: ProofColors.inkSoft,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'SUN 06 DEC  ·  08:12',
                style: ProofText.mono(
                  context,
                  size: 8,
                  color: ProofColors.crustDeep,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GhostButton(
          label: 'Open bake formula',
          icon: Icons.science_outlined,
          onTap: () => context.push('/formula'),
        ),
      ],
    );
  }
}

class _FeedRow extends StatelessWidget {
  const _FeedRow({
    required this.feed,
    required this.last,
    required this.highlight,
  });

  final StarterFeed feed;
  final bool last;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 22,
          child: Column(
            children: [
              Container(
                width: 11,
                height: 11,
                margin: const EdgeInsets.only(top: 3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: highlight ? ProofColors.crust : ProofColors.proof,
                  border: Border.all(
                    color: highlight
                        ? ProofColors.crustSoft
                        : ProofColors.proofSoft,
                    width: 3,
                  ),
                ),
              ),
              if (!last)
                Container(
                  width: 1,
                  height: 67,
                  color: ProofColors.line,
                ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      feed.relative,
                      style: ProofText.body(
                        context,
                        size: 12.5,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      feed.time,
                      style: ProofText.mono(
                        context,
                        size: 8,
                        color: ProofColors.muted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '${feed.ratio}  ·  ${feed.temp}',
                  style: ProofText.mono(
                    context,
                    size: 8,
                    color: ProofColors.crust,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  feed.note,
                  style: ProofText.body(
                    context,
                    size: 11,
                    height: 1.35,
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
