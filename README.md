# BigText

An ad-free giant text display web application built as a modular `cl-lite` Gendl / Prompt Lab application.

## Features

- **Instant Full-Viewport Auto-Fit Canvas**: Direct-editable centered text that smoothly binary-searches the largest crisp font size above the bottom toolbar and above mobile virtual keyboards (`visualViewport` + `ResizeObserver`).
- **Clean Bottom Toolbar (Zero Ads, Zero Paywalls)**:
  - **Settings** (Voice & Tone launcher, *Clear text after speech*, 180° flip, *Auto-open keyboard after Clear*, Share link, and pure client-side **QR Code** generator).
  - **Themes** (all 23 themes unlocked and free across **Classics**, **Colorful**, **Retro**, **Seasons**, **Digital**, and **Authentics**, with zero external fonts or image fetches).
  - **Clear** (instant clear with a 4-second **Undo** toast and automatic Recent History capture).
  - **Speak + Voice & Tone Picker** (reliable Web Speech API text-to-speech with utterance keepalive, generation guards, system-default fallback before `voiceschanged`, optional clear-after-speech, 6 tone presets — *Natural*, *Warm / Deep*, *Bright / Crisp*, *Calm / Slow*, *Announce / Clear*, *Lively / Expressive* — manual pitch/speed sliders, optional Web Audio attention chime, and grouped voice selection that prefers on-device voices in the browser's language while labeling online voices clearly).
  - **Saved Phrases & Recent History** (save frequent messages in one tap; recall saved or recent phrases strictly from on-device `localStorage`).
  - **Fullscreen Signboard Display Mode** (Screen Wake Lock where the browser grants it, with a pill that says *"Screen stays on"* only once the lock is held and says so when it is unavailable or refused, tap-to-hide controls, high-contrast invert boost, attention flash, 180° table-flip, and 3-way **Fit / `<<` Scroll Left / `^^` Scroll Up** mode switch with tap-again speed cycling).
- **Private**: What you type and save is kept in the browser's `localStorage`; BigText sends none of it anywhere. Speech is the one exception you can choose: a voice whose `localService` is false (Chrome's "Google ..." voices, for one) sends the spoken text to its provider, so when the browser lists its voices BigText speaks only with an on-device one unless you pick an online one, which the voice list labels. A browser that reports no voice list at all leaves BigText nothing to choose from: Speak then uses the device's default voice, and BigText cannot tell whether that voice is on-device. Zero ads, zero analytics, zero external asset requests.
- **No service worker**: a deployed page lives at an address minted per visit, which a worker cannot keep for offline use, so BigText registers none and needs a connection to open.

## Layout

- `source/` — Modular `cl-lite` sources ordered by `source/file-ordering.sexp`:
  - `package.lisp`, `themes.lisp`, `page.lisp`, `app.lisp`
- `*.sexp` & `bigtext.asd` — `cl-lite` metadata and generated ASDF system definition.
- `build/handover.lisp` — Assembles the single Prompt Lab deployable model file (`bigtext-build:write-handover`).
- `admit.lisp` — Cold-compile Prompt Lab admission checker (`bigtext-admit:check`).
- `load.lisp` — Loads via `(gdl:cl-lite here)` and publishes `/bigtext`.
- `ci/cold-load.lisp` — Cold-image ASDF load, HTTP smoke test, handover admission, and automated test runner.
- `tests.lisp` — Automated test suite (`bigtext-tests:run-all`).

## Usage

In a Gendl image with the Prompt Lab (`:prompt-lab`) loaded, and `<dir>/`
standing for this checkout's directory:

### Load and Publish Locally

```lisp
(load "<dir>/load.lisp")   ; then open http://localhost:9080/bigtext
```

### Regenerate `bigtext.asd` from `.sexp` Metadata

```lisp
(gdl:cl-lite "<dir>/" :create-asd-file? t)
```

### Build and Check Prompt Lab Handover Admission

```lisp
(load "<dir>/build/handover.lisp")
(bigtext-build:write-handover "/tmp/bigtext-handover.lisp")
(load "<dir>/admit.lisp")
(bigtext-admit:check "/tmp/bigtext-handover.lisp")
;; => (:ADMITTED T :WARNINGS NIL)
```

### Run the Automated Test Suite

```lisp
(load "<dir>/tests.lisp")
(bigtext-tests:run-all)
```

### Run the CI Gate Locally

`ci/cold-load.lisp` is what the `cold-load` job runs: on a fresh
`genworks/gendl:devo-ccl` container, with `BIGTEXT_DIR`, `DEMOS_DIR` and
`MONOCLE_DIR` naming checkouts of this repository, `genworks/demos` and
`clo/monocle` at the refs `.gitlab-ci.yml` pins, run
`./gdl/program/gdl-ccl -n -b --load <dir>/ci/cold-load.lisp` from `/opt/gendl`.
Any warning or failed test fails it.

## License

AGPL-3.0-or-later.
