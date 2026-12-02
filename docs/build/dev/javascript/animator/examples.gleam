//// The drawings that a browser with no saved library starts with: each one's
//// name and source.

pub const all = [
  #(
    "i_heart_cs61a",
    "fn draw(shape_slider: Int) -> List(Path) {
  let depth = 40 + shape_slider / 2
  list.flatten([
    side_rangoli_top(depth, 0, 300),
    side_rangoli_bottom(depth, 10, 40),
    side_rangoli_left(depth, 20, 160),
    side_rangoli_right(depth, 30, 90),
    message(40),
  ])
}

fn side_rangoli_top(depth: Int, t0: Int, hue: Int) -> List(Path) {
  list.flatten([
    border_row(-360, -420, depth, t0, hue, 0, 1),
    motif_row(-300, -380, t0 + 6, hue),
  ])
}

fn side_rangoli_bottom(depth: Int, t0: Int, hue: Int) -> List(Path) {
  list.flatten([
    border_row(-360, 420, 0 - depth, t0, hue, 0, 1),
    motif_row(-300, 380, t0 + 6, hue),
  ])
}

fn side_rangoli_left(depth: Int, t0: Int, hue: Int) -> List(Path) {
  list.flatten([
    border_col(-420, -280, depth, t0, hue, 0, 1),
    motif_col(-380, -220, 1, t0 + 6, hue),
  ])
}

fn side_rangoli_right(depth: Int, t0: Int, hue: Int) -> List(Path) {
  list.flatten([
    border_col(420, -280, 0 - depth, t0, hue, 0, 1),
    motif_col(380, -220, 0 - 1, t0 + 6, hue),
  ])
}

fn border_row(x: Int, y: Int, inward: Int, t0: Int, hue: Int, i: Int, n: Int) -> List(Path) {
  case i > 8 {
    True -> []
    False -> {
      let cx = x + i * 90
      let t = t0 + i * 2
      [
        Path(ColorLine(Point(cx - 30, y), Point(cx + 30, y), hue + i * 12), t, t + 6, 3),
        Path(ColorLine(Point(cx, y), Point(cx, y + inward), hue + i * 12), t + 1, t + 8, 2),
        Path(Arc(Point(cx, y + inward / 2), 22, 0, 360), t + 2, t + 10, 2),
        Path(ColorLine(Point(cx - 18, y + inward / 2), Point(cx + 18, y + inward / 2), hue + 30), t + 3, t + 9, 2),
        Path(ColorLine(Point(cx, y + inward / 2 - 18), Point(cx, y + inward / 2 + 18), hue + 30), t + 3, t + 9, 2),
        ..border_row(x, y, inward, t0, hue, i + 1, n)
      ]
    }
  }
}

fn border_col(x: Int, y: Int, inward: Int, t0: Int, hue: Int, i: Int, n: Int) -> List(Path) {
  case i > 6 {
    True -> []
    False -> {
      let cy = y + i * 90
      let t = t0 + i * 2
      [
        Path(ColorLine(Point(x, cy - 30), Point(x, cy + 30), hue + i * 12), t, t + 6, 3),
        Path(ColorLine(Point(x, cy), Point(x + inward, cy), hue + i * 12), t + 1, t + 8, 2),
        Path(Arc(Point(x + inward / 2, cy), 22, 0, 360), t + 2, t + 10, 2),
        Path(ColorLine(Point(x + inward / 2 - 18, cy), Point(x + inward / 2 + 18, cy), hue + 30), t + 3, t + 9, 2),
        Path(ColorLine(Point(x + inward / 2, cy - 18), Point(x + inward / 2, cy + 18), hue + 30), t + 3, t + 9, 2),
        ..border_col(x, y, inward, t0, hue, i + 1, n)
      ]
    }
  }
}

fn motif_row(x: Int, y: Int, t0: Int, hue: Int) -> List(Path) {
  petal(x, y, t0, hue, 0, 7)
}

fn motif_col(x: Int, y: Int, dir: Int, t0: Int, hue: Int) -> List(Path) {
  petal_v(x, y, dir, t0, hue, 0, 5)
}

