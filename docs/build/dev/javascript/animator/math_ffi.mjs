// Small trig helpers for Arc / kaleidoscope geometry in Gleam.

export function sin_deg(degrees) {
  return Math.sin((degrees * Math.PI) / 180);
}

export function cos_deg(degrees) {
  return Math.cos((degrees * Math.PI) / 180);
}
