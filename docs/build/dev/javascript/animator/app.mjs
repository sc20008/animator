//# sourceMappingURL=app.mjs.map
import * as $int from "../gleam_stdlib/gleam/int.mjs";
import * as $list from "../gleam_stdlib/gleam/list.mjs";
import * as $option from "../gleam_stdlib/gleam/option.mjs";
import { Some, Option$None$const } from "../gleam_stdlib/gleam/option.mjs";
import * as $result from "../gleam_stdlib/gleam/result.mjs";
import * as $lustre from "../lustre/lustre.mjs";
import * as $attr from "../lustre/lustre/attribute.mjs";
import * as $effect from "../lustre/lustre/effect.mjs";
import * as $element from "../lustre/lustre/element.mjs";
import { none } from "../lustre/lustre/element.mjs";
import * as $html from "../lustre/lustre/element/html.mjs";
import * as $event from "../lustre/lustre/event.mjs";
import * as $builtins from "./builtins.mjs";
import * as $data from "./data.mjs";
import { Drawing } from "./data.mjs";
import * as $drawing from "./drawing.mjs";
import * as $editor from "./editor.mjs";
import * as $errors from "./errors.mjs";
import * as $examples from "./examples.mjs";
import {
  Ok,
  Empty as $Empty,
  List$Empty$const as $List$Empty$const,
  prepend as listPrepend,
  CustomType as $CustomType,
  makeError,
} from "./gleam.mjs";
import * as $parser from "./parser.mjs";
import * as $render from "./render.mjs";
import * as $shape from "./shape.mjs";

const FILEPATH = "src/app.gleam";

export class Model extends $CustomType {
  constructor(source, code_open, output, has_error, shape_slider, speed, drawings, selected_drawing, folds, glow, loop) {
    super();
    this.source = source;
    this.code_open = code_open;
    this.output = output;
    this.has_error = has_error;
    this.shape_slider = shape_slider;
    this.speed = speed;
    this.drawings = drawings;
    this.selected_drawing = selected_drawing;
    this.folds = folds;
    this.glow = glow;
    this.loop = loop;
  }
}
export const Model$Model = (source, code_open, output, has_error, shape_slider, speed, drawings, selected_drawing, folds, glow, loop) =>
  new Model(source,
  code_open,
  output,
  has_error,
  shape_slider,
  speed,
  drawings,
  selected_drawing,
  folds,
  glow,
  loop);
export const Model$isModel = (value) => value instanceof Model;
export const Model$Model$source = (value) => value.source;
export const Model$Model$0 = (value) => value.source;
export const Model$Model$code_open = (value) => value.code_open;
export const Model$Model$1 = (value) => value.code_open;
export const Model$Model$output = (value) => value.output;
export const Model$Model$2 = (value) => value.output;
export const Model$Model$has_error = (value) => value.has_error;
export const Model$Model$3 = (value) => value.has_error;
export const Model$Model$shape_slider = (value) => value.shape_slider;
export const Model$Model$4 = (value) => value.shape_slider;
export const Model$Model$speed = (value) => value.speed;
export const Model$Model$5 = (value) => value.speed;
export const Model$Model$drawings = (value) => value.drawings;
export const Model$Model$6 = (value) => value.drawings;
export const Model$Model$selected_drawing = (value) => value.selected_drawing;
export const Model$Model$7 = (value) => value.selected_drawing;
export const Model$Model$folds = (value) => value.folds;
export const Model$Model$8 = (value) => value.folds;
export const Model$Model$glow = (value) => value.glow;
export const Model$Model$9 = (value) => value.glow;
export const Model$Model$loop = (value) => value.loop;
export const Model$Model$10 = (value) => value.loop;

export class SetCode extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetCode = ($0) => new SetCode($0);
export const Msg$isSetCode = (value) => value instanceof SetCode;
export const Msg$SetCode$0 = (value) => value[0];