fn petal(x: Int, y: Int, t0: Int, hue: Int, i: Int, n: Int) -> List(Path) {
  case i == n {
    True -> []
    False -> {
      let cx = x + i * 100
      let t = t0 + i * 2
      [
        Path(Arc(Point(cx, y), 28, 200, 340), t, t + 8, 2),
        Path(Arc(Point(cx - 20, y), 16, 0, 360), t + 2, t + 10, 2),
        Path(Arc(Point(cx + 20, y), 16, 0, 360), t + 2, t + 10, 2),
        Path(ColorLine(Point(cx, y - 8), Point(cx, y + 28), hue + i * 10), t + 1, t + 9, 2),
        ..petal(x, y, t0, hue, i + 1, n)
      ]
    }
  }
}

fn petal_v(x: Int, y: Int, dir: Int, t0: Int, hue: Int, i: Int, n: Int) -> List(Path) {
  case i == n {
    True -> []
    False -> {
      let cy = y + i * 100
      let t = t0 + i * 2
      [
        Path(Arc(Point(x, cy), 28, 0, 360), t, t + 8, 2),
        Path(Arc(Point(x, cy - 22), 14, 0, 360), t + 2, t + 10, 2),
        Path(Arc(Point(x, cy + 22), 14, 0, 360), t + 2, t + 10, 2),
        Path(ColorLine(Point(x, cy), Point(x + dir * 32, cy), hue + i * 10), t + 1, t + 9, 2),
        ..petal_v(x, y, dir, t0, hue, i + 1, n)
      ]
    }
  }
}

fn message(t0: Int) -> List(Path) {
  list.flatten([
    letter_i(-290, 0, t0, 195),
    [Path(Heart(Point(-175, 5), 48), t0 + 6, t0 + 6, 2)],
    letter_c(-70, 0, t0 + 10, 195),
    letter_s(10, 0, t0 + 14, 195),
    digit_6(90, 0, t0 + 18, 195),
    digit_1(165, 0, t0 + 22, 195),
    letter_a(245, 0, t0 + 26, 195),
  ])
}

fn letter_i(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 28, y - 70), Point(x + 28, y - 70), hue), t, t + 4, 10),
    Path(ColorLine(Point(x, y - 70), Point(x, y + 70), hue), t + 1, t + 10, 12),
    Path(ColorLine(Point(x - 28, y + 70), Point(x + 28, y + 70), hue), t + 8, t + 12, 10),
  ]
}

fn letter_c(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x + 32, y - 62), Point(x - 10, y - 70), hue), t, t + 4, 9),
    Path(ColorLine(Point(x - 10, y - 70), Point(x - 38, y - 30), hue), t + 2, t + 8, 9),
    Path(ColorLine(Point(x - 38, y - 30), Point(x - 38, y + 30), hue), t + 4, t + 10, 9),
    Path(ColorLine(Point(x - 38, y + 30), Point(x - 10, y + 70), hue), t + 6, t + 12, 9),
    Path(ColorLine(Point(x - 10, y + 70), Point(x + 32, y + 62), hue), t + 8, t + 14, 9),
  ]
}

fn letter_s(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x + 30, y - 58), Point(x - 8, y - 70), hue), t, t + 4, 9),
    Path(ColorLine(Point(x - 8, y - 70), Point(x - 32, y - 40), hue), t + 2, t + 8, 9),
    Path(ColorLine(Point(x - 32, y - 40), Point(x + 28, y + 10), hue), t + 4, t + 12, 9),
    Path(ColorLine(Point(x + 28, y + 10), Point(x + 28, y + 40), hue), t + 8, t + 12, 9),
    Path(ColorLine(Point(x + 28, y + 40), Point(x - 8, y + 70), hue), t + 10, t + 14, 9),
    Path(ColorLine(Point(x - 8, y + 70), Point(x - 32, y + 55), hue), t + 12, t + 16, 9),
  ]
}

fn digit_6(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x + 28, y - 65), Point(x - 10, y - 70), hue), t, t + 4, 9),
    Path(ColorLine(Point(x - 10, y - 70), Point(x - 34, y - 20), hue), t + 2, t + 8, 9),
    Path(ColorLine(Point(x - 34, y - 20), Point(x - 34, y + 40), hue), t + 4, t + 12, 9),
    Path(ColorLine(Point(x - 34, y + 40), Point(x, y + 70), hue), t + 8, t + 14, 9),
    Path(ColorLine(Point(x, y + 70), Point(x + 30, y + 40), hue), t + 10, t + 16, 9),
    Path(ColorLine(Point(x + 30, y + 40), Point(x + 8, y + 5), hue), t + 12, t + 18, 9),
    Path(ColorLine(Point(x + 8, y + 5), Point(x - 34, y + 20), hue), t + 14, t + 20, 9),
  ]
}

