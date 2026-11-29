import 'dart:math' as math;

import 'package:flutter_scene/src/geometry/billboard_geometry.dart';
import 'package:test/test.dart';

void main() {
  test(
    'a disc billboard stays inside the quad and outside the inscribed circle',
    () {
      const corners = billboardDiscCorners;
      expect(corners, hasLength(8));
      for (final (x, y) in corners) {
        expect(x.abs(), lessThanOrEqualTo(0.5));
        expect(y.abs(), lessThanOrEqualTo(0.5));
      }
      for (var i = 0; i < corners.length; i++) {
        final (ax, ay) = corners[i];
        final (bx, by) = corners[(i + 1) % corners.length];
        // Distance from the center to the edge's line; counterclockwise order
        // keeps the center on the left of every edge.
        final cross = (bx - ax) * (0 - ay) - (by - ay) * (0 - ax);
        final length = math.sqrt((bx - ax) * (bx - ax) + (by - ay) * (by - ay));
        expect(
          cross,
          greaterThan(0),
          reason: 'edge $i is not counterclockwise',
        );
        // Sides along the quad touch the circle as the quad's own sides do;
        // the cut corners keep a margin, so bilinear samples there are clear.
        final cut = ax != bx && ay != by;
        expect(
          cross / length,
          greaterThanOrEqualTo((cut ? 0.53 : 0.5) - 1e-9),
          reason: 'edge $i cuts into the circle',
        );
      }
    },
  );
}
