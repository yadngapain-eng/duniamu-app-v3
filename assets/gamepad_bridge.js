// assets/gamepad_bridge.js
// Polling Gamepad API di dalam halaman game. Maps buttons to keyboard events.
(function () {
  if (window.__duniamuGamepad) {
    console.log('[Duniamu Gamepad] already injected');
    return;
  }

  // Standard Gamepad API button index -> keyboard key
  var buttonMap = {
    0:  'Space',       // A / Cross
    1:  'Escape',      // B / Circle
    2:  'KeyX',        // X / Square
    3:  'KeyY',        // Y / Triangle
    4:  'KeyQ',        // LB
    5:  'KeyE',        // RB
    12: 'ArrowUp',
    13: 'ArrowDown',
    14: 'ArrowLeft',
    15: 'ArrowRight',
    16: 'KeyH'         // Home
  };

  var state = {};

  function fire(type, key) {
    var opts = { key: key, code: key, bubbles: true, cancelable: true, view: window };
    document.dispatchEvent(new KeyboardEvent(type, opts));
    var canvas = document.querySelector('canvas');
    if (canvas) {
      try { canvas.dispatchEvent(new KeyboardEvent(type, opts)); } catch (e) {}
    }
  }

  function poll() {
    var pads = navigator.getGamepads ? navigator.getGamepads() : [];
    for (var p = 0; p < pads.length; p++) {
      var pad = pads[p];
      if (!pad) continue;
      for (var i = 0; i < pad.buttons.length; i++) {
        var key = buttonMap[i];
        if (!key) continue;
        var pressed = pad.buttons[i].pressed || pad.buttons[i].value > 0.5;
        if (pressed && !state[i]) {
          state[i] = true;
          fire('keydown', key);
        } else if (!pressed && state[i]) {
          state[i] = false;
          fire('keyup', key);
        }
      }
    }
    requestAnimationFrame(poll);
  }

  window.__duniamuGamepad = {
    start:   function ()  { requestAnimationFrame(poll); },
    press:   function (k) { fire('keydown', k); },
    release: function (k) { fire('keyup', k); }
  };

  window.__duniamuGamepad.start();
  console.log('[Duniamu Gamepad] active');
})();