fn digit_1(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 45), Point(x, y - 70), hue), t, t + 5, 9),
    Path(ColorLine(Point(x, y - 70), Point(x, y + 70), hue), t + 2, t + 14, 12),
    Path(ColorLine(Point(x - 30, y + 70), Point(x + 30, y + 70), hue), t + 10, t + 16, 10),
  ]
}

fn letter_a(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 36, y + 70), Point(x, y - 70), hue), t, t + 12, 10),
    Path(ColorLine(Point(x + 36, y + 70), Point(x, y - 70), hue), t + 2, t + 14, 10),
    Path(ColorLine(Point(x - 18, y + 12), Point(x + 18, y + 12), hue), t + 8, t + 16, 10),
  ]
}
",
  ),
  #(
    "intricate_kaleidoscope",
    "fn draw(shape_slider: Int) -> List(Path) {
  let petals = 10 + shape_slider / 8
  let rings = 4 + shape_slider / 25
  list.flatten([
    mandala_ring(0, rings, petals, 0),
    spokes(petals, 6),
    lattice(petals, 20),
    halo(shape_slider, 40),
  ])
}

fn mandala_ring(i: Int, n: Int, petals: Int, t0: Int) -> List(Path) {
  case i == n {
    True -> []
    False -> {
      let r = 50 + i * 55
      list.append(
        petal_ring(0, petals, r, t0 + i * 8, 40 + i * 40),
        mandala_ring(i + 1, n, petals, t0),
      )
    }
  }
}

fn petal_ring(k: Int, petals: Int, r: Int, t0: Int, hue: Int) -> List(Path) {
  case k == petals {
    True -> []
    False -> {
      let a0 = k * 360 / petals
      let a1 = { k + 1 } * 360 / petals
      let mid = { a0 + a1 } / 2
      let tip = Point(r * cosish(mid) / 100, r * sinish(mid) / 100)
      let left = Point(r * 7 / 10 * cosish(a0) / 100, r * 7 / 10 * sinish(a0) / 100)
      let right = Point(r * 7 / 10 * cosish(a1) / 100, r * 7 / 10 * sinish(a1) / 100)
      let t = t0 + k
      [
        Path(ColorLine(Point(0, 0), tip, hue + k * 9), t, t + 8, 2),
        Path(ColorLine(left, tip, hue + 20), t + 2, t + 10, 2),
        Path(ColorLine(right, tip, hue + 30), t + 2, t + 10, 2),
        Path(Arc(Point(0, 0), r, a0, a1), t + 4, t + 12, 2),
        Path(Arc(tip, 16 + r / 20, a0, a0 + 220), t + 6, t + 14, 2),
        ..petal_ring(k + 1, petals, r, t0, hue)
      ]
    }
  }
}

fn spokes(petals: Int, t0: Int) -> List(Path) {
  spoke(0, petals, t0)
}

fn spoke(k: Int, petals: Int, t0: Int) -> List(Path) {
  case k == petals {
    True -> []
    False -> {
      let a = k * 360 / petals + 12
      let p = Point(320 * cosish(a) / 100, 320 * sinish(a) / 100)
      let t = t0 + k
      [
        Path(Bone(Point(0, 0), p), t, t + 10, 3),
        ..spoke(k + 1, petals, t0)
      ]
    }
  }
}

fn lattice(petals: Int, t0: Int) -> List(Path) {
  cell(0, petals, t0)
}

fn cell(k: Int, petals: Int, t0: Int) -> List(Path) {
  case k == petals {
    True -> []
    False -> {
      let a = k * 360 / petals
      let b = { k + 3 } * 360 / petals
      let p = Point(210 * cosish(a) / 100, 210 * sinish(a) / 100)
      let q = Point(210 * cosish(b) / 100, 210 * sinish(b) / 100)
      let t = t0 + k
      [
        Path(ColorLine(p, q, 280 + k * 7), t, t + 9, 2),
        ..cell(k + 1, petals, t0)
      ]
    }
  }
}

fn halo(slider: Int, t0: Int) -> List(Path) {
  [
    Path(Arc(Point(0, 0), 120 + slider, 0, 360), t0, t0 + 16, 2),
    Path(Arc(Point(0, 0), 200 + slider / 2, 0, 360), t0 + 4, t0 + 20, 2),
    Path(Arc(Point(0, 0), 300, 0, 360), t0 + 8, t0 + 24, 2),
  ]
}