export class SetShapeSlider extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetShapeSlider = ($0) => new SetShapeSlider($0);
export const Msg$isSetShapeSlider = (value) => value instanceof SetShapeSlider;
export const Msg$SetShapeSlider$0 = (value) => value[0];

export class SetSpeed extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetSpeed = ($0) => new SetSpeed($0);
export const Msg$isSetSpeed = (value) => value instanceof SetSpeed;
export const Msg$SetSpeed$0 = (value) => value[0];

export class SelectDrawing extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SelectDrawing = ($0) => new SelectDrawing($0);
export const Msg$isSelectDrawing = (value) => value instanceof SelectDrawing;
export const Msg$SelectDrawing$0 = (value) => value[0];

export class CreateDrawing extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$CreateDrawing = ($0) => new CreateDrawing($0);
export const Msg$isCreateDrawing = (value) => value instanceof CreateDrawing;
export const Msg$CreateDrawing$0 = (value) => value[0];

export class ToggleCode extends $CustomType {}
export const Msg$ToggleCode$const = new ToggleCode();
export const Msg$ToggleCode = () => Msg$ToggleCode$const;
export const Msg$isToggleCode = (value) => value instanceof ToggleCode;

export class SetFolds extends $CustomType {
  constructor($0) {
    super();
    this[0] = $0;
  }
}
export const Msg$SetFolds = ($0) => new SetFolds($0);
export const Msg$isSetFolds = (value) => value instanceof SetFolds;
export const Msg$SetFolds$0 = (value) => value[0];

export class ToggleGlow extends $CustomType {}
export const Msg$ToggleGlow$const = new ToggleGlow();
export const Msg$ToggleGlow = () => Msg$ToggleGlow$const;
export const Msg$isToggleGlow = (value) => value instanceof ToggleGlow;

export class ToggleLoop extends $CustomType {}
export const Msg$ToggleLoop$const = new ToggleLoop();
export const Msg$ToggleLoop = () => Msg$ToggleLoop$const;
export const Msg$isToggleLoop = (value) => value instanceof ToggleLoop;

export class RestartAnimation extends $CustomType {}
export const Msg$RestartAnimation$const = new RestartAnimation();
export const Msg$RestartAnimation = () => Msg$RestartAnimation$const;
export const Msg$isRestartAnimation = (value) =>
  value instanceof RestartAnimation;

const default_code = "fn draw(shape_slider: Int) -> List(Path) {\n  [Path(Line(Point(0, 0), Point(100, 100)), 0, 10, 2)]\n}\n";

const default_ink = "#89ddff";

const new_drawing_value = "__create_new_drawing__";

/**
 * Your app's public address, once you've deployed it in Problem 13, such as
 * "https://your-username.github.io/animator/".
 */
export const public_url = "https://sc20008.github.io/animator/";

/**
 * Set to True if you would like your app's URL included in the course gallery.
 */
export const include_app_in_gallery = true;

/**
 * A link to your video from Problem 14, which anyone with the link can watch.
 */
export const video_url = "";

/**
 * Set to True if you would like your video included in the course gallery.
 */
export const include_video_in_gallery = false;

function find_drawing(loop$drawings, loop$name) {
  while (true) {
    let drawings = loop$drawings;
    let name = loop$name;
    if (drawings instanceof $Empty) {
      return Option$None$const;
    } else {
      let drawing = drawings.head;
      let rest = drawings.tail;
      let $ = drawing.name === name;
      if ($) {
        return new Some(drawing);
      } else {
        loop$drawings = rest;
        loop$name = name;
      }
    }
  }
}

