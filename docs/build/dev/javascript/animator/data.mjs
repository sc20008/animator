//# sourceMappingURL=data.mjs.map
import * as $json from "../gleam_json/gleam/json.mjs";
import * as $decode from "../gleam_stdlib/gleam/dynamic/decode.mjs";
import * as $list from "../gleam_stdlib/gleam/list.mjs";
import {
  storageGet as storage_get,
  storageSet as storage_set,
  promptDrawingName as prompt_drawing_name,
} from "./data_ffi.mjs";
import {
  Ok,
  Error,
  Empty as $Empty,
  List$Empty$const as $List$Empty$const,
  prepend as listPrepend,
  CustomType as $CustomType,
} from "./gleam.mjs";

export { prompt_drawing_name, storage_get, storage_set };

export class Drawing extends $CustomType {
  constructor(name, source) {
    super();
    this.name = name;
    this.source = source;
  }
}
export const Drawing$Drawing = (name, source) => new Drawing(name, source);
export const Drawing$isDrawing = (value) => value instanceof Drawing;
export const Drawing$Drawing$name = (value) => value.name;
export const Drawing$Drawing$0 = (value) => value.name;
export const Drawing$Drawing$source = (value) => value.source;
export const Drawing$Drawing$1 = (value) => value.source;

const selected_key = "cs61a-animator-selected-drawing-v1";

const library_key = "cs61a-animator-drawings-v1";

/**
 * The name of the drawing that was open when the app was last used.
 */
export function load_selected_drawing(fallback) {
  let $ = storage_get(selected_key);
  if ($ instanceof Ok) {
    let name = $[0];
    return name;
  } else {
    return fallback;
  }
}

/**
 * Remember which drawing should be selected the next time the app opens.
 */
export function save_selected_drawing(name) {
  return storage_set(selected_key, name);
}

function decode_drawing(entry) {
  if (entry instanceof $Empty) {
    return new Error(undefined);
  } else {
    let $ = entry.tail;
    if ($ instanceof $Empty) {
      return new Error(undefined);
    } else if ($.tail instanceof $Empty) {
      let name = entry.head;
      let source = $.head;
      return new Ok(new Drawing(name, source));
    } else {
      return new Error(undefined);
    }
  }
}

/**
 * Load the saved library. If it is absent or malformed, use the supplied
 * examples so the app always opens with usable drawings.
 */
export function load_drawings(defaults) {
  let fallback = $list.map(
    defaults,
    (entry) => {
      let name = entry[0];
      let source = entry[1];
      return new Drawing(name, source);
    },
  );
  let $ = storage_get(library_key);
  if ($ instanceof Ok) {
    let serialized = $[0];
    let $1 = $json.parse(serialized, $decode.list($decode.list($decode.string)));
    if ($1 instanceof Ok) {
      let entries = $1[0];
      let $2 = $list.try_map(entries, decode_drawing);
      if ($2 instanceof Ok) {
        let $3 = $2[0];
        if ($3 instanceof $Empty) {
          return fallback;
        } else {
          let drawings = $3;
          return drawings;
        }
      } else {
        return fallback;
      }
    } else {
      return fallback;
    }
  } else {
    return fallback;
  }
}

/**
 * Save the full library as JSON. JSON escaping preserves arbitrary source code,
 * including quotes and newlines, without losing user edits.
 */
export function save_drawings(drawings) {
  let _block;
  let _pipe = $json.array(
    drawings,
    (drawing) => {
      return $json.array(
        listPrepend(
          drawing.name,
          listPrepend(drawing.source, $List$Empty$const),
        ),
        $json.string,
      );
    },
  );
  _block = $json.to_string(_pipe);
  let serialized = _block;
  return storage_set(library_key, serialized);
}