fn cosish(deg: Int) -> Int {
  let d = { deg % 360 + 360 } % 360
  case d <= 90 {
    True -> 100 - d * d / 81
    False ->
      case d <= 180 {
        True -> 0 - cosish(180 - d)
        False ->
          case d <= 270 {
            True -> 0 - cosish(d - 180)
            False -> cosish(360 - d)
          }
      }
  }
}

fn sinish(deg: Int) -> Int {
  cosish(deg - 90)
}
",
  ),
  #(
    "campanile_berkeley",
    "fn draw(shape_slider: Int) -> List(Path) {
  let dusk = shape_slider
  list.flatten([
    sky(dusk),
    clouds(dusk),
    title_uc_berkeley(2),
    hills(dusk),
    grove(-320, 140, 8, dusk),
    grove(280, 150, 18, dusk),
    campanile(0, 60, dusk),
    path_and_lawn(dusk),
    birds(dusk),
  ])
}

fn sky(dusk: Int) -> List(Path) {
  let sun_x = -220 + dusk * 4
  let sun_y = -200 + dusk / 2
  [
    Path(Arc(Point(sun_x, sun_y), 40 + dusk / 5, 0, 360), 0, 12, 4),
    Path(ColorLine(Point(-480, -160), Point(480, -190), 210 - dusk), 2, 14, 2),
    Path(ColorLine(Point(-480, -100), Point(480, -120), 200 - dusk / 2), 4, 16, 2),
  ]
}

fn clouds(dusk: Int) -> List(Path) {
  let drift = dusk / 2
  list.flatten([
    cloud(-280 + drift, -300, 6, 200),
    cloud(40 + drift / 2, -330, 10, 195),
    cloud(260 - drift / 3, -290, 14, 205),
    cloud(-80 + drift / 4, -250, 18, 190),
  ])
}

fn cloud(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(Arc(Point(x - 50, y + 10), 32, 0, 360), t, t + 10, 3),
    Path(Arc(Point(x - 15, y - 5), 40, 0, 360), t + 1, t + 12, 3),
    Path(Arc(Point(x + 25, y), 36, 0, 360), t + 2, t + 12, 3),
    Path(Arc(Point(x + 55, y + 12), 28, 0, 360), t + 3, t + 11, 3),
    Path(Arc(Point(x, y + 18), 45, 200, 340), t + 4, t + 14, 3),
    Path(ColorLine(Point(x - 70, y + 18), Point(x + 75, y + 18), hue), t + 5, t + 14, 4),
  ]
}

fn title_uc_berkeley(t0: Int) -> List(Path) {
  let y = -390
  let gold = 48
  list.flatten([
    bold_u(-390, y, t0, gold),
    bold_c(-320, y, t0 + 2, gold),
    bold_b(-220, y, t0 + 4, gold),
    bold_e(-150, y, t0 + 6, gold),
    bold_r(-80, y, t0 + 8, gold),
    bold_k(-10, y, t0 + 10, gold),
    bold_e(60, y, t0 + 12, gold),
    bold_l(130, y, t0 + 14, gold),
    bold_e(200, y, t0 + 16, gold),
    bold_y(270, y, t0 + 18, gold),
  ])
}

fn bold_u(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 42), Point(x - 22, y + 28), hue), t, t + 8, 12),
    Path(ColorLine(Point(x + 22, y - 42), Point(x + 22, y + 28), hue), t, t + 8, 12),
    Path(ColorLine(Point(x - 22, y + 28), Point(x, y + 48), hue), t + 4, t + 10, 12),
    Path(ColorLine(Point(x + 22, y + 28), Point(x, y + 48), hue), t + 4, t + 10, 12),
  ]
}

fn bold_c(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x + 24, y - 36), Point(x - 8, y - 48), hue), t, t + 5, 12),
    Path(ColorLine(Point(x - 8, y - 48), Point(x - 26, y - 16), hue), t + 2, t + 8, 12),
    Path(ColorLine(Point(x - 26, y - 16), Point(x - 26, y + 16), hue), t + 4, t + 10, 12),
    Path(ColorLine(Point(x - 26, y + 16), Point(x - 8, y + 48), hue), t + 6, t + 12, 12),
    Path(ColorLine(Point(x - 8, y + 48), Point(x + 24, y + 36), hue), t + 8, t + 14, 12),
  ]
}