export function init(_) {
  let _block;
  let $ = $data.load_drawings($examples.all);
  if ($ instanceof $Empty) {
    _block = listPrepend(
      new Drawing("Untitled", default_code),
      $List$Empty$const,
    );
  } else {
    _block = $;
  }
  let drawings = _block;
  let _block$1;
  if (drawings instanceof $Empty) {
    _block$1 = new Drawing("Untitled", default_code);
  } else {
    let first = drawings.head;
    _block$1 = first;
  }
  let fallback_drawing = _block$1;
  let _block$2;
  let $1 = find_drawing(
    drawings,
    $data.load_selected_drawing(fallback_drawing.name),
  );
  if ($1 instanceof Some) {
    let drawing = $1[0];
    _block$2 = drawing;
  } else {
    _block$2 = fallback_drawing;
  }
  let initial_drawing = _block$2;
  return [
    new Model(
      initial_drawing.source,
      true,
      "",
      false,
      50,
      1,
      drawings,
      initial_drawing.name,
      1,
      false,
      false,
    ),
    $effect.batch(
      listPrepend(
        $editor.mount(
          initial_drawing.source,
          (var0) => { return new SetCode(var0); },
        ),
        listPrepend(
          $effect.from(
            (dispatch) => {
              return dispatch(new SetCode(initial_drawing.source));
            },
          ),
          listPrepend(
            $effect.from(
              (_) => {
                $render.set_speed(1.0);
                return $render.set_studio(1, false, false);
              },
            ),
            $List$Empty$const,
          ),
        ),
      ),
    ),
  ];
}

function run_source(shape_slider, source) {
  let $ = $parser.parse_program(source, $builtins.global_frame());
  if ($ instanceof Ok) {
    let program = $[0];
    let _pipe = $drawing.try_draw(shape_slider, program);
    return $result.map_error(_pipe, $errors.error_message);
  } else {
    return $;
  }
}

function studio_effect(model) {
  return $effect.from(
    (_) => { return $render.set_studio(model.folds, model.glow, model.loop); },
  );
}

function save_library(drawings, selected_drawing) {
  return $effect.from(
    (_) => {
      $data.save_drawings(drawings);
      return $data.save_selected_drawing(selected_drawing);
    },
  );
}

function animate(paths) {
  return $effect.from(
    (_) => {
      let render_paths = $list.flat_map(
        paths,
        (path) => { return $render.expand_path(path, default_ink); },
      );
      $render.set_drawing(render_paths);
      return $render.reset_clock();
    },
  );
}

function update_source(model, source) {
  let drawings = $list.map(
    model.drawings,
    (drawing) => {
      let $ = drawing.name === model.selected_drawing;
      if ($) {
        return new Drawing(drawing.name, source);
      } else {
        return drawing;
      }
    },
  );
  let $ = run_source(model.shape_slider, source);
  if ($ instanceof Ok) {
    let paths = $[0];
    return [
      new Model(
        source,
        model.code_open,
        "Drawing ready",
        false,
        model.shape_slider,
        model.speed,
        drawings,
        model.selected_drawing,
        model.folds,
        model.glow,
        model.loop,
      ),
      $effect.batch(
        listPrepend(
          animate(paths),
          listPrepend(
            save_library(drawings, model.selected_drawing),
            $List$Empty$const,
          ),
        ),
      ),
    ];
  } else {
    let message = $[0];
    return [
      new Model(
        source,
        model.code_open,
        message,
        true,
        model.shape_slider,
        model.speed,
        drawings,
        model.selected_drawing,
        model.folds,
        model.glow,
        model.loop,
      ),
      $effect.batch(
        listPrepend(
          animate($List$Empty$const),
          listPrepend(
            save_library(drawings, model.selected_drawing),
            $List$Empty$const,
          ),
        ),
      ),
    ];
  }
}

function drawing_exists(drawings, name) {
  let $ = find_drawing(drawings, name);
  if ($ instanceof Some) {
    return true;
  } else {
    return false;
  }
}

