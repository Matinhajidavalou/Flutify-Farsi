import 'package:flutter/widgets.dart';

/// Sliver constraints change on every scroll. Reuse the same grid and its
/// child delegate until the available width changes. The owner's next build
/// creates a new closure for fresh data, typography, or layout preferences.
Widget homeGridLayout(SliverGrid Function(double width) create) {
  double? width;
  SliverGrid? grid;
  return SliverLayoutBuilder(
    builder: (_, constraints) {
      final available = constraints.crossAxisExtent;
      if (available != width) {
        grid = create(available);
        width = available;
      }
      return grid!;
    },
  );
}
