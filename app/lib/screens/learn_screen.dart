import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/illustrations.dart';
import '../widgets/ui.dart';

class LearnScreen extends ConsumerStatefulWidget {
  const LearnScreen({super.key});

  @override
  ConsumerState<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends ConsumerState<LearnScreen> {
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final saved = ref.watch(savedArticleIdsProvider);
    final visible = _category == 'All'
        ? articles
        : articles.where((article) => article.category == _category).toList();

    return ProofPage(
      bottomNav: const ProofBottomNav(index: 2),
      header: ProofHeader(
        eyebrow: 'LEARN  /  FIELD NOTES',
        title: 'Read the dough.',
        subtitle: 'Short notes on starter, shaping, heat, and the things that go wrong.',
        trailing: IconSquare(
          icon: Icons.bookmark_border_rounded,
          onTap: () {},
        ),
      ),
      children: [
        ProofCard(
          onTap: () => _openArticle(context, articles.first),
          padding: const EdgeInsets.all(18),
          color: ProofColors.proofDeep,
          borderColor: ProofColors.proofDeep,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: ProofColors.butter,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      'EDITOR’S PICK',
                      style: ProofText.mono(
                        context,
                        size: 7,
                        letterSpacing: 1,
                        color: ProofColors.proofDeep,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${articles.first.minutes} MIN READ',
                    style: ProofText.mono(
                      context,
                      size: 7.5,
                      letterSpacing: 0.8,
                      color: ProofColors.proofSoft,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                articles.first.title,
                style: ProofText.display(
                  context,
                  size: 32,
                  height: 0.98,
                  letterSpacing: -0.8,
                  color: ProofColors.paper,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                articles.first.excerpt,
                style: ProofText.body(
                  context,
                  size: 12,
                  height: 1.45,
                  color: ProofColors.proofSoft.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Text(
                    'READ THE NOTE',
                    style: ProofText.mono(
                      context,
                      size: 8,
                      letterSpacing: 1,
                      color: ProofColors.butter,
                    ),
                  ),
                  const SizedBox(width: 7),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    size: 14,
                    color: ProofColors.butter,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final item in ['All', 'Starter', 'Shaping', 'Bake', 'Method'])
                Padding(
                  padding: const EdgeInsets.only(right: 7),
                  child: _CategoryChip(
                    label: item,
                    selected: _category == item,
                    onTap: () => setState(() => _category = item),
                  ),
                ),
            ],
          ),
        ),
        SectionLabel(
          _category == 'All' ? 'The library' : _category,
          trailing: Text(
            '${saved.length} SAVED',
            style: ProofText.mono(
              context,
              size: 8,
              color: ProofColors.proof,
            ),
          ),
        ),
        if (visible.isEmpty)
          ProofCard(
            padding: const EdgeInsets.all(26),
            child: Text(
              'No notes in this chapter yet.',
              style: ProofText.body(
                context,
                size: 12,
                color: ProofColors.muted,
              ),
            ),
          )
        else
          for (var i = 0; i < visible.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ArticleListCard(
                article: visible[i],
                variant: i,
                onTap: () => _openArticle(context, visible[i]),
              ),
            ),
        const SizedBox(height: 8),
        ProofCard(
          padding: const EdgeInsets.all(16),
          color: ProofColors.butterSoft,
          borderColor: ProofColors.butter,
          child: Row(
            children: [
              const Icon(
                Icons.local_library_outlined,
                size: 20,
                color: ProofColors.crustDeep,
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  'Your reading list is a living thing. Save what you want to come back to.',
                  style: ProofText.body(
                    context,
                    size: 11.5,
                    height: 1.4,
                    color: ProofColors.crustDeep,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openArticle(BuildContext context, Article article) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProofColors.ink.withValues(alpha: 0.55),
      builder: (context) => _ArticleSheet(article: article),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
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
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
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

class _ArticleSheet extends StatelessWidget {
  const _ArticleSheet({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.88;
    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: ProofColors.paper,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: ProofGrain(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 34),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: ProofColors.lineStrong,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  ArticleGlyph(
                    accent: article.accent,
                    background: article.accentSoft,
                    variant: 1,
                    size: 54,
                  ),
                  const Spacer(),
                  IconSquare(
                    icon: Icons.close_rounded,
                    onTap: () => context.pop(),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                '${article.category.toUpperCase()}  ·  ${article.minutes} MIN READ',
                style: ProofText.mono(
                  context,
                  size: 8,
                  letterSpacing: 1.2,
                  color: article.accent,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                article.title,
                style: ProofText.display(
                  context,
                  size: 38,
                  height: 0.97,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                article.excerpt,
                style: ProofText.body(
                  context,
                  size: 14,
                  height: 1.5,
                  color: ProofColors.inkSoft,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                height: 1,
                color: ProofColors.line,
              ),
              const SizedBox(height: 22),
              for (var i = 0; i < article.body.length; i++) ...[
                Text(
                  article.body[i],
                  style: ProofText.body(
                    context,
                    size: 13.5,
                    height: 1.65,
                    color: ProofColors.inkSoft,
                  ),
                ),
                if (i < article.body.length - 1) const SizedBox(height: 18),
              ],
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: article.accentSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(Icons.bookmark_added_outlined, size: 20, color: article.accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'A note for the next bake.',
                        style: ProofText.body(
                          context,
                          size: 12,
                          weight: FontWeight.w500,
                          color: article.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