function update_shape_slider(model, shape_slider) {
  let $ = run_source(shape_slider, model.source);
  if ($ instanceof Ok) {
    let paths = $[0];
    return [
      new Model(
        model.source,
        model.code_open,
        "Drawing ready",
        false,
        shape_slider,
        model.speed,
        model.drawings,
        model.selected_drawing,
        model.folds,
        model.glow,
        model.loop,
      ),
      animate(paths),
    ];
  } else {
    let message = $[0];
    return [
      new Model(
        model.source,
        model.code_open,
        message,
        true,
        shape_slider,
        model.speed,
        model.drawings,
        model.selected_drawing,
        model.folds,
        model.glow,
        model.loop,
      ),
      animate($List$Empty$const),
    ];
  }
}

export function update(model, msg) {
  if (msg instanceof SetCode) {
    let source = msg[0];
    return update_source(model, source);
  } else if (msg instanceof SetShapeSlider) {
    let value = msg[0];
    let $ = $int.parse(value);
    if ($ instanceof Ok) {
      let shape_slider = $[0];
      return update_shape_slider(model, shape_slider);
    } else {
      return [model, $effect.none()];
    }
  } else if (msg instanceof SetSpeed) {
    let value = msg[0];
    let $ = $int.parse(value);
    if ($ instanceof Ok) {
      let speed = $[0];
      return [
        new Model(
          model.source,
          model.code_open,
          model.output,
          model.has_error,
          model.shape_slider,
          speed,
          model.drawings,
          model.selected_drawing,
          model.folds,
          model.glow,
          model.loop,
        ),
        $effect.from((_) => { return $render.set_speed($int.to_float(speed)); }),
      ];
    } else {
      return [model, $effect.none()];
    }
  } else if (msg instanceof SelectDrawing) {
    let name = msg[0];
    let $ = name === new_drawing_value;
    if ($) {
      return [
        model,
        $effect.from(
          (dispatch) => {
            return dispatch(new CreateDrawing($data.prompt_drawing_name()));
          },
        ),
      ];
    } else {
      let $1 = find_drawing(model.drawings, name);
      if ($1 instanceof Some) {
        let selected = $1[0];
        let selected_model = new Model(
          model.source,
          model.code_open,
          model.output,
          model.has_error,
          model.shape_slider,
          model.speed,
          model.drawings,
          selected.name,
          model.folds,
          model.glow,
          model.loop,
        );
        let $2 = update_source(selected_model, selected.source);
        let updated = $2[0];
        let draw_effect = $2[1];
        return [
          updated,
          $effect.batch(
            listPrepend(
              $editor.mount(
                selected.source,
                (var0) => { return new SetCode(var0); },
              ),
              listPrepend(draw_effect, $List$Empty$const),
            ),
          ),
        ];
      } else {
        return [model, $effect.none()];
      }
    }
  } else if (msg instanceof CreateDrawing) {
    let name = msg[0];
    let $ = name === "";
    if ($) {
      return [model, $effect.none()];
    } else {
      let $1 = (name === new_drawing_value) || drawing_exists(
        model.drawings,
        name,
      );
      if ($1) {
        return [
          new Model(
            model.source,
            model.code_open,
            "Choose a different name; that drawing already exists.",
            true,
            model.shape_slider,
            model.speed,
            model.drawings,
            model.selected_drawing,
            model.folds,
            model.glow,
            model.loop,
          ),
          $effect.none(),
        ];
      } else {
        let created = new Drawing(name, default_code);
        let next_model = new Model(
          model.source,
          model.code_open,
          model.output,
          model.has_error,
          model.shape_slider,
          model.speed,
          $list.append(model.drawings, listPrepend(created, $List$Empty$const)),
          name,
          model.folds,
          model.glow,
          model.loop,
        );
        let $2 = update_source(next_model, default_code);
        let updated = $2[0];
        let draw_effect = $2[1];
        return [
          updated,
          $effect.batch(
            listPrepend(
              $editor.mount(
                default_code,
                (var0) => { return new SetCode(var0); },
              ),
              listPrepend(draw_effect, $List$Empty$const),
            ),
          ),
        ];
      }
    }
  } else if (msg instanceof ToggleCode) {
    return [
      new Model(
        model.source,
        !model.code_open,
        model.output,
        model.has_error,
        model.shape_slider,
        model.speed,
        model.drawings,
        model.selected_drawing,
        model.folds,
        model.glow,
        model.loop,
      ),
      $effect.none(),
    ];
  } else if (msg instanceof SetFolds) {
    let value = msg[0];
    let $ = $int.parse(value);
    if ($ instanceof Ok) {
      let folds = $[0];
      let next = new Model(
        model.source,
        model.code_open,
        model.output,
        model.has_error,
        model.shape_slider,
        model.speed,
        model.drawings,
        model.selected_drawing,
        folds,
        model.glow,
        model.loop,
      );
      return [next, studio_effect(next)];
    } else {
      return [model, $effect.none()];
    }
  } else if (msg instanceof ToggleGlow) {
    let next = new Model(
      model.source,
      model.code_open,
      model.output,
      model.has_error,
      model.shape_slider,
      model.speed,
      model.drawings,
      model.selected_drawing,
      model.folds,
      !model.glow,
      model.loop,
    );
    return [next, studio_effect(next)];
  } else if (msg instanceof ToggleLoop) {
    let next = new Model(
      model.source,
      model.code_open,
      model.output,
      model.has_error,
      model.shape_slider,
      model.speed,
      model.drawings,
      model.selected_drawing,
      model.folds,
      model.glow,
      !model.loop,
    );
    return [next, studio_effect(next)];
  } else {
    return [model, $effect.from((_) => { return $render.reset_clock(); })];
  }
}

