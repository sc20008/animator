//# sourceMappingURL=shape.mjs.map
import { CustomType as $CustomType } from "./gleam.mjs";

export class Point extends $CustomType {
  constructor(x, y) {
    super();
    this.x = x;
    this.y = y;
  }
}
export const Point$Point = (x, y) => new Point(x, y);
export const Point$isPoint = (value) => value instanceof Point;
export const Point$Point$x = (value) => value.x;
export const Point$Point$0 = (value) => value.x;
export const Point$Point$y = (value) => value.y;
export const Point$Point$1 = (value) => value.y;

export class Line extends $CustomType {
  constructor(start, end) {
    super();
    this.start = start;
    this.end = end;
  }
}
export const Shape$Line = (start, end) => new Line(start, end);
export const Shape$isLine = (value) => value instanceof Line;
export const Shape$Line$start = (value) => value.start;
export const Shape$Line$0 = (value) => value.start;
export const Shape$Line$end = (value) => value.end;
export const Shape$Line$1 = (value) => value.end;

/**
 * A limb segment: rendered as a shaft plus joint discs at both ends.
 */
export class Bone extends $CustomType {
  constructor(start, end) {
    super();
    this.start = start;
    this.end = end;
  }
}
export const Shape$Bone = (start, end) => new Bone(start, end);
export const Shape$isBone = (value) => value instanceof Bone;
export const Shape$Bone$start = (value) => value.start;
export const Shape$Bone$0 = (value) => value.start;
export const Shape$Bone$end = (value) => value.end;
export const Shape$Bone$1 = (value) => value.end;

/**
 * A straight stroke with an explicit hue in [0, 359].
 */
export class ColorLine extends $CustomType {
  constructor(start, end, hue) {
    super();
    this.start = start;
    this.end = end;
    this.hue = hue;
  }
}
export const Shape$ColorLine = (start, end, hue) =>
  new ColorLine(start, end, hue);
export const Shape$isColorLine = (value) => value instanceof ColorLine;
export const Shape$ColorLine$start = (value) => value.start;
export const Shape$ColorLine$0 = (value) => value.start;
export const Shape$ColorLine$end = (value) => value.end;
export const Shape$ColorLine$1 = (value) => value.end;
export const Shape$ColorLine$hue = (value) => value.hue;
export const Shape$ColorLine$2 = (value) => value.hue;

/**
 * A circular arc. Angles are degrees; 0° points right and angles grow clockwise
 * to match the canvas's downward-positive y axis.
 */
export class Arc extends $CustomType {
  constructor(center, radius, start_angle, end_angle) {
    super();
    this.center = center;
    this.radius = radius;
    this.start_angle = start_angle;
    this.end_angle = end_angle;
  }
}
export const Shape$Arc = (center, radius, start_angle, end_angle) =>
  new Arc(center, radius, start_angle, end_angle);
export const Shape$isArc = (value) => value instanceof Arc;
export const Shape$Arc$center = (value) => value.center;
export const Shape$Arc$0 = (value) => value.center;
export const Shape$Arc$radius = (value) => value.radius;
export const Shape$Arc$1 = (value) => value.radius;
export const Shape$Arc$start_angle = (value) => value.start_angle;
export const Shape$Arc$2 = (value) => value.start_angle;
export const Shape$Arc$end_angle = (value) => value.end_angle;
export const Shape$Arc$3 = (value) => value.end_angle;

/**
 * A filled heart centred on `center`. `size` is roughly half-width.
 */
export class Heart extends $CustomType {
  constructor(center, size) {
    super();
    this.center = center;
    this.size = size;
  }
}
export const Shape$Heart = (center, size) => new Heart(center, size);
export const Shape$isHeart = (value) => value instanceof Heart;
export const Shape$Heart$center = (value) => value.center;
export const Shape$Heart$0 = (value) => value.center;
export const Shape$Heart$size = (value) => value.size;
export const Shape$Heart$1 = (value) => value.size;

export class Path extends $CustomType {
  constructor(shape, start, end, thickness) {
    super();
    this.shape = shape;
    this.start = start;
    this.end = end;
    this.thickness = thickness;
  }
}
export const Path$Path = (shape, start, end, thickness) =>
  new Path(shape, start, end, thickness);
export const Path$isPath = (value) => value instanceof Path;
export const Path$Path$shape = (value) => value.shape;
export const Path$Path$0 = (value) => value.shape;
export const Path$Path$start = (value) => value.start;
export const Path$Path$1 = (value) => value.start;
export const Path$Path$end = (value) => value.end;
export const Path$Path$2 = (value) => value.end;
export const Path$Path$thickness = (value) => value.thickness;
export const Path$Path$3 = (value) => value.thickness;