fn bold_b(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 48), Point(x - 22, y + 48), hue), t, t + 10, 13),
    Path(ColorLine(Point(x - 22, y - 48), Point(x + 14, y - 48), hue), t + 1, t + 6, 12),
    Path(ColorLine(Point(x + 14, y - 48), Point(x + 26, y - 24), hue), t + 3, t + 8, 12),
    Path(ColorLine(Point(x + 26, y - 24), Point(x + 8, y), hue), t + 5, t + 10, 12),
    Path(ColorLine(Point(x - 22, y), Point(x + 8, y), hue), t + 4, t + 8, 12),
    Path(ColorLine(Point(x + 8, y), Point(x + 26, y + 24), hue), t + 6, t + 12, 12),
    Path(ColorLine(Point(x + 26, y + 24), Point(x + 14, y + 48), hue), t + 8, t + 14, 12),
    Path(ColorLine(Point(x + 14, y + 48), Point(x - 22, y + 48), hue), t + 10, t + 14, 12),
  ]
}

fn bold_e(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 48), Point(x - 22, y + 48), hue), t, t + 10, 13),
    Path(ColorLine(Point(x - 22, y - 48), Point(x + 24, y - 48), hue), t + 1, t + 6, 12),
    Path(ColorLine(Point(x - 22, y), Point(x + 16, y), hue), t + 4, t + 9, 12),
    Path(ColorLine(Point(x - 22, y + 48), Point(x + 24, y + 48), hue), t + 7, t + 12, 12),
  ]
}

fn bold_r(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 48), Point(x - 22, y + 48), hue), t, t + 10, 13),
    Path(ColorLine(Point(x - 22, y - 48), Point(x + 14, y - 48), hue), t + 1, t + 6, 12),
    Path(ColorLine(Point(x + 14, y - 48), Point(x + 26, y - 24), hue), t + 3, t + 8, 12),
    Path(ColorLine(Point(x + 26, y - 24), Point(x + 8, y), hue), t + 5, t + 10, 12),
    Path(ColorLine(Point(x - 22, y), Point(x + 8, y), hue), t + 4, t + 8, 12),
    Path(ColorLine(Point(x - 4, y), Point(x + 26, y + 48), hue), t + 7, t + 14, 12),
  ]
}

fn bold_k(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 48), Point(x - 22, y + 48), hue), t, t + 10, 13),
    Path(ColorLine(Point(x + 24, y - 48), Point(x - 8, y), hue), t + 2, t + 10, 12),
    Path(ColorLine(Point(x - 8, y), Point(x + 24, y + 48), hue), t + 6, t + 14, 12),
  ]
}

fn bold_l(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 22, y - 48), Point(x - 22, y + 48), hue), t, t + 10, 13),
    Path(ColorLine(Point(x - 22, y + 48), Point(x + 24, y + 48), hue), t + 6, t + 12, 12),
  ]
}

fn bold_y(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 24, y - 48), Point(x, y), hue), t, t + 8, 12),
    Path(ColorLine(Point(x + 24, y - 48), Point(x, y), hue), t + 2, t + 10, 12),
    Path(ColorLine(Point(x, y), Point(x, y + 48), hue), t + 6, t + 14, 13),
  ]
}

fn hills(dusk: Int) -> List(Path) {
  [
    Path(Arc(Point(-220, 260), 220, 200, 340), 10, 28, 4),
    Path(Arc(Point(180, 280), 240, 200, 340), 12, 30, 4),
    Path(ColorLine(Point(-480, 220), Point(480, 240), 130 + dusk / 3), 14, 26, 5),
    Path(ColorLine(Point(-480, 280), Point(480, 300), 140), 16, 28, 6),
  ]
}

fn grove(x: Int, y: Int, t0: Int, dusk: Int) -> List(Path) {
  list.flatten([
    pine(x, y, t0, 110 + dusk),
    pine(x + 55, y + 20, t0 + 4, 100),
    pine(x - 50, y + 30, t0 + 6, 120),
  ])
}

