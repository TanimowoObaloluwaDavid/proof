import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../data/fixtures.dart';
import '../data/models.dart';

final selectedBakeIdProvider = StateProvider<String>((ref) => 'sunday-country');

final selectedArticleIdProvider = StateProvider<String>((ref) => 'starter-telling');

final activeStepIndexProvider = StateProvider<int>((ref) => 2);

final journalProvider = StateProvider<List<Bake>>((ref) => [...bakeJournal]);

final journalFilterProvider = StateProvider<String>((ref) => 'All');

final feedCountProvider = StateProvider<int>((ref) => 1);

final lastFedLabelProvider = StateProvider<String>((ref) => '7 hr ago');

final hydrationProvider = StateProvider<int>((ref) => 78);

final wholeGrainProvider = StateProvider<int>((ref) => 20);

final saltProvider = StateProvider<double>((ref) => 2.2);

final starterPercentProvider = StateProvider<int>((ref) => 20);

final loafWeightProvider = StateProvider<int>((ref) => 900);

final selectedLoafStyleProvider = StateProvider<String>((ref) => 'Country');

final shoppingListProvider = StateProvider<List<ShoppingItem>>(
  (ref) => [...shoppingList],
);

final savedArticleIdsProvider = StateProvider<Set<String>>(
  (ref) => {'starter-telling', 'quiet-bake'},
);

final selectedBakeProvider = Provider<Bake>((ref) {
  final id = ref.watch(selectedBakeIdProvider);
  final journal = ref.watch(journalProvider);
  return journal.firstWhere(
    (bake) => bake.id == id,
    orElse: () => journal.first,
  );
});

final selectedArticleProvider = Provider<Article>((ref) {
  final id = ref.watch(selectedArticleIdProvider);
  return articles.firstWhere(
    (article) => article.id == id,
    orElse: () => articles.first,
  );
});

final activeStepProvider = Provider<BakeStep>((ref) {
  final index = ref.watch(activeStepIndexProvider);
  return activeBakeSteps[index.clamp(0, activeBakeSteps.length - 1)];
});

final formulaProvider = Provider<Formula>((ref) {
  return Formula(
    loafWeight: ref.watch(loafWeightProvider),
    hydration: ref.watch(hydrationProvider),
    wholeGrain: ref.watch(wholeGrainProvider),
    saltPercent: ref.watch(saltProvider),
    starterPercent: ref.watch(starterPercentProvider),
  );
});

final filteredJournalProvider = Provider<List<Bake>>((ref) {
  final filter = ref.watch(journalFilterProvider);
  final journal = ref.watch(journalProvider);
  if (filter == 'All') return journal;
  return journal.where((bake) {
    final text = '${bake.title} ${bake.subtitle}'.toLowerCase();
    return text.contains(filter.toLowerCase());
  }).toList();
});

final journalStatsProvider = Provider<JournalStats>((ref) {
  final journal = ref.watch(journalProvider);
  final scores = journal.map((bake) => bake.score).toList();
  final average = scores.isEmpty
      ? 0
      : (scores.reduce((a, b) => a + b) / scores.length).round();
  final best = scores.isEmpty ? 0 : scores.reduce((a, b) => a > b ? a : b);
  return JournalStats(
    bakes: journal.length,
    average: average,
    best: best,
    repeat: journal.where((bake) => bake.wouldRepeat).length,
  );
});

final shoppingRemainingProvider = Provider<int>((ref) {
  return ref.watch(shoppingListProvider).where((item) => !item.done).length;
});

class Formula {
  const Formula({
    required this.loafWeight,
    required this.hydration,
    required this.wholeGrain,
    required this.saltPercent,
    required this.starterPercent,
  });

  final int loafWeight;
  final int hydration;
  final int wholeGrain;
  final double saltPercent;
  final int starterPercent;

  double get _flourFactor => 1 + (hydration / 100) + (saltPercent / 100);

  /// Total flour, including the flour inside the levain.
  int get flour => (loafWeight / _flourFactor).round();

  int get starter => (flour * starterPercent / 100).round();

  int get levainFlour => (starter / 2).round();

  /// Flour that actually goes into the mixing bowl.
  int get addedFlour => flour - levainFlour;

  /// Added water, after the water inside the levain is accounted for.
  int get water => (flour * hydration / 100 - starter / 2).round();

  int get salt => (flour * saltPercent / 100).round();

  int get wholeGrainFlour => (flour * wholeGrain / 100).round();

  int get whiteFlour => addedFlour - wholeGrainFlour;

  int get whiteFlourPercent => (whiteFlour / flour * 100).round();

  int get wholeGrainFlourPercent => (wholeGrainFlour / flour * 100).round();

  int get waterPercent => (water / flour * 100).round();

  int get total => addedFlour + water + starter + salt;
}

class JournalStats {
  const JournalStats({
    required this.bakes,
    required this.average,
    required this.best,
    required this.repeat,
  });

  final int bakes;
  final int average;
  final int best;
  final int repeat;
}
