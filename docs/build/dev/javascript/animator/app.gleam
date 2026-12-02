//// Animator -- an application for program-generated drawings.

import builtins
import data.{type Drawing, Drawing}
import drawing
import editor
import errors
import examples
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/result
import lustre
import lustre/attribute as attr
import lustre/effect.{type Effect}
import lustre/element.{type Element, none}
import lustre/element/html
import lustre/event
import parser
import render
import shape.{type Path}

/// Your app's public address, once you've deployed it in Problem 13, such as
/// "https://your-username.github.io/animator/".
pub const public_url = "https://sc20008.github.io/animator/"

/// Set to True if you would like your app's URL included in the course gallery.
pub const include_app_in_gallery = True

/// A link to your video from Problem 14, which anyone with the link can watch.
pub const video_url = ""

/// Set to True if you would like your video included in the course gallery.
pub const include_video_in_gallery = False

const default_code =
  "fn draw(shape_slider: Int) -> List(Path) {\n  [Path(Line(Point(0, 0), Point(100, 100)), 0, 10, 2)]\n}\n"

const new_drawing_value = "__create_new_drawing__"

const default_ink = "#89ddff"

// ── Model ──────────────────────────────────────────────────────────────────────

pub type Model {
  Model(
    // The code in the editor.
    source: String,
    // Whether the code editor is shown.
    code_open: Bool,
    // The latest drawing status or interpreter error.
    output: String,
    // Whether output contains an error.
    has_error: Bool,
    // Current shape and animation speed controls.
    shape_slider: Int,
    speed: Int,
    // Persistent drawing library and the selected entry.
    drawings: List(Drawing),
    selected_drawing: String,
    // Problem 12: Aurora Marionette Studio rack.
    folds: Int,
    glow: Bool,
    loop: Bool,
  )
}

pub type Msg {
  SetCode(String)
  SetShapeSlider(String)
  SetSpeed(String)
  SelectDrawing(String)
  CreateDrawing(String)

  // Layout controls
  ToggleCode

  // Problem 12 studio rack
  SetFolds(String)
  ToggleGlow
  ToggleLoop
  RestartAnimation
}

// ── Init ───────────────────────────────────────────────────────────────────────

pub fn init(_flags: Nil) -> #(Model, Effect(Msg)) {
  let drawings = case data.load_drawings(examples.all) {
    [] -> [Drawing(name: "Untitled", source: default_code)]
    drawings -> drawings
  }
  let fallback_drawing = case drawings {
    [first, ..] -> first
    [] -> Drawing(name: "Untitled", source: default_code)
  }
  let initial_drawing = case
    find_drawing(drawings, data.load_selected_drawing(fallback_drawing.name))
  {
    Some(drawing) -> drawing
    None -> fallback_drawing
  }

  #(
    Model(
      source: initial_drawing.source,
      code_open: True,
      output: "",
      has_error: False,
      shape_slider: 50,
      speed: 1,
      drawings: drawings,
      selected_drawing: initial_drawing.name,
      folds: 1,
      glow: False,
      loop: False,
    ),
    effect.batch([
      editor.mount(initial_drawing.source, SetCode),
      effect.from(fn(dispatch) { dispatch(SetCode(initial_drawing.source)) }),
      effect.from(fn(_dispatch) {
        render.set_speed(1.0)
        render.set_studio(1, False, False)
      }),
    ]),
  )
}

// Parse and evaluate a draw function at the given shape-slider value, returning
// the rendered paths on success, or a human-readable message on failure.
fn run_source(shape_slider: Int, source: String) -> Result(List(Path), String) {
  case parser.parse_program(source, builtins.global_frame()) {
    Error(msg) -> Error(msg)
    Ok(program) ->
      drawing.try_draw(shape_slider, program)
      // Convert Error(EvalError) to Error(String) with a useful error message.
      |> result.map_error(errors.error_message)
  }
}

// ── Update ─────────────────────────────────────────────────────────────────────

