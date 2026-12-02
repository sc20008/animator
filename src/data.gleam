//// The library of saved drawings. A drawing is a name and the source of its
//// draw function. The whole library is stored as JSON in localStorage.

import gleam/dynamic/decode
import gleam/json
import gleam/list

// ── localStorage (data_ffi.mjs) ───────────────────────────────────────────────

/// The string stored in localStorage under key, or an Error if there isn't one.
@external(javascript, "./data_ffi.mjs", "storageGet")
pub fn storage_get(key: String) -> Result(String, Nil)

/// Store value in localStorage under key, replacing anything already there. If that
/// isn't possible, this logs the reason to the browser console.
@external(javascript, "./data_ffi.mjs", "storageSet")
pub fn storage_set(key: String, value: String) -> Nil

// ── The new-drawing prompt (data_ffi.mjs) ─────────────────────────────────────

/// Prompt the user to name a new drawing; "" (empty string) means they
/// cancelled or left it blank.
@external(javascript, "./data_ffi.mjs", "promptDrawingName")
pub fn prompt_drawing_name() -> String

// ── Drawing library ──────────────────────────────────────────────────────────

pub type Drawing {
  Drawing(name: String, source: String)
}

const library_key = "cs61a-animator-drawings-v1"

const selected_key = "cs61a-animator-selected-drawing-v1"

/// The name of the drawing that was open when the app was last used.
pub fn load_selected_drawing(fallback: String) -> String {
  case storage_get(selected_key) {
    Ok(name) -> name
    Error(Nil) -> fallback
  }
}

/// Remember which drawing should be selected the next time the app opens.
pub fn save_selected_drawing(name: String) -> Nil {
  storage_set(selected_key, name)
}

/// Load the saved library. If it is absent or malformed, use the supplied
/// examples so the app always opens with usable drawings.
pub fn load_drawings(defaults: List(#(String, String))) -> List(Drawing) {
  let fallback =
    list.map(defaults, fn(entry) {
      let #(name, source) = entry
      Drawing(name: name, source: source)
    })

  case storage_get(library_key) {
    Error(Nil) -> fallback
    Ok(serialized) ->
      case
        json.parse(
          serialized,
          using: decode.list(of: decode.list(of: decode.string)),
        )
      {
        Error(_) -> fallback
        Ok(entries) ->
          case list.try_map(entries, decode_drawing) {
            Error(_) -> fallback
            Ok([]) -> fallback
            Ok(drawings) -> drawings
          }
      }
  }
}

/// Save the full library as JSON. JSON escaping preserves arbitrary source code,
/// including quotes and newlines, without losing user edits.
pub fn save_drawings(drawings: List(Drawing)) -> Nil {
  let serialized =
    json.array(drawings, fn(drawing) {
      json.array([drawing.name, drawing.source], of: json.string)
    })
    |> json.to_string

  storage_set(library_key, serialized)
}

fn decode_drawing(entry: List(String)) -> Result(Drawing, Nil) {
  case entry {
    [name, source] -> Ok(Drawing(name: name, source: source))
    _ -> Error(Nil)
  }
}
