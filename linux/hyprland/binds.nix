{ lib, globalModifier }:

let
  bind = combo: dispatcher: {
    _args = [
      combo
      (lib.generators.mkLuaInline dispatcher)
    ];
  };
in
[
  (bind "${globalModifier} + C" "hl.dsp.window.close()")
  (bind "${globalModifier} + V" ''hl.dsp.window.float({ action = "toggle" })'')

  (bind "${globalModifier} + equal" "hl.dsp.window.resize({ x = 100, y = 0, relative = true })")
  (bind "${globalModifier} + minus" "hl.dsp.window.resize({ x = -100, y = 0, relative = true })")

  (bind "${globalModifier} + ALT + H" ''hl.dsp.window.move({ direction = "left" })'')
  (bind "${globalModifier} + ALT + L" ''hl.dsp.window.move({ direction = "right" })'')
  (bind "${globalModifier} + ALT + K" ''hl.dsp.window.move({ workspace = "-1" })'')
  (bind "${globalModifier} + ALT + J" ''hl.dsp.window.move({ workspace = "+1" })'')

  (bind "${globalModifier} + H" ''hl.dsp.focus({ direction = "left" })'')
  (bind "${globalModifier} + L" ''hl.dsp.focus({ direction = "right" })'')
  (bind "${globalModifier} + K" ''hl.dsp.focus({ direction = "up" })'')
  (bind "${globalModifier} + J" ''hl.dsp.focus({ direction = "down" })'')

  (bind "${globalModifier} + 1" "hl.dsp.focus({ workspace = 1 })")
  (bind "${globalModifier} + 2" "hl.dsp.focus({ workspace = 2 })")
  (bind "${globalModifier} + 3" "hl.dsp.focus({ workspace = 3 })")
  (bind "${globalModifier} + 4" "hl.dsp.focus({ workspace = 4 })")
  (bind "${globalModifier} + 5" "hl.dsp.focus({ workspace = 5 })")
  (bind "${globalModifier} + 6" "hl.dsp.focus({ workspace = 6 })")
  (bind "${globalModifier} + 7" "hl.dsp.focus({ workspace = 7 })")
  (bind "${globalModifier} + 8" "hl.dsp.focus({ workspace = 8 })")
  (bind "${globalModifier} + 9" "hl.dsp.focus({ workspace = 9 })")
]