function view_studio_rack(model) {
  return $html.div(
    listPrepend(
      $attr.class$("studio-rack"),
      listPrepend(
        $attr.attribute("data-test-id", "studio-rack"),
        $List$Empty$const,
      ),
    ),
    listPrepend(
      $html.label(
        listPrepend($attr.class$("drawing-control"), $List$Empty$const),
        listPrepend(
          $html.span(
            listPrepend($attr.class$("control-heading"), $List$Empty$const),
            listPrepend($html.text("Folds"), $List$Empty$const),
          ),
          listPrepend(
            $html.select(
              listPrepend(
                $attr.value($int.to_string(model.folds)),
                listPrepend(
                  $attr.attribute("data-test-id", "folds-select"),
                  listPrepend(
                    $event.on_change((var0) => { return new SetFolds(var0); }),
                    $List$Empty$const,
                  ),
                ),
              ),
              $list.map(
                listPrepend(
                  1,
                  listPrepend(
                    2,
                    listPrepend(
                      4,
                      listPrepend(6, listPrepend(8, $List$Empty$const)),
                    ),
                  ),
                ),
                (n) => {
                  return $html.option(
                    listPrepend(
                      $attr.value($int.to_string(n)),
                      listPrepend(
                        $attr.selected(n === model.folds),
                        $List$Empty$const,
                      ),
                    ),
                    $int.to_string(n) + "× kaleidoscope",
                  );
                },
              ),
            ),
            $List$Empty$const,
          ),
        ),
      ),
      listPrepend(
        $html.button(
          listPrepend(
            $attr.class$(
              (() => {
                let $ = model.glow;
                if ($) {
                  return "icon-btn studio-toggle on";
                } else {
                  return "icon-btn studio-toggle";
                }
              })(),
            ),
            listPrepend(
              $attr.attribute("data-test-id", "glow-toggle"),
              listPrepend(
                $attr.attribute("title", "Neon glow"),
                listPrepend(
                  $event.on_click(Msg$ToggleGlow$const),
                  $List$Empty$const,
                ),
              ),
            ),
          ),
          listPrepend(
            $html.text(
              (() => {
                let $ = model.glow;
                if ($) {
                  return "Glow on";
                } else {
                  return "Glow";
                }
              })(),
            ),
            $List$Empty$const,
          ),
        ),
        listPrepend(
          $html.button(
            listPrepend(
              $attr.class$(
                (() => {
                  let $ = model.loop;
                  if ($) {
                    return "icon-btn studio-toggle on";
                  } else {
                    return "icon-btn studio-toggle";
                  }
                })(),
              ),
              listPrepend(
                $attr.attribute("data-test-id", "loop-toggle"),
                listPrepend(
                  $attr.attribute("title", "Loop animation"),
                  listPrepend(
                    $event.on_click(Msg$ToggleLoop$const),
                    $List$Empty$const,
                  ),
                ),
              ),
            ),
            listPrepend(
              $html.text(
                (() => {
                  let $ = model.loop;
                  if ($) {
                    return "Loop on";
                  } else {
                    return "Loop";
                  }
                })(),
              ),
              $List$Empty$const,
            ),
          ),
          listPrepend(
            $html.button(
              listPrepend(
                $attr.class$("icon-btn"),
                listPrepend(
                  $attr.attribute("data-test-id", "restart-button"),
                  listPrepend(
                    $attr.attribute("title", "Restart animation"),
                    listPrepend(
                      $event.on_click(Msg$RestartAnimation$const),
                      $List$Empty$const,
                    ),
                  ),
                ),
              ),
              listPrepend($html.text("Restart"), $List$Empty$const),
            ),
            $List$Empty$const,
          ),
        ),
      ),
    ),
  );
}

