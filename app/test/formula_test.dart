import 'package:flutter_test/flutter_test.dart';
import 'package:proof/state/app_state.dart';

void main() {
  group('Formula', () {
    test('treats hydration as total water over total flour', () {
      const formula = Formula(
        loafWeight: 900,
        hydration: 78,
        wholeGrain: 20,
        saltPercent: 2.2,
        starterPercent: 20,
      );

      final totalWater = formula.water + formula.starter / 2;
      final hydration = totalWater / formula.flour * 100;

      expect(hydration, closeTo(78, 0.5));
      expect(formula.total, closeTo(900, 1));
    });

    test('keeps the bowl weights additive', () {
      const formula = Formula(
        loafWeight: 900,
        hydration: 78,
        wholeGrain: 20,
        saltPercent: 2.2,
        starterPercent: 20,
      );

      final bowlWeight =
          formula.whiteFlour +
          formula.wholeGrainFlour +
          formula.water +
          formula.starter +
          formula.salt;

      expect(bowlWeight, closeTo(900, 1));
      expect(formula.whiteFlour + formula.wholeGrainFlour, formula.addedFlour);
      expect(formula.wholeGrainFlour, greaterThan(0));
    });

    test('whole grain is a share of total flour', () {
      const formula = Formula(
        loafWeight: 800,
        hydration: 72,
        wholeGrain: 30,
        saltPercent: 2.4,
        starterPercent: 18,
      );

      expect(
        formula.wholeGrainFlour / formula.flour,
        closeTo(0.30, 0.01),
      );
    });
  });
}