fn pine(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x, y + 90), Point(x, y - 10), 30), t, t + 6, 4),
    Path(ColorLine(Point(x, y - 70), Point(x - 45, y + 20), hue), t + 2, t + 10, 3),
    Path(ColorLine(Point(x, y - 70), Point(x + 45, y + 20), hue), t + 2, t + 10, 3),
    Path(ColorLine(Point(x, y - 40), Point(x - 55, y + 50), hue + 10), t + 4, t + 12, 3),
    Path(ColorLine(Point(x, y - 40), Point(x + 55, y + 50), hue + 10), t + 4, t + 12, 3),
    Path(ColorLine(Point(x, y - 10), Point(x - 60, y + 80), hue + 20), t + 6, t + 14, 3),
    Path(ColorLine(Point(x, y - 10), Point(x + 60, y + 80), hue + 20), t + 6, t + 14, 3),
  ]
}

fn campanile(x: Int, y: Int, dusk: Int) -> List(Path) {
  let stone = 45 + dusk / 4
  list.flatten([
    [
      Path(ColorLine(Point(x - 42, y + 220), Point(x - 42, y - 40), stone), 22, 40, 5),
      Path(ColorLine(Point(x + 42, y + 220), Point(x + 42, y - 40), stone), 22, 40, 5),
      Path(ColorLine(Point(x - 42, y + 220), Point(x + 42, y + 220), stone), 24, 36, 4),
      Path(ColorLine(Point(x - 42, y - 40), Point(x + 42, y - 40), stone), 28, 40, 4),
      Path(ColorLine(Point(x - 28, y + 160), Point(x + 28, y + 160), stone + 10), 30, 42, 3),
      Path(ColorLine(Point(x - 28, y + 100), Point(x + 28, y + 100), stone + 10), 32, 44, 3),
      Path(ColorLine(Point(x - 28, y + 40), Point(x + 28, y + 40), stone + 10), 34, 46, 3),
    ],
    belfry(x, y - 40, 36, stone),
    spire(x, y - 140, 44, 0),
  ])
}

fn belfry(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 55, y), Point(x - 55, y - 70), hue), t, t + 10, 4),
    Path(ColorLine(Point(x + 55, y), Point(x + 55, y - 70), hue), t, t + 10, 4),
    Path(ColorLine(Point(x - 55, y), Point(x + 55, y), hue), t + 2, t + 8, 4),
    Path(ColorLine(Point(x - 55, y - 70), Point(x + 55, y - 70), hue), t + 4, t + 12, 4),
    Path(Arc(Point(x, y - 35), 22, 0, 360), t + 6, t + 16, 3),
    Path(ColorLine(Point(x, y - 35), Point(x, y - 50), 20), t + 10, t + 16, 2),
    Path(ColorLine(Point(x, y - 35), Point(x + 14, y - 35), 20), t + 10, t + 16, 2),
    Path(ColorLine(Point(x - 35, y - 10), Point(x - 35, y - 55), hue + 15), t + 8, t + 14, 2),
    Path(ColorLine(Point(x + 35, y - 10), Point(x + 35, y - 55), hue + 15), t + 8, t + 14, 2),
  ]
}

fn spire(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x - 50, y), Point(x, y - 110), hue), t, t + 12, 4),
    Path(ColorLine(Point(x + 50, y), Point(x, y - 110), hue), t + 2, t + 14, 4),
    Path(ColorLine(Point(x - 50, y), Point(x + 50, y), hue), t + 4, t + 10, 3),
    Path(ColorLine(Point(x, y - 110), Point(x, y - 150), 20), t + 10, t + 18, 3),
    Path(Arc(Point(x, y - 155), 8, 0, 360), t + 14, t + 20, 2),
  ]
}

fn path_and_lawn(dusk: Int) -> List(Path) {
  [
    Path(ColorLine(Point(-90, 300), Point(-30, 220), 35), 40, 52, 3),
    Path(ColorLine(Point(90, 300), Point(30, 220), 35), 40, 52, 3),
    Path(ColorLine(Point(-70, 320), Point(70, 320), 120 + dusk / 4), 42, 54, 4),
    Path(Arc(Point(0, 340), 90, 200, 340), 44, 56, 3),
  ]
}

