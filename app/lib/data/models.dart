import 'package:flutter/material.dart';

enum BakeStatus { active, planned, complete }

enum StepKind { feed, mix, rest, fold, shape, proof, bake, cool }

class BakeStep {
  const BakeStep({
    required this.label,
    required this.time,
    required this.duration,
    required this.detail,
    required this.kind,
  });

  final String label;
  final String time;
  final String duration;
  final String detail;
  final StepKind kind;
}

class Bake {
  const Bake({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.hydration,
    required this.wholeGrain,
    required this.salt,
    required this.starter,
    required this.score,
    required this.crumb,
    required this.crust,
    required this.flavor,
    required this.notes,
    required this.status,
    required this.seed,
    required this.duration,
    required this.wouldRepeat,
    this.steps = const [],
  });

  final String id;
  final String title;
  final String subtitle;
  final String date;
  final int hydration;
  final int wholeGrain;
  final double salt;
  final int starter;
  final int score;
  final double crumb;
  final double crust;
  final double flavor;
  final String notes;
  final BakeStatus status;
  final int seed;
  final String duration;
  final bool wouldRepeat;
  final List<BakeStep> steps;

  Bake copyWith({
    String? title,
    String? subtitle,
    String? date,
    int? hydration,
    int? wholeGrain,
    double? salt,
    int? starter,
    int? score,
    double? crumb,
    double? crust,
    double? flavor,
    String? notes,
    BakeStatus? status,
    int? seed,
    String? duration,
    bool? wouldRepeat,
    List<BakeStep>? steps,
  }) {
    return Bake(
      id: id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      date: date ?? this.date,
      hydration: hydration ?? this.hydration,
      wholeGrain: wholeGrain ?? this.wholeGrain,
      salt: salt ?? this.salt,
      starter: starter ?? this.starter,
      score: score ?? this.score,
      crumb: crumb ?? this.crumb,
      crust: crust ?? this.crust,
      flavor: flavor ?? this.flavor,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      seed: seed ?? this.seed,
      duration: duration ?? this.duration,
      wouldRepeat: wouldRepeat ?? this.wouldRepeat,
      steps: steps ?? this.steps,
    );
  }
}

class StarterFeed {
  const StarterFeed({
    required this.relative,
    required this.time,
    required this.ratio,
    required this.note,
    required this.temp,
  });

  final String relative;
  final String time;
  final String ratio;
  final String note;
  final String temp;
}

class Flour {
  const Flour({
    required this.name,
    required this.mill,
    required this.protein,
    required this.remaining,
    required this.total,
    required this.color,
    required this.note,
  });

  final String name;
  final String mill;
  final String protein;
  final double remaining;
  final double total;
  final Color color;
  final String note;
}

class Article {
  const Article({
    required this.id,
    required this.title,
    required this.category,
    required this.minutes,
    required this.excerpt,
    required this.body,
    required this.accent,
    required this.accentSoft,
  });

  final String id;
  final String title;
  final String category;
  final int minutes;
  final String excerpt;
  final List<String> body;
  final Color accent;
  final Color accentSoft;
}

class DayTask {
  const DayTask({
    required this.title,
    required this.time,
    required this.note,
    required this.done,
    required this.active,
  });

  final String title;
  final String time;
  final String note;
  final bool done;
  final bool active;
}

class ShoppingItem {
  const ShoppingItem({
    required this.name,
    required this.amount,
    required this.done,
  });

  final String name;
  final String amount;
  final bool done;

  ShoppingItem copyWith({bool? done}) {
    return ShoppingItem(name: name, amount: amount, done: done ?? this.done);
  }
}