function view_speed_slider(model) {
  return $html.label(
    listPrepend($attr.class$("slider-control"), $List$Empty$const),
    listPrepend(
      $html.div(
        listPrepend($attr.class$("control-heading"), $List$Empty$const),
        listPrepend(
          $html.span(
            $List$Empty$const,
            listPrepend($html.text("Speed"), $List$Empty$const),
          ),
          listPrepend(
            $html.span(
              listPrepend($attr.class$("slider-value"), $List$Empty$const),
              listPrepend(
                $html.text($int.to_string(model.speed)),
                $List$Empty$const,
              ),
            ),
            $List$Empty$const,
          ),
        ),
      ),
      listPrepend(
        $html.input(
          listPrepend(
            $attr.type_("range"),
            listPrepend(
              $attr.min("-3"),
              listPrepend(
                $attr.max("3"),
                listPrepend(
                  $attr.step("1"),
                  listPrepend(
                    $attr.value($int.to_string(model.speed)),
                    listPrepend(
                      $attr.attribute("data-test-id", "speed-slider"),
                      listPrepend(
                        $event.on_input(
                          (var0) => { return new SetSpeed(var0); },
                        ),
                        $List$Empty$const,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        $List$Empty$const,
      ),
    ),
  );
}

function view_shape_slider(model) {
  return $html.label(
    listPrepend($attr.class$("slider-control"), $List$Empty$const),
    listPrepend(
      $html.div(
        listPrepend($attr.class$("control-heading"), $List$Empty$const),
        listPrepend(
          $html.span(
            $List$Empty$const,
            listPrepend($html.text("Shape"), $List$Empty$const),
          ),
          listPrepend(
            $html.span(
              listPrepend($attr.class$("slider-value"), $List$Empty$const),
              listPrepend(
                $html.text($int.to_string(model.shape_slider)),
                $List$Empty$const,
              ),
            ),
            $List$Empty$const,
          ),
        ),
      ),
      listPrepend(
        $html.input(
          listPrepend(
            $attr.type_("range"),
            listPrepend(
              $attr.min("0"),
              listPrepend(
                $attr.max("100"),
                listPrepend(
                  $attr.step("1"),
                  listPrepend(
                    $attr.value($int.to_string(model.shape_slider)),
                    listPrepend(
                      $attr.attribute("data-test-id", "shape-slider"),
                      listPrepend(
                        $event.on_input(
                          (var0) => { return new SetShapeSlider(var0); },
                        ),
                        $List$Empty$const,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        $List$Empty$const,
      ),
    ),
  );
}

function view_drawing_select(model) {
  return $html.label(
    listPrepend($attr.class$("drawing-control"), $List$Empty$const),
    listPrepend(
      $html.span(
        listPrepend($attr.class$("control-heading"), $List$Empty$const),
        listPrepend($html.text("Drawing"), $List$Empty$const),
      ),
      listPrepend(
        $html.select(
          listPrepend(
            $attr.value(model.selected_drawing),
            listPrepend(
              $attr.attribute("data-test-id", "drawing-select"),
              listPrepend(
                $event.on_change((var0) => { return new SelectDrawing(var0); }),
                $List$Empty$const,
              ),
            ),
          ),
          $list.append(
            $list.map(
              model.drawings,
              (drawing) => {
                return $html.option(
                  listPrepend(
                    $attr.value(drawing.name),
                    listPrepend(
                      $attr.selected(drawing.name === model.selected_drawing),
                      $List$Empty$const,
                    ),
                  ),
                  drawing.name,
                );
              },
            ),
            listPrepend(
              $html.option(
                listPrepend($attr.value(new_drawing_value), $List$Empty$const),
                "+ New drawing…",
              ),
              $List$Empty$const,
            ),
          ),
        ),
        $List$Empty$const,
      ),
    ),
  );
}

function view_reveal_code(model) {
  let $ = model.code_open;
  if ($) {
    return none();
  } else {
    return $html.button(
      listPrepend(
        $attr.class$("icon-btn reveal-code"),
        listPrepend(
          $attr.attribute("title", "Show code"),
          listPrepend($event.on_click(Msg$ToggleCode$const), $List$Empty$const),
        ),
      ),
      listPrepend($html.text("Code"), $List$Empty$const),
    );
  }
}

function view_anim(model) {
  let _block;
  let $ = model.has_error;
  if ($) {
    _block = "animation-status has-error";
  } else {
    _block = "animation-status";
  }
  let status_class = _block;
  return $html.div(
    listPrepend($attr.class$("canvas-area"), $List$Empty$const),
    listPrepend(
      $html.div(
        listPrepend($attr.class$("animation-toolbar"), $List$Empty$const),
        listPrepend(
          view_reveal_code(model),
          listPrepend(
            view_drawing_select(model),
            listPrepend(
              view_shape_slider(model),
              listPrepend(view_speed_slider(model), $List$Empty$const),
            ),
          ),
        ),
      ),
      listPrepend(
        view_studio_rack(model),
        listPrepend(
          $html.div(
            listPrepend($attr.class$("animation-stage"), $List$Empty$const),
            listPrepend(
              $html.canvas(
                listPrepend(
                  $attr.id("animation-canvas"),
                  listPrepend($attr.class$("canvas"), $List$Empty$const),
                ),
              ),
              $List$Empty$const,
            ),
          ),
          listPrepend(
            $html.div(
              listPrepend($attr.class$(status_class), $List$Empty$const),
              listPrepend($html.text(model.output), $List$Empty$const),
            ),
            $List$Empty$const,
          ),
        ),
      ),
    ),
  );
}

export function view(model) {
  let _block;
  let $ = model.code_open;
  if ($) {
    _block = "app";
  } else {
    _block = "app code-hidden";
  }
  let app_class = _block;
  return $html.div(
    listPrepend($attr.class$(app_class), $List$Empty$const),
    listPrepend(
      $html.div(
        listPrepend($attr.class$("code-col"), $List$Empty$const),
        listPrepend($editor.view_panel(Msg$ToggleCode$const), $List$Empty$const),
      ),
      listPrepend(view_anim(model), $List$Empty$const),
    ),
  );
}

export function main() {
  let app = $lustre.application(init, update, view);
  let $ = $lustre.start(app, "#app", undefined);
  if (!($ instanceof Ok)) {
    throw makeError(
      "let_assert",
      FILEPATH,
      "app",
      544,
      "main",
      "Pattern match failed, no pattern matched the value.",
      {
        value: $,
        start: 15868,
        end: 15917,
        pattern_start: 15879,
        pattern_end: 15884
      }
    )
  }
  return undefined;
}