fn birds(dusk: Int) -> List(Path) {
  let drift = dusk
  [
    Path(ColorLine(Point(-150 + drift, -200), Point(-130 + drift, -210), 220), 48, 56, 2),
    Path(ColorLine(Point(-130 + drift, -210), Point(-110 + drift, -200), 220), 48, 56, 2),
    Path(ColorLine(Point(80 + drift / 2, -230), Point(95 + drift / 2, -240), 220), 50, 58, 2),
    Path(ColorLine(Point(95 + drift / 2, -240), Point(110 + drift / 2, -230), 220), 50, 58, 2),
  ]
}
",
  ),
  #(
    "coral_reef",
    "fn draw(shape_slider: Int) -> List(Path) {
  let sway = shape_slider - 50
  list.flatten([
    water(sway),
    sand_bed(0),
    reef_bank(-280, 180, 8, 20),
    reef_bank(200, 200, 14, 320),
    tall_coral(-120, 160, 18, 330 + sway / 4),
    tall_coral(40, 170, 22, 300),
    tall_coral(280, 150, 26, 20 + sway / 3),
    anemone(-200, 240, 30, 280),
    anemone(120, 250, 34, 40),
    seaweed(-360, 220, sway, 38, 130),
    seaweed(360, 230, 0 - sway, 42, 140),
    fish_school(sway, 48),
    bubbles(sway, 56),
  ])
}

fn water(sway: Int) -> List(Path) {
  [
    Path(ColorLine(Point(-480, -320), Point(480, -300), 200), 0, 10, 2),
    Path(ColorLine(Point(-480, -200), Point(480, -180), 195), 2, 12, 2),
    Path(ColorLine(Point(-480, -80), Point(480, -60), 190), 4, 14, 2),
    Path(Arc(Point(-100 + sway, -250), 50, 20, 160), 6, 16, 2),
    Path(Arc(Point(180 - sway / 2, -220), 40, 200, 340), 8, 18, 2),
  ]
}

fn sand_bed(t0: Int) -> List(Path) {
  [
    Path(ColorLine(Point(-480, 320), Point(480, 340), 45), t0, t0 + 12, 6),
    Path(ColorLine(Point(-480, 360), Point(480, 380), 40), t0 + 2, t0 + 14, 8),
    Path(Arc(Point(-150, 300), 80, 200, 340), t0 + 4, t0 + 16, 3),
    Path(Arc(Point(200, 310), 70, 200, 340), t0 + 6, t0 + 18, 3),
  ]
}

fn reef_bank(x: Int, y: Int, t0: Int, hue: Int) -> List(Path) {
  [
    Path(Arc(Point(x, y + 40), 70, 200, 340), t0, t0 + 12, 4),
    Path(Arc(Point(x - 40, y), 45, 180, 360), t0 + 2, t0 + 14, 3),
    Path(Arc(Point(x + 35, y - 10), 40, 180, 360), t0 + 4, t0 + 16, 3),
    Path(ColorLine(Point(x - 60, y + 50), Point(x + 60, y + 55), hue), t0 + 6, t0 + 14, 4),
  ]
}

fn tall_coral(x: Int, y: Int, t0: Int, hue: Int) -> List(Path) {
  list.flatten([
    [
      Path(Bone(Point(x, y + 100), Point(x, y - 20)), t0, t0 + 10, 5),
      Path(Bone(Point(x, y - 20), Point(x - 45, y - 90)), t0 + 4, t0 + 14, 4),
      Path(Bone(Point(x, y - 20), Point(x + 50, y - 85)), t0 + 6, t0 + 16, 4),
      Path(Bone(Point(x - 45, y - 90), Point(x - 70, y - 130)), t0 + 10, t0 + 20, 3),
      Path(Bone(Point(x + 50, y - 85), Point(x + 80, y - 125)), t0 + 12, t0 + 22, 3),
      Path(Bone(Point(x, y + 20), Point(x - 55, y - 40)), t0 + 8, t0 + 18, 3),
      Path(Bone(Point(x, y + 20), Point(x + 60, y - 35)), t0 + 8, t0 + 18, 3),
    ],
    tips(x, y, t0 + 16, hue),
  ])
}

fn tips(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(Arc(Point(x - 70, y - 130), 14, 0, 360), t, t + 8, 3),
    Path(Arc(Point(x + 80, y - 125), 14, 0, 360), t + 2, t + 10, 3),
    Path(Arc(Point(x - 45, y - 90), 12, 0, 360), t + 1, t + 9, 2),
    Path(Arc(Point(x + 50, y - 85), 12, 0, 360), t + 3, t + 11, 2),
    Path(ColorLine(Point(x - 70, y - 130), Point(x - 85, y - 150), hue), t + 4, t + 12, 2),
    Path(ColorLine(Point(x + 80, y - 125), Point(x + 95, y - 148), hue), t + 5, t + 13, 2),
  ]
}

