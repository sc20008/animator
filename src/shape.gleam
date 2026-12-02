//// The drawing Path types produced by the evaluator and rendered by the
//// animator.
////
//// The canvas maps a 1000-wide box centred on the origin onto its full size, and
//// x, y, and thickness are all in those units.

/// A point in world coordinates.
pub type Point {
  Point(x: Float, y: Float)
}

pub type Shape {
  Line(start: Point, end: Point)
  /// A limb segment: rendered as a shaft plus joint discs at both ends.
  Bone(start: Point, end: Point)
  /// A straight stroke with an explicit hue in [0, 359].
  ColorLine(start: Point, end: Point, hue: Int)
  /// A circular arc. Angles are degrees; 0° points right and angles grow clockwise
  /// to match the canvas's downward-positive y axis.
  Arc(center: Point, radius: Float, start_angle: Float, end_angle: Float)
  /// A filled heart centred on `center`. `size` is roughly half-width.
  Heart(center: Point, size: Float)
}

pub type Path {
  // start and end are the times (in tenths of a second) between which the path is
  // drawn: the reveal runs linearly from nothing at start to the complete shape at
  // end. A path with end <= start appears complete the moment it starts.
  Path(shape: Shape, start: Float, end: Float, thickness: Float)
}