pub fn update(model: Model, msg: Msg) -> #(Model, Effect(Msg)) {
  case msg {
    ToggleCode -> #(Model(..model, code_open: !model.code_open), effect.none())

    SetCode(source) -> update_source(model, source)

    SetShapeSlider(value) ->
      case int.parse(value) {
        Error(Nil) -> #(model, effect.none())
        Ok(shape_slider) -> update_shape_slider(model, shape_slider)
      }

    SetSpeed(value) ->
      case int.parse(value) {
        Error(Nil) -> #(model, effect.none())
        Ok(speed) -> #(
          Model(..model, speed: speed),
          effect.from(fn(_dispatch) { render.set_speed(int.to_float(speed)) }),
        )
      }

    SelectDrawing(name) ->
      case name == new_drawing_value {
        True -> #(
          model,
          effect.from(fn(dispatch) {
            dispatch(CreateDrawing(data.prompt_drawing_name()))
          }),
        )
        False ->
          case find_drawing(model.drawings, name) {
            None -> #(model, effect.none())
            Some(selected) -> {
              let selected_model =
                Model(..model, selected_drawing: selected.name)
              let #(updated, draw_effect) =
                update_source(selected_model, selected.source)
              #(
                updated,
                effect.batch([
                  editor.mount(selected.source, SetCode),
                  draw_effect,
                ]),
              )
            }
          }
      }

    CreateDrawing(name) ->
      case name == "" {
        True -> #(model, effect.none())
        False ->
          case
            name == new_drawing_value || drawing_exists(model.drawings, name)
          {
            True -> #(
              Model(
                ..model,
                output: "Choose a different name; that drawing already exists.",
                has_error: True,
              ),
              effect.none(),
            )
            False -> {
              let created = Drawing(name: name, source: default_code)
              let next_model =
                Model(
                  ..model,
                  drawings: list.append(model.drawings, [created]),
                  selected_drawing: name,
                )
              let #(updated, draw_effect) =
                update_source(next_model, default_code)
              #(
                updated,
                effect.batch([
                  editor.mount(default_code, SetCode),
                  draw_effect,
                ]),
              )
            }
          }
      }

    SetFolds(value) ->
      case int.parse(value) {
        Error(Nil) -> #(model, effect.none())
        Ok(folds) -> {
          let next = Model(..model, folds: folds)
          #(next, studio_effect(next))
        }
      }

    ToggleGlow -> {
      let next = Model(..model, glow: !model.glow)
      #(next, studio_effect(next))
    }

    ToggleLoop -> {
      let next = Model(..model, loop: !model.loop)
      #(next, studio_effect(next))
    }

    RestartAnimation -> #(
      model,
      effect.from(fn(_dispatch) { render.reset_clock() }),
    )
  }
}

fn studio_effect(model: Model) -> Effect(Msg) {
  effect.from(fn(_dispatch) {
    render.set_studio(model.folds, model.glow, model.loop)
  })
}

// Problem 9: evaluate every editor change and animate its paths. If evaluation
// fails, clear the canvas and show the error while keeping the code in the model.
fn update_source(model: Model, source: String) -> #(Model, Effect(Msg)) {
  let drawings =
    list.map(model.drawings, fn(drawing) {
      case drawing.name == model.selected_drawing {
        True -> Drawing(..drawing, source: source)
        False -> drawing
      }
    })

  case run_source(model.shape_slider, source) {
    Ok(paths) -> #(
      Model(
        ..model,
        source: source,
        drawings: drawings,
        output: "Drawing ready",
        has_error: False,
      ),
      effect.batch([
        animate(paths),
        save_library(drawings, model.selected_drawing),
      ]),
    )
    Error(message) -> #(
      Model(
        ..model,
        source: source,
        drawings: drawings,
        output: message,
        has_error: True,
      ),
      effect.batch([animate([]), save_library(drawings, model.selected_drawing)]),
    )
  }
}

// Problem 10: changing the shape slider re-evaluates the current source.
fn update_shape_slider(
  model: Model,
  shape_slider: Int,
) -> #(Model, Effect(Msg)) {
  case run_source(shape_slider, model.source) {
    Ok(paths) -> #(
      Model(
        ..model,
        shape_slider: shape_slider,
        output: "Drawing ready",
        has_error: False,
      ),
      animate(paths),
    )
    Error(message) -> #(
      Model(
        ..model,
        shape_slider: shape_slider,
        output: message,
        has_error: True,
      ),
      animate([]),
    )
  }
}

fn animate(paths: List(Path)) -> Effect(Msg) {
  effect.from(fn(_dispatch) {
    let render_paths =
      list.flat_map(paths, fn(path) { render.expand_path(path, default_ink) })
    render.set_drawing(render_paths)
    render.reset_clock()
  })
}

fn save_library(
  drawings: List(Drawing),
  selected_drawing: String,
) -> Effect(Msg) {
  effect.from(fn(_dispatch) {
    data.save_drawings(drawings)
    data.save_selected_drawing(selected_drawing)
  })
}

// Problem 11: helpers for selecting and updating saved drawings.
fn find_drawing(drawings: List(Drawing), name: String) -> Option(Drawing) {
  case drawings {
    [] -> None
    [drawing, ..rest] ->
      case drawing.name == name {
        True -> Some(drawing)
        False -> find_drawing(rest, name)
      }
  }
}

fn drawing_exists(drawings: List(Drawing), name: String) -> Bool {
  case find_drawing(drawings, name) {
    Some(_) -> True
    None -> False
  }
}

// ── View ──────────────────────────────────────────────────────────────────────
//
// The code editor on the left and animation controls/canvas on the right.

pub fn view(model: Model) -> Element(Msg) {
  let app_class = case model.code_open {
    True -> "app"
    False -> "app code-hidden"
  }
  // The code column stays in the DOM when hidden so CodeMirror keeps its state.
  html.div([attr.class(app_class)], [
    html.div([attr.class("code-col")], [
      editor.view_panel(ToggleCode),
    ]),
    view_anim(model),
  ])
}

