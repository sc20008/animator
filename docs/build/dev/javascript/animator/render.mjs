//# sourceMappingURL=render.mjs.map
import * as $float from "../gleam_stdlib/gleam/float.mjs";
import * as $int from "../gleam_stdlib/gleam/int.mjs";
import * as $list from "../gleam_stdlib/gleam/list.mjs";
import {
  setDrawing as set_drawing,
  setSpeed as set_speed,
  resetClock as reset_clock,
  setStudio as set_studio,
} from "./canvas.mjs";
import {
  Empty as $Empty,
  List$Empty$const as $List$Empty$const,
  prepend as listPrepend,
  CustomType as $CustomType,
  divideFloat,
} from "./gleam.mjs";
import { sin_deg, cos_deg } from "./math_ffi.mjs";
import * as $shape from "./shape.mjs";
import { Arc, Bone, ColorLine, Heart, Line, Point } from "./shape.mjs";

export { reset_clock, set_drawing, set_speed, set_studio };

export class RenderPath extends $CustomType {
  constructor(points, thickness, color, start, end, joints, filled) {
    super();
    this.points = points;
    this.thickness = thickness;
    this.color = color;
    this.start = start;
    this.end = end;
    this.joints = joints;
    this.filled = filled;
  }
}
export const RenderPath$RenderPath = (points, thickness, color, start, end, joints, filled) =>
  new RenderPath(points, thickness, color, start, end, joints, filled);
export const RenderPath$isRenderPath = (value) => value instanceof RenderPath;
export const RenderPath$RenderPath$points = (value) => value.points;
export const RenderPath$RenderPath$0 = (value) => value.points;
export const RenderPath$RenderPath$thickness = (value) => value.thickness;
export const RenderPath$RenderPath$1 = (value) => value.thickness;
export const RenderPath$RenderPath$color = (value) => value.color;
export const RenderPath$RenderPath$2 = (value) => value.color;
export const RenderPath$RenderPath$start = (value) => value.start;
export const RenderPath$RenderPath$3 = (value) => value.start;
export const RenderPath$RenderPath$end = (value) => value.end;
export const RenderPath$RenderPath$4 = (value) => value.end;
export const RenderPath$RenderPath$joints = (value) => value.joints;
export const RenderPath$RenderPath$5 = (value) => value.joints;
export const RenderPath$RenderPath$filled = (value) => value.filled;
export const RenderPath$RenderPath$6 = (value) => value.filled;

function list_range(from, to) {
  let $ = from > to;
  if ($) {
    return $List$Empty$const;
  } else {
    return listPrepend(from, list_range(from + 1, to));
  }
}

/**
 * Classic parametric heart, scaled so `size` is about half-width, y+ downward.
 * 
 * @ignore
 */
function heart_points(center, size) {
  let scale = size / 16.0;
  return $list.map(
    list_range(0, 72),
    (i) => {
      let t = $int.to_float(i) * 5.0;
      let s = sin_deg(t);
      let c1 = cos_deg(t);
      let c2 = cos_deg(t * 2.0);
      let c3 = cos_deg(t * 3.0);
      let c4 = cos_deg(t * 4.0);
      let x = ((16.0 * s) * s) * s;
      let y = 0.0 - ((((13.0 * c1) - (5.0 * c2)) - (2.0 * c3)) - c4);
      return new Point(center.x + (x * scale), center.y + (y * scale));
    },
  );
}

function arc_points(center, radius, start_angle, end_angle) {
  let span = end_angle - start_angle;
  let _block;
  let $ = $float.absolute_value(span);
  {
    let s = $;
    if (s < 1.0) {
      _block = 1;
    } else {
      let s$1 = $;
      let n = $float.round(s$1 / 6.0);
      let $1 = n < 8;
      if ($1) {
        _block = 8;
      } else {
        let $2 = n > 72;
        if ($2) {
          _block = 72;
        } else {
          _block = n;
        }
      }
    }
  }
  let steps = _block;
  let step = divideFloat(span, $int.to_float(steps));
  return $list.map(
    list_range(0, steps),
    (i) => {
      let angle = start_angle + (step * $int.to_float(i));
      return new Point(
        center.x + (radius * cos_deg(angle)),
        center.y + (radius * sin_deg(angle)),
      );
    },
  );
}

function stroke(points, thickness, color, start, end, joints) {
  return new RenderPath(points, thickness, color, start, end, joints, false);
}

function hue_color(hue) {
  let wrapped = $int.absolute_value(hue % 360);
  return ("hsl(" + $int.to_string(wrapped)) + " 85% 68%)";
}

/**
 * Expand one interpreter Path into one or more canvas strokes (Bones become a
 * shaft plus joint metadata; Arcs become polylines).
 */
export function expand_path(path, default_color) {
  let $ = path.shape;
  if ($ instanceof Line) {
    let a = $.start;
    let b = $.end;
    return listPrepend(
      stroke(
        listPrepend(a, listPrepend(b, $List$Empty$const)),
        path.thickness,
        default_color,
        path.start,
        path.end,
        false,
      ),
      $List$Empty$const,
    );
  } else if ($ instanceof Bone) {
    let a = $.start;
    let b = $.end;
    return listPrepend(
      stroke(
        listPrepend(a, listPrepend(b, $List$Empty$const)),
        path.thickness,
        default_color,
        path.start,
        path.end,
        true,
      ),
      $List$Empty$const,
    );
  } else if ($ instanceof ColorLine) {
    let a = $.start;
    let b = $.end;
    let hue = $.hue;
    return listPrepend(
      stroke(
        listPrepend(a, listPrepend(b, $List$Empty$const)),
        path.thickness,
        hue_color(hue),
        path.start,
        path.end,
        false,
      ),
      $List$Empty$const,
    );
  } else if ($ instanceof Arc) {
    let center = $.center;
    let radius = $.radius;
    let start_angle = $.start_angle;
    let end_angle = $.end_angle;
    return listPrepend(
      stroke(
        arc_points(center, radius, start_angle, end_angle),
        path.thickness,
        default_color,
        path.start,
        path.end,
        false,
      ),
      $List$Empty$const,
    );
  } else {
    let center = $.center;
    let size = $.size;
    return listPrepend(
      new RenderPath(
        heart_points(center, size),
        path.thickness,
        "#e63946",
        path.start,
        path.end,
        false,
        true,
      ),
      $List$Empty$const,
    );
  }
}

export function render_path(path, color) {
  let $ = expand_path(path, color);
  if ($ instanceof $Empty) {
    return new RenderPath(
      $List$Empty$const,
      path.thickness,
      color,
      path.start,
      path.end,
      false,
      false,
    );
  } else {
    let first = $.head;
    return first;
  }
}