fn anemone(x: Int, y: Int, t0: Int, hue: Int) -> List(Path) {
  [
    Path(Arc(Point(x, y), 28, 0, 360), t0, t0 + 8, 3),
    Path(ColorLine(Point(x, y), Point(x - 25, y - 70), hue), t0 + 2, t0 + 12, 2),
    Path(ColorLine(Point(x, y), Point(x - 8, y - 80), hue + 10), t0 + 3, t0 + 14, 2),
    Path(ColorLine(Point(x, y), Point(x + 10, y - 78), hue + 20), t0 + 4, t0 + 14, 2),
    Path(ColorLine(Point(x, y), Point(x + 28, y - 65), hue + 30), t0 + 5, t0 + 13, 2),
    Path(ColorLine(Point(x, y), Point(x + 5, y - 90), hue + 15), t0 + 6, t0 + 16, 2),
    Path(Arc(Point(x - 25, y - 70), 8, 0, 360), t0 + 10, t0 + 16, 2),
    Path(Arc(Point(x + 28, y - 65), 8, 0, 360), t0 + 11, t0 + 17, 2),
  ]
}

fn seaweed(x: Int, y: Int, sway: Int, t0: Int, hue: Int) -> List(Path) {
  [
    Path(ColorLine(Point(x, y + 80), Point(x + sway / 3, y - 20), hue), t0, t0 + 10, 4),
    Path(ColorLine(Point(x + sway / 3, y - 20), Point(x - sway / 2, y - 100), hue + 10), t0 + 4, t0 + 14, 3),
    Path(ColorLine(Point(x - sway / 2, y - 100), Point(x + sway / 2, y - 180), hue + 20), t0 + 8, t0 + 18, 3),
    Path(Arc(Point(x + sway / 2, y - 180), 16, 0, 280), t0 + 12, t0 + 22, 2),
    Path(ColorLine(Point(x + 20, y + 80), Point(x + 20 + sway / 4, y - 40), hue), t0 + 2, t0 + 12, 3),
    Path(ColorLine(Point(x + 20 + sway / 4, y - 40), Point(x + 10 - sway / 3, y - 140), hue + 15), t0 + 6, t0 + 16, 2),
  ]
}

fn fish_school(sway: Int, t0: Int) -> List(Path) {
  list.flatten([
    fish(-250 + sway, -40, t0, 50),
    fish(-180 + sway, -80, t0 + 4, 30),
    fish(150 - sway / 2, -60, t0 + 8, 200),
    fish(220 - sway / 2, -20, t0 + 10, 180),
    fish(50 + sway / 3, 40, t0 + 12, 15),
  ])
}

fn fish(x: Int, y: Int, t: Int, hue: Int) -> List(Path) {
  [
    Path(Arc(Point(x, y), 22, 0, 360), t, t + 8, 3),
    Path(ColorLine(Point(x + 20, y), Point(x + 42, y - 16), hue), t + 2, t + 8, 3),
    Path(ColorLine(Point(x + 20, y), Point(x + 42, y + 16), hue), t + 2, t + 8, 3),
    Path(ColorLine(Point(x + 42, y - 16), Point(x + 42, y + 16), hue), t + 4, t + 10, 2),
    Path(Arc(Point(x - 10, y - 4), 4, 0, 360), t + 6, t + 10, 2),
  ]
}

fn bubbles(sway: Int, t0: Int) -> List(Path) {
  [
    Path(Arc(Point(-300 + sway / 2, 100), 8, 0, 360), t0, t0 + 8, 2),
    Path(Arc(Point(-280 + sway / 2, 40), 6, 0, 360), t0 + 2, t0 + 10, 2),
    Path(Arc(Point(-260 + sway / 2, -30), 10, 0, 360), t0 + 4, t0 + 12, 2),
    Path(Arc(Point(300 - sway / 3, 80), 7, 0, 360), t0 + 3, t0 + 11, 2),
    Path(Arc(Point(320 - sway / 3, 10), 9, 0, 360), t0 + 5, t0 + 13, 2),
    Path(Arc(Point(100, -100), 5, 0, 360), t0 + 6, t0 + 14, 2),
    Path(Arc(Point(-50 + sway / 4, -150), 7, 0, 360), t0 + 8, t0 + 16, 2),
  ]
}
",
  ),
]