fn view_anim(model: Model) -> Element(Msg) {
  let status_class = case model.has_error {
    True -> "animation-status has-error"
    False -> "animation-status"
  }
  html.div([attr.class("canvas-area")], [
    html.div([attr.class("animation-toolbar")], [
      view_reveal_code(model),
      view_drawing_select(model),
      view_shape_slider(model),
      view_speed_slider(model),
    ]),
    view_studio_rack(model),
    html.div([attr.class("animation-stage")], [
      html.canvas([attr.id("animation-canvas"), attr.class("canvas")]),
    ]),
    html.div([attr.class(status_class)], [html.text(model.output)]),
  ])
}

fn view_studio_rack(model: Model) -> Element(Msg) {
  html.div([attr.class("studio-rack"), attr.attribute("data-test-id", "studio-rack")], [
    html.label([attr.class("drawing-control")], [
      html.span([attr.class("control-heading")], [html.text("Folds")]),
      html.select(
        [
          attr.value(int.to_string(model.folds)),
          attr.attribute("data-test-id", "folds-select"),
          event.on_change(SetFolds),
        ],
        list.map([1, 2, 4, 6, 8], fn(n) {
          html.option(
            [attr.value(int.to_string(n)), attr.selected(n == model.folds)],
            int.to_string(n) <> "× kaleidoscope",
          )
        }),
      ),
    ]),
    html.button(
      [
        attr.class(case model.glow {
          True -> "icon-btn studio-toggle on"
          False -> "icon-btn studio-toggle"
        }),
        attr.attribute("data-test-id", "glow-toggle"),
        attr.attribute("title", "Neon glow"),
        event.on_click(ToggleGlow),
      ],
      [html.text(case model.glow {
        True -> "Glow on"
        False -> "Glow"
      })],
    ),
    html.button(
      [
        attr.class(case model.loop {
          True -> "icon-btn studio-toggle on"
          False -> "icon-btn studio-toggle"
        }),
        attr.attribute("data-test-id", "loop-toggle"),
        attr.attribute("title", "Loop animation"),
        event.on_click(ToggleLoop),
      ],
      [html.text(case model.loop {
        True -> "Loop on"
        False -> "Loop"
      })],
    ),
    html.button(
      [
        attr.class("icon-btn"),
        attr.attribute("data-test-id", "restart-button"),
        attr.attribute("title", "Restart animation"),
        event.on_click(RestartAnimation),
      ],
      [html.text("Restart")],
    ),
  ])
}

fn view_drawing_select(model: Model) -> Element(Msg) {
  html.label([attr.class("drawing-control")], [
    html.span([attr.class("control-heading")], [html.text("Drawing")]),
    html.select(
      [
        attr.value(model.selected_drawing),
        attr.attribute("data-test-id", "drawing-select"),
        event.on_change(SelectDrawing),
      ],
      list.append(
        list.map(model.drawings, fn(drawing) {
          html.option(
            [
              attr.value(drawing.name),
              attr.selected(drawing.name == model.selected_drawing),
            ],
            drawing.name,
          )
        }),
        [html.option([attr.value(new_drawing_value)], "+ New drawing…")],
      ),
    ),
  ])
}

fn view_shape_slider(model: Model) -> Element(Msg) {
  html.label([attr.class("slider-control")], [
    html.div([attr.class("control-heading")], [
      html.span([], [html.text("Shape")]),
      html.span([attr.class("slider-value")], [
        html.text(int.to_string(model.shape_slider)),
      ]),
    ]),
    html.input([
      attr.type_("range"),
      attr.min("0"),
      attr.max("100"),
      attr.step("1"),
      attr.value(int.to_string(model.shape_slider)),
      attr.attribute("data-test-id", "shape-slider"),
      event.on_input(SetShapeSlider),
    ]),
  ])
}

fn view_speed_slider(model: Model) -> Element(Msg) {
  html.label([attr.class("slider-control")], [
    html.div([attr.class("control-heading")], [
      html.span([], [html.text("Speed")]),
      html.span([attr.class("slider-value")], [
        html.text(int.to_string(model.speed)),
      ]),
    ]),
    html.input([
      attr.type_("range"),
      attr.min("-3"),
      attr.max("3"),
      attr.step("1"),
      attr.value(int.to_string(model.speed)),
      attr.attribute("data-test-id", "speed-slider"),
      event.on_input(SetSpeed),
    ]),
  ])
}

// The button that brings the code column back, shown while that column is hidden.
fn view_reveal_code(model: Model) -> Element(Msg) {
  case model.code_open {
    True -> none()
    False ->
      html.button(
        [
          attr.class("icon-btn reveal-code"),
          attr.attribute("title", "Show code"),
          event.on_click(ToggleCode),
        ],
        [html.text("Code")],
      )
  }
}

// ── Main ───────────────────────────────────────────────────────────────────────

pub fn main() -> Nil {
  let app = lustre.application(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}
