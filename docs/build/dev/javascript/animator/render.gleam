//// Convert each shape into a list of points called a RenderPath.

import gleam/float
import gleam/int
import gleam/list
import shape.{type Path, type Point, Arc, Bone, ColorLine, Heart, Line, Point}

/// One path as canvas.mjs setDrawing consumes it (field by field): the
/// polyline, stroke colour/width, and the start and end times (in tenths of a second)
/// between which the reveal runs — so the renderer's clock needs no shape
/// knowledge.
pub type RenderPath {
  RenderPath(
    points: List(Point),
    thickness: Float,
    color: String,
    start: Float,
    end: Float,
    /// When True, canvas.mjs also paints filled discs at the first and last points
    /// (used for Bone joints).
    joints: Bool,
    /// When True, canvas fills the closed polyline (used for Heart).
    filled: Bool,
  )
}

// ── The canvas (canvas.mjs) ───────────────────────────────────────────────────

/// Replace the drawing being animated in the page's
/// `<canvas id="animation-canvas">` element. If that element doesn't appear within
/// about 10 seconds, this logs an error to the browser console. This keeps the
/// current time, so a drawing that replaces a finished one appears complete. To
/// animate it from the start, also call reset_clock.
@external(javascript, "./canvas.mjs", "setDrawing")
pub fn set_drawing(paths: List(RenderPath)) -> Nil

/// Set the animation's speed, as a multiple of its normal speed: 1.0 is normal and
/// is where it starts, 0.0 pauses, and a negative rate plays it backward.
/// Time stops at the start of the drawing and when its last path finishes, so
/// playing a finished drawing again takes a call to reset_clock.
@external(javascript, "./canvas.mjs", "setSpeed")
pub fn set_speed(rate: Float) -> Nil

/// Jump the animation back to its start, where the canvas is empty.
@external(javascript, "./canvas.mjs", "resetClock")
pub fn reset_clock() -> Nil

/// Studio rack: kaleidoscope fold count, neon glow, and loop-on-finish.
@external(javascript, "./canvas.mjs", "setStudio")
pub fn set_studio(folds: Int, glow: Bool, loop: Bool) -> Nil

@external(javascript, "./math_ffi.mjs", "sin_deg")
fn sin_deg(degrees: Float) -> Float

@external(javascript, "./math_ffi.mjs", "cos_deg")
fn cos_deg(degrees: Float) -> Float

/// Expand one interpreter Path into one or more canvas strokes (Bones become a
/// shaft plus joint metadata; Arcs become polylines).
pub fn expand_path(path: Path, default_color: String) -> List(RenderPath) {
  case path.shape {
    Line(a, b) -> [
      stroke([a, b], path.thickness, default_color, path.start, path.end, False),
    ]
    ColorLine(a, b, hue) -> [
      stroke(
        [a, b],
        path.thickness,
        hue_color(hue),
        path.start,
        path.end,
        False,
      ),
    ]
    Bone(a, b) -> [
      stroke([a, b], path.thickness, default_color, path.start, path.end, True),
    ]
    Arc(center, radius, start_angle, end_angle) -> [
      stroke(
        arc_points(center, radius, start_angle, end_angle),
        path.thickness,
        default_color,
        path.start,
        path.end,
        False,
      ),
    ]
    Heart(center, size) -> [
      RenderPath(
        heart_points(center, size),
        path.thickness,
        "#e63946",
        path.start,
        path.end,
        False,
        True,
      ),
    ]
  }
}

pub fn render_path(path: Path, color: String) -> RenderPath {
  case expand_path(path, color) {
    [first, ..] -> first
    [] ->
      RenderPath([], path.thickness, color, path.start, path.end, False, False)
  }
}

fn stroke(
  points: List(Point),
  thickness: Float,
  color: String,
  start: Float,
  end: Float,
  joints: Bool,
) -> RenderPath {
  RenderPath(points, thickness, color, start, end, joints, False)
}

fn hue_color(hue: Int) -> String {
  let wrapped = int.absolute_value(hue % 360)
  "hsl(" <> int.to_string(wrapped) <> " 85% 68%)"
}

fn arc_points(
  center: Point,
  radius: Float,
  start_angle: Float,
  end_angle: Float,
) -> List(Point) {
  let span = end_angle -. start_angle
  let steps = case float.absolute_value(span) {
    s if s <. 1.0 -> 1
    s -> {
      let n = float.round(s /. 6.0)
      case n < 8 {
        True -> 8
        False ->
          case n > 72 {
            True -> 72
            False -> n
          }
      }
    }
  }
  let step = span /. int.to_float(steps)
  list.map(list_range(0, steps), fn(i) {
    let angle = start_angle +. step *. int.to_float(i)
    Point(
      center.x +. radius *. cos_deg(angle),
      center.y +. radius *. sin_deg(angle),
    )
  })
}

/// Classic parametric heart, scaled so `size` is about half-width, y+ downward.
fn heart_points(center: Point, size: Float) -> List(Point) {
  let scale = size /. 16.0
  list.map(list_range(0, 72), fn(i) {
    let t = int.to_float(i) *. 5.0
    let s = sin_deg(t)
    let c1 = cos_deg(t)
    let c2 = cos_deg(t *. 2.0)
    let c3 = cos_deg(t *. 3.0)
    let c4 = cos_deg(t *. 4.0)
    let x = 16.0 *. s *. s *. s
    let y = 0.0 -. { 13.0 *. c1 -. 5.0 *. c2 -. 2.0 *. c3 -. c4 }
    Point(center.x +. x *. scale, center.y +. y *. scale)
  })
}

fn list_range(from: Int, to: Int) -> List(Int) {
  case from > to {
    True -> []
    False -> [from, ..list_range(from + 1, to)]
  }
}
