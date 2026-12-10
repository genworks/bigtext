;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; source/page.lisp -- Inline SVG icons, CSS stylesheet, HTML shell, and Parenscript client logic.
;;; BigText in Gendl.  The deployable single file is built from source/ in
;;; file-ordering.sexp order by build/handover.lisp.

(in-package :bigtext)

(defparameter *bt-ps-pretty* nil)

(defun bt-ps (form)
  (let ((ps:*ps-print-pretty* *bt-ps-pretty*))
    (ps:ps* form)))

;;; ---------------- Inline SVG Icons (Zero External Assets) ----------------

(defparameter *bt-svg-settings*
  "<svg viewBox='0 0 24 24' width='25' height='25' fill='currentColor' aria-hidden='true'><path d='M19.14 12.94c.04-.31.06-.63.06-.94s-.02-.63-.06-.94l2.03-1.58a.5.5 0 0 0 .12-.64l-1.92-3.32a.5.5 0 0 0-.6-.22l-2.39.96a7.1 7.1 0 0 0-1.63-.94l-.36-2.54a.49.49 0 0 0-.49-.42h-3.84a.49.49 0 0 0-.49.42l-.36 2.54c-.58.23-1.12.55-1.63.94l-2.39-.96a.5.5 0 0 0-.6.22L2.71 8.84a.5.5 0 0 0 .12.64l2.03 1.58c-.04.31-.06.63-.06.94s.02.63.06.94l-2.03 1.58a.5.5 0 0 0-.12.64l1.92 3.32c.13.22.4.3.6.22l2.39-.96c.51.39 1.05.71 1.63.94l.36 2.54c.04.24.25.42.49.42h3.84c.24 0 .45-.18.49-.42l.36-2.54c.58-.23 1.12-.55 1.63-.94l2.39.96c.22.08.47 0 .6-.22l1.92-3.32a.5.5 0 0 0-.12-.64l-2.03-1.58zM12 15.5A3.5 3.5 0 1 1 12 8.5a3.5 3.5 0 0 1 0 7z'/></svg>")

(defparameter *bt-svg-palette*
  "<svg viewBox='0 0 24 24' width='25' height='25' fill='currentColor' aria-hidden='true'><path d='M12 3a9 9 0 0 0 0 18c1.1 0 2-.9 2-2 0-.52-.2-1-.53-1.35-.32-.35-.5-.8-.5-1.3 0-1.1.9-2 2-2h2.36C19.9 14.35 22 12.25 22 9.65 22 5.95 17.52 3 12 3zm-5.5 9a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3-4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm5 0a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3zm3 4a1.5 1.5 0 1 1 0-3 1.5 1.5 0 0 1 0 3z'/></svg>")

(defparameter *bt-svg-trash*
  "<svg viewBox='0 0 24 24' width='24' height='24' fill='currentColor' aria-hidden='true'><path d='M6 19a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z'/></svg>")

(defparameter *bt-svg-speaker*
  "<svg viewBox='0 0 24 24' width='25' height='25' fill='currentColor' aria-hidden='true'><path d='M3 9v6h4l5 5V4L7 9H3zm13.5 3c0-1.77-1.02-3.29-2.5-4.03v8.05c1.48-.73 2.5-2.25 2.5-4.02zM14 3.23v2.06c2.89.86 5 3.54 5 6.71s-2.11 5.85-5 6.71v2.06c4.01-.91 7-4.49 7-8.77s-2.99-7.86-7-8.77z'/></svg>")

(defparameter *bt-svg-save*
  "<svg viewBox='0 0 24 24' width='24' height='24' fill='currentColor' aria-hidden='true'><path d='M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z'/></svg>")

(defparameter *bt-svg-signboard*
  "<svg viewBox='0 0 24 24' width='24' height='24' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><circle cx='12' cy='4' r='1.2' fill='currentColor' stroke='none'/><path d='M12 5L7.5 9.5M12 5l4.5 4.5'/><rect x='4' y='9.5' width='16' height='10.5' rx='1.8' fill='currentColor'/><path d='M7.5 13h9M7.5 16.2h6' stroke='#19539e' stroke-width='1.8'/></svg>")

(defparameter *bt-svg-back*
  "<svg viewBox='0 0 24 24' width='22' height='22' fill='none' stroke='currentColor' stroke-width='2.4' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><path d='M19 12H5M12 19l-7-7 7-7'/></svg>")

(defparameter *bt-svg-contrast*
  "<svg viewBox='0 0 24 24' width='22' height='22' fill='none' stroke='currentColor' stroke-width='1.9' stroke-linejoin='round' aria-hidden='true'><polygon points='12,2.5 14.8,5.2 18.8,5.2 18.8,9.2 21.5,12 18.8,14.8 18.8,18.8 14.8,18.8 12,21.5 9.2,18.8 5.2,18.8 5.2,14.8 2.5,12 5.2,9.2 5.2,5.2 9.2,5.2'/><circle cx='12' cy='12' r='3.6'/></svg>")

(defparameter *bt-svg-flash*
  "<svg viewBox='0 0 24 24' width='22' height='22' fill='none' stroke='currentColor' stroke-width='2.1' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><polygon points='13 2 4 14 11.5 14 10.5 22 20 10 12.5 10 13 2'/></svg>")

(defparameter *bt-svg-flip*
  "<svg viewBox='0 0 24 24' width='20' height='20' fill='none' stroke='currentColor' stroke-width='2.1' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><path d='M17 2l4 4-4 4'/><path d='M3 11V9a4 4 0 0 1 4-4h14'/><path d='M7 22l-4-4 4-4'/><path d='M21 13v2a4 4 0 0 1-4 4H3'/></svg>")

(defparameter *bt-svg-fit*
  "<svg viewBox='0 0 24 24' width='22' height='22' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><rect x='3' y='5' width='18' height='14' rx='2'/><path d='M7 11V9h2M17 13v2h-2'/></svg>")

(defparameter *bt-svg-scroll-left*
  "<svg viewBox='0 0 24 24' width='21' height='21' fill='none' stroke='currentColor' stroke-width='2.3' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><path d='M11 17l-5-5 5-5M18 17l-5-5 5-5'/></svg>")

(defparameter *bt-svg-scroll-up*
  "<svg viewBox='0 0 24 24' width='21' height='21' fill='none' stroke='currentColor' stroke-width='2.3' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><path d='M17 11l-5-5-5 5M17 18l-5-5-5 5'/></svg>")

(defparameter *bt-svg-link*
  "<svg viewBox='0 0 24 24' width='19' height='19' fill='none' stroke='currentColor' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><path d='M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71'/><path d='M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71'/></svg>")

(defparameter *bt-svg-qr*
  "<svg viewBox='0 0 24 24' width='19' height='19' fill='currentColor' aria-hidden='true'><path d='M3 3h7v7H3V3zm2 2v3h3V5H5zm9-2h7v7h-7V3zm2 2v3h3V5h-3zM3 14h7v7H3v-7zm2 2v3h3v-3H5zm11-2h2v2h-2v-2zm3 0h2v2h-2v-2zm-5 3h2v2h-2v-2zm3 0h4v4h-2v-2h-2v-2zm-3 3h2v1h-2v-1z'/></svg>")

(defparameter *bt-svg-info*
  "<svg viewBox='0 0 24 24' width='18' height='18' fill='none' stroke='currentColor' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><circle cx='12' cy='12' r='10'/><path d='M12 16v-4M12 8h.01'/></svg>")

(defparameter *bt-svg-share*
  "<svg viewBox='0 0 24 24' width='20' height='20' fill='none' stroke='currentColor' stroke-width='2.1' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><circle cx='18' cy='5' r='3'/><circle cx='6' cy='12' r='3'/><circle cx='18' cy='19' r='3'/><path d='M8.59 13.51l6.83 3.98M15.41 6.51l-6.82 3.98'/></svg>")

(defparameter *bt-svg-close*
  "<svg viewBox='0 0 24 24' width='20' height='20' fill='none' stroke='currentColor' stroke-width='2.3' stroke-linecap='round' stroke-linejoin='round' aria-hidden='true'><path d='M18 6L6 18M6 6l12 12'/></svg>")

(defparameter *bt-svg-voice-tune*
  "<svg viewBox='0 0 24 24' width='20' height='20' fill='none' stroke='currentColor' stroke-width='2.1' stroke-linecap='round' aria-hidden='true'><path d='M4 14v-4M8 17V7M12 20V4M16 17V7M20 14v-4'/></svg>")

(defparameter *bt-svg-favicon-data-uri*
  "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='14' fill='%2319539e'/%3E%3Crect x='2' y='2' width='60' height='60' rx='12' fill='none' stroke='%232b6cb8' stroke-width='2'/%3E%3Cpath fill='%23ffffff' fill-rule='evenodd' d='M9 14L22 14C27.5 14 30 17 30 22.5C30 26.5 28 29 25.5 30.5C28.5 32 31 35 31 40C31 46 28 50 22 50L9 50ZM15.5 20L15.5 28L21 28C23 28 24 26.5 24 24C24 21.5 23 20 21 20ZM15.5 34L15.5 44L21.5 44C23.8 44 25 42.3 25 39C25 35.8 23.8 34 21.5 34Z'/%3E%3Cpath fill='%23ffffff' d='M33 14L55 14L55 20.5L47.2 20.5L47.2 50L40.8 50L40.8 20.5L33 20.5Z'/%3E%3C/svg%3E")

;;; ---------------- CSS Stylesheet ----------------

(defparameter *bt-base-css*
  "
html,body{margin:0;padding:0;width:100%;height:100%;overflow:hidden;background:#ffffff;-webkit-text-size-adjust:100%;touch-action:manipulation}
#demo-busy-overlay{display:none !important}
#bt-root,#bt-root *{box-sizing:border-box}
#bt-root{position:fixed;left:0;top:0;width:100%;height:100%;display:flex;flex-direction:column;background:var(--bt-bg,#ffffff);color:var(--bt-fg,#000000);font-family:system-ui,-apple-system,'Segoe UI',Roboto,sans-serif;overflow:hidden;transition:background .18s ease}

/* Main Editor Canvas */
#bt-stage{position:relative;flex:1 1 auto;min-height:0;width:100%;display:flex;align-items:center;justify-content:center;padding:10px max(6px,env(safe-area-inset-right,0px)) 10px max(6px,env(safe-area-inset-left,0px));overflow:hidden;cursor:text}
#bt-input{position:relative;z-index:2;width:100%;max-height:100%;background:transparent;border:none;outline:none;resize:none;margin:0;padding:0;text-align:center;overflow:hidden;color:var(--bt-fg,#000000);caret-color:var(--bt-caret,#19539e);font-family:var(--bt-font,system-ui,sans-serif);font-weight:var(--bt-weight,800);letter-spacing:var(--bt-tracking,-0.02em);text-shadow:var(--bt-shadow,none);line-height:1.08;font-size:64px;white-space:pre-wrap;overflow-wrap:normal;word-break:normal}
#bt-input.bt-wrap-any{overflow-wrap:anywhere}
#bt-input::placeholder{color:var(--bt-fg,#000000);opacity:.30;text-shadow:none}
#bt-mirror{position:fixed;left:-99999px;top:-99999px;visibility:hidden;pointer-events:none;white-space:pre-wrap;overflow-wrap:normal;word-break:normal;text-align:center;line-height:1.08;margin:0;padding:0;box-sizing:border-box}

/* LED & Pixel Texture Overlays */
.bt-overlay{position:absolute;inset:0;pointer-events:none;z-index:3;display:none}
#bt-root[data-overlay='led'] .bt-overlay{display:block;background-image:radial-gradient(circle,transparent 38%,rgba(0,0,0,0.68) 60%);background-size:6px 6px}
#bt-root[data-overlay='pixel'] .bt-overlay{display:block;background-image:linear-gradient(rgba(0,0,0,0.22) 1px,transparent 1px),linear-gradient(90deg,rgba(0,0,0,0.22) 1px,transparent 1px);background-size:4px 4px}
#bt-root[data-overlay='pixel-light'] .bt-overlay{display:block;background-image:linear-gradient(rgba(27,42,6,0.09) 1px,transparent 1px),linear-gradient(90deg,rgba(27,42,6,0.09) 1px,transparent 1px);background-size:4px 4px}

/* Bottom Toolbar */
#bt-toolbar{position:relative;z-index:10;flex:0 0 auto;width:100%;display:flex;align-items:center;justify-content:space-around;gap:4px;padding:8px 8px calc(10px + env(safe-area-inset-bottom,0px));background:var(--bt-bar-bg,rgba(255,255,255,0.96));border-top:1px solid var(--bt-bar-border,rgba(0,0,0,0.06))}
.bt-tbtn{appearance:none;border:none;background:transparent;color:var(--bt-bar-fg,#19539e);min-width:44px;width:46px;height:46px;border-radius:14px;display:inline-flex;align-items:center;justify-content:center;cursor:pointer;padding:0;transition:transform .1s ease,background .15s ease,opacity .15s ease;-webkit-tap-highlight-color:transparent}
@media(min-width:480px){.bt-tbtn{width:48px;height:48px}}
.bt-tbtn:hover{background:rgba(127,127,127,0.12)}
.bt-tbtn:active{transform:scale(0.91)}
.bt-tbtn:focus-visible,.bt-vpill:focus-visible{outline:2.5px solid #2563eb;outline-offset:2px}
.bt-tbtn.bt-speaking{background:rgba(25,83,158,0.16);animation:bt-pulse 1.1s ease-in-out infinite}
@keyframes bt-pulse{0%,100%{transform:scale(1)}50%{transform:scale(1.09)}}
.bt-speak-group{display:inline-flex;align-items:center;gap:4px}
.bt-vpill{appearance:none;border:1px solid rgba(127,127,127,0.22);background:rgba(127,127,127,0.08);color:var(--bt-bar-fg,#19539e);min-width:44px;height:44px;padding:0 10px;border-radius:999px;display:inline-flex;align-items:center;justify-content:center;gap:6px;font-size:13px;font-weight:700;font-family:inherit;cursor:pointer;white-space:nowrap;transition:transform .1s ease,background .15s ease,border-color .15s ease;-webkit-tap-highlight-color:transparent}
.bt-vpill:hover{background:rgba(127,127,127,0.16)}
.bt-vpill:active{transform:scale(0.94)}
#bt-voice-pill-label{display:none}
@media(min-width:480px){#bt-voice-pill-label{display:inline}}
#bt-btn-display{width:48px;height:48px;border-radius:999px;background:#19539e;color:#ffffff;box-shadow:0 3px 12px rgba(25,83,158,0.34)}
@media(min-width:480px){#bt-btn-display{width:50px;height:50px}}
#bt-root[data-dark='true'] #bt-btn-display{background:#2563eb;box-shadow:0 3px 14px rgba(37,99,235,0.45)}
#bt-btn-display:hover{filter:brightness(1.08)}

/* Floating Toast (Undo / Copied / Status) */
#bt-toast{position:fixed;left:50%;bottom:84px;transform:translateX(-50%) translateY(14px);z-index:60;display:inline-flex;align-items:center;gap:12px;background:#18181b;color:#ffffff;padding:10px 18px;border-radius:999px;font-size:14px;font-weight:600;box-shadow:0 8px 24px rgba(0,0,0,0.28);opacity:0;pointer-events:none;transition:opacity .2s ease,transform .2s ease;max-width:calc(100vw - 32px);white-space:nowrap}
#bt-toast.bt-show{opacity:1;transform:translateX(-50%) translateY(0);pointer-events:auto}
#bt-toast-action{appearance:none;border:none;background:rgba(255,255,255,0.18);color:#93c5fd;font-weight:700;font-size:13.5px;padding:4px 12px;border-radius:999px;cursor:pointer}
#bt-toast-action:hover{background:rgba(255,255,255,0.28)}

/* Fullscreen Signboard Display Mode */
#bt-display{position:fixed;inset:0;z-index:40;display:none;flex-direction:column;background:var(--bt-bg,#ffffff);color:var(--bt-fg,#000000);overflow:hidden;user-select:none;-webkit-user-select:none}
#bt-display.bt-open{display:flex}
#bt-display.bt-boost{background:#000000 !important;color:#ffffff !important}
#bt-root[data-dark='true'] #bt-display.bt-boost{background:#ffffff !important;color:#000000 !important}
#bt-display.bt-boost .bt-overlay{display:none !important}
#bt-display.bt-boost #bt-display-text,#bt-display.bt-boost #bt-marquee-text{color:inherit !important;text-shadow:none !important}
#bt-display.bt-flashing{animation:bt-flash .65s steps(2,jump-none) infinite}
@keyframes bt-flash{0%{filter:none}100%{filter:invert(1)}}

#bt-display-toast{position:fixed;left:50%;top:max(18px,env(safe-area-inset-top,18px));transform:translateX(-50%);z-index:48;background:rgba(12,12,14,0.92);color:#ffffff;padding:9px 18px;border-radius:999px;font-size:13.5px;font-weight:600;letter-spacing:.01em;box-shadow:0 4px 16px rgba(0,0,0,0.28);pointer-events:none;opacity:0;transition:opacity .28s ease;white-space:nowrap;max-width:calc(100vw - 24px);overflow:hidden;text-overflow:ellipsis}
#bt-display-toast.bt-show{opacity:1}

#bt-display-stage{position:relative;z-index:2;flex:1 1 auto;width:100%;height:100%;display:flex;align-items:center;justify-content:center;padding:56px max(6px,env(safe-area-inset-right,0px)) 76px max(6px,env(safe-area-inset-left,0px));overflow:hidden;cursor:pointer}
#bt-display-stage.bt-flipped{transform:rotate(180deg)}
#bt-display-text{width:100%;text-align:center;color:var(--bt-fg,#000000);font-family:var(--bt-font,system-ui,sans-serif);font-weight:var(--bt-weight,800);letter-spacing:var(--bt-tracking,-0.02em);text-shadow:var(--bt-shadow,none);line-height:1.08;white-space:pre-wrap;overflow-wrap:normal;word-break:normal}
#bt-display-text.bt-wrap-any{overflow-wrap:anywhere}
#bt-marquee-wrap{position:absolute;inset:0;display:none;align-items:center;overflow:hidden;pointer-events:none}
#bt-marquee-text{position:absolute;color:var(--bt-fg,#000000);font-family:var(--bt-font,system-ui,sans-serif);font-weight:var(--bt-weight,800);letter-spacing:var(--bt-tracking,-0.02em);text-shadow:var(--bt-shadow,none);line-height:1.08;will-change:transform}
#bt-display[data-mode='scroll-left'] #bt-display-text,#bt-display[data-mode='scroll-up'] #bt-display-text{display:none}
#bt-display[data-mode='scroll-left'] #bt-marquee-wrap,#bt-display[data-mode='scroll-up'] #bt-marquee-wrap{display:flex}
#bt-display[data-mode='scroll-left'] #bt-marquee-text{white-space:nowrap;top:50%;left:0}
#bt-display[data-mode='scroll-up'] #bt-marquee-text{white-space:pre-wrap;overflow-wrap:break-word;text-align:center;width:calc(100% - 12px);left:6px;top:0}

/* Display Mode Bottom Control Dock */
#bt-display-dock{position:fixed;left:0;right:0;bottom:max(18px,env(safe-area-inset-bottom,18px));z-index:46;display:flex;align-items:center;justify-content:center;gap:12px;padding:0 14px;transition:opacity .24s ease,transform .24s ease}
#bt-display.bt-controls-hidden #bt-display-dock{opacity:0;transform:translateY(22px);pointer-events:none}
.bt-dbtn{appearance:none;border:none;width:46px;height:44px;border-radius:10px;background:rgba(122,124,130,0.88);color:#ffffff;display:inline-flex;align-items:center;justify-content:center;cursor:pointer;padding:0;box-shadow:0 3px 10px rgba(0,0,0,0.22);transition:background .15s ease,transform .1s ease;-webkit-tap-highlight-color:transparent}
.bt-dbtn:active{transform:scale(0.92)}
.bt-dbtn.bt-active{background:#1558b0}
#bt-disp-modes{display:inline-flex;align-items:center;border-radius:10px;overflow:hidden;background:rgba(122,124,130,0.88);box-shadow:0 3px 10px rgba(0,0,0,0.22)}
.bt-mbtn{appearance:none;border:none;width:46px;height:44px;background:transparent;color:#ffffff;display:inline-flex;align-items:center;justify-content:center;cursor:pointer;padding:0;transition:background .15s ease;-webkit-tap-highlight-color:transparent}
.bt-mbtn.bt-active{background:#1558b0}

/* Bottom Sheets & Backdrop */
.bt-backdrop{position:fixed;inset:0;z-index:50;background:rgba(0,0,0,0.44);display:none;align-items:flex-end;justify-content:center;padding:0}
.bt-backdrop.bt-open{display:flex}
.bt-sheet{width:100%;max-width:560px;max-height:84vh;background:#ffffff;color:#111827;border-radius:22px 22px 0 0;box-shadow:0 -8px 34px rgba(0,0,0,0.22);display:flex;flex-direction:column;overflow:hidden;animation:bt-slide-up .2s ease-out}
@keyframes bt-slide-up{from{transform:translateY(34px);opacity:.6}to{transform:translateY(0);opacity:1}}
.bt-sheet-head{position:relative;flex:0 0 auto;display:flex;align-items:center;justify-content:center;padding:14px 48px 12px;border-bottom:1px solid #f1f5f9}
.bt-sheet-handle{position:absolute;top:6px;left:50%;transform:translateX(-50%);width:36px;height:4px;border-radius:999px;background:#d1d5db}
.bt-sheet-title{margin:8px 0 0;font-size:18px;font-weight:700;color:#111827}
.bt-sheet-close{position:absolute;right:10px;top:10px;appearance:none;border:none;background:#f3f4f6;color:#374151;width:44px;height:44px;border-radius:999px;display:inline-flex;align-items:center;justify-content:center;cursor:pointer}
.bt-sheet-close:hover{background:#e5e7eb}
.bt-sheet-body{flex:1 1 auto;overflow-y:auto;overflow-x:hidden;padding:14px 18px calc(22px + env(safe-area-inset-bottom,0px));-webkit-overflow-scrolling:touch}

/* Themes Sheet Grid */
.bt-cat{margin-bottom:20px}
.bt-cat:last-child{margin-bottom:4px}
.bt-cat-title{font-size:16px;font-weight:700;color:#111827;margin:0 0 10px;display:flex;align-items:center;gap:6px}
.bt-tgrid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:11px}
@media(min-width:520px){.bt-tgrid{grid-template-columns:repeat(3,minmax(0,1fr))}}
.bt-tcard{position:relative;appearance:none;width:100%;height:76px;border-radius:14px;border:1.5px solid rgba(0,0,0,0.14);background:var(--bt-bg,#fff);color:var(--bt-fg,#000);font-family:var(--bt-font,system-ui,sans-serif);font-weight:var(--bt-weight,800);letter-spacing:var(--bt-tracking,0);text-shadow:var(--bt-shadow,none);font-size:16px;display:flex;align-items:center;justify-content:center;padding:6px 10px;cursor:pointer;overflow:hidden;text-align:center;transition:transform .1s ease,box-shadow .15s ease,border-color .15s ease}
.bt-tcard:active{transform:scale(0.97)}
.bt-tcard.bt-selected{border:3px solid #19539e;box-shadow:0 0 0 2px rgba(25,83,158,0.22)}
.bt-tcard-label{position:relative;z-index:2;line-height:1.15}
.bt-tcard[data-overlay='led']::after{content:'';position:absolute;inset:0;pointer-events:none;background-image:radial-gradient(circle,transparent 35%,rgba(0,0,0,0.62) 62%);background-size:4px 4px}
.bt-tcard[data-overlay='pixel']::after{content:'';position:absolute;inset:0;pointer-events:none;background-image:linear-gradient(rgba(0,0,0,0.2) 1px,transparent 1px),linear-gradient(90deg,rgba(0,0,0,0.2) 1px,transparent 1px);background-size:3px 3px}

/* Settings Sheet */
.bt-srow{display:flex;align-items:center;justify-content:space-between;gap:14px;padding:13px 0;border-bottom:1px solid #f1f5f9}
.bt-srow:last-of-type{border-bottom:none}
.bt-srow-col{display:flex;flex-direction:column;gap:8px;padding:13px 0;border-bottom:1px solid #f1f5f9}
.bt-slabel{font-size:15.5px;font-weight:600;color:#111827;display:flex;align-items:center;gap:10px}
.bt-slabel svg{color:#1f2937;flex-shrink:0}
.bt-sdesc{font-size:13px;color:#6b7280;line-height:1.4;margin:2px 0 0}
.bt-select{width:100%;min-height:44px;padding:10px 12px;border-radius:10px;border:1px solid #d1d5db;background:#f9fafb;color:#111827;font-size:16px;font-family:inherit}
.bt-rate-row{display:flex;align-items:center;gap:10px;min-height:44px;font-size:14px;color:#374151}
.bt-rate-lbl{min-width:46px;font-weight:600;color:#111827}
.bt-rate-val{min-width:46px;text-align:right;font-variant-numeric:tabular-nums;font-weight:700;color:#19539e}
.bt-rate-row input[type=range]{flex:1;height:44px;margin:0;accent-color:#19539e;cursor:pointer}
.bt-chip-btn{appearance:none;border:1px solid #d1d5db;background:#ffffff;color:#19539e;min-height:44px;font-size:14px;font-weight:600;padding:8px 16px;border-radius:12px;cursor:pointer;display:inline-flex;align-items:center;justify-content:center}
.bt-chip-btn:hover{background:#eff6ff;border-color:#93c5fd}
.bt-tone-head{display:flex;align-items:center;justify-content:space-between;gap:10px}
.bt-tone-badge{font-size:12.5px;font-weight:700;color:#19539e;background:#eff6ff;border:1px solid #dbeafe;padding:3px 10px;border-radius:999px}
.bt-tone-badge.bt-custom{color:#4b5563;background:#f3f4f6;border-color:#e5e7eb}
.bt-tone-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}
@media(min-width:520px){.bt-tone-grid{grid-template-columns:repeat(3,minmax(0,1fr))}}
.bt-tone-btn{appearance:none;min-height:44px;padding:6px 10px;border-radius:12px;border:1.5px solid #e5e7eb;background:#f9fafb;color:#111827;font-family:inherit;font-size:13.5px;font-weight:600;display:flex;flex-direction:column;align-items:flex-start;justify-content:center;gap:1px;text-align:left;cursor:pointer;transition:border-color .15s ease,background .15s ease,transform .1s ease}
.bt-tone-btn:hover{background:#f3f4f6;border-color:#cbd5e1}
.bt-tone-btn:active{transform:scale(0.97)}
.bt-tone-btn.bt-selected{border-color:#19539e;background:#eff6ff;color:#19539e;box-shadow:0 0 0 1px rgba(25,83,158,0.18)}
.bt-tone-sub{font-size:11.5px;font-weight:500;color:#6b7280}
.bt-tone-btn.bt-selected .bt-tone-sub{color:#2563eb}
.bt-online-btn{appearance:none;width:100%;min-height:44px;padding:10px 14px;border-radius:12px;border:1px solid #93c5fd;background:#eff6ff;color:#19539e;font-family:inherit;font-size:14.5px;font-weight:700;cursor:pointer;text-align:center}
.bt-online-btn:hover{background:#dbeafe}
#bt-sheet-voice .bt-srow-col,#bt-sheet-voice .bt-srow{padding:10px 0}
.bt-voice-actions{display:flex;gap:10px;padding-top:8px}
.bt-voice-actions .bt-primary-btn{margin-bottom:0;min-height:44px;flex:1}
.bt-voice-actions .bt-chip-btn{flex:1}
.bt-voice-summary-btn{appearance:none;width:100%;min-height:48px;padding:10px 12px;border-radius:12px;border:1px solid #e5e7eb;background:#f8fafc;color:#111827;font-family:inherit;display:flex;align-items:center;justify-content:space-between;gap:10px;cursor:pointer;text-align:left}
.bt-voice-summary-btn:hover{background:#eff6ff;border-color:#bfdbfe}
.bt-voice-summary-sub{font-size:13px;color:#6b7280;margin-top:2px}
.bt-voice-summary-cta{font-size:13.5px;font-weight:700;color:#19539e;flex-shrink:0}

/* Toggle Switch */
.bt-switch{position:relative;display:inline-block;width:46px;height:26px;flex-shrink:0}
.bt-switch input{opacity:0;width:0;height:0;position:absolute}
.bt-slider{position:absolute;inset:0;cursor:pointer;background:#cbd5e1;border-radius:999px;transition:background .18s ease}
.bt-slider::before{content:'';position:absolute;left:3px;top:3px;width:20px;height:20px;border-radius:50%;background:#ffffff;box-shadow:0 1px 4px rgba(0,0,0,0.24);transition:transform .18s ease}
.bt-switch input:checked + .bt-slider{background:#19539e}
.bt-switch input:checked + .bt-slider::before{transform:translateX(20px)}
.bt-switch input:focus-visible + .bt-slider{outline:2px solid #2563eb;outline-offset:2px}

.bt-share-actions{display:flex;flex-wrap:wrap;gap:12px;margin-top:6px}
.bt-link-btn{appearance:none;border:1px solid #dbeafe;background:#eff6ff;color:#19539e;font-size:14.5px;font-weight:600;padding:9px 14px;border-radius:11px;display:inline-flex;align-items:center;gap:8px;cursor:pointer}
.bt-link-btn:hover{background:#dbeafe}

.bt-privacy{margin-top:14px;padding:12px 14px;border-radius:12px;background:#f8fafc;color:#4b5563;font-size:13px;line-height:1.45;display:flex;align-items:flex-start;gap:10px}
.bt-privacy svg{flex-shrink:0;margin-top:1px;color:#6b7280}
.bt-colophon{margin:14px 0 2px;text-align:center;font-size:12px;color:#6b7280;line-height:1.45}
.bt-colophon a{color:#19539e;text-decoration:none;font-weight:600}
.bt-colophon a:hover{text-decoration:underline}

/* Saved Phrases & Recent History Sheet */
.bt-primary-btn{appearance:none;border:none;width:100%;padding:12px 16px;border-radius:12px;background:#19539e;color:#ffffff;font-size:15px;font-weight:700;cursor:pointer;margin-bottom:14px}
.bt-primary-btn:hover{background:#164685}
.bt-primary-btn:disabled{opacity:.45;cursor:not-allowed}
.bt-sec-h{font-size:13px;font-weight:700;text-transform:uppercase;letter-spacing:.05em;color:#6b7280;margin:14px 0 8px}
.bt-plist{display:flex;flex-direction:column;gap:8px}
.bt-pitem{display:flex;align-items:center;gap:8px;background:#f8fafc;border:1px solid #e5e7eb;border-radius:12px;padding:4px 6px 4px 4px}
.bt-pitem-load{appearance:none;border:none;background:transparent;color:#111827;flex:1;min-width:0;text-align:left;font-size:15px;font-weight:600;padding:8px 10px;cursor:pointer;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.bt-pitem-act{appearance:none;border:none;background:transparent;color:#6b7280;width:34px;height:34px;border-radius:8px;display:inline-flex;align-items:center;justify-content:center;cursor:pointer;flex-shrink:0}
.bt-pitem-act:hover{background:#e5e7eb;color:#111827}
.bt-pitem-del:hover{background:#fee2e2;color:#dc2626}
.bt-empty-note{font-size:14px;color:#6b7280;padding:8px 2px}

/* QR Code Sheet */
.bt-qr-box{display:flex;flex-direction:column;align-items:center;gap:14px;padding:6px 0 4px}
#bt-qr-target{width:240px;height:240px;padding:10px;background:#ffffff;border:1px solid #e5e7eb;border-radius:16px;box-shadow:0 4px 16px rgba(0,0,0,0.06);display:flex;align-items:center;justify-content:center}
#bt-qr-target svg{width:100%;height:100%;display:block}
.bt-qr-url{font-size:12.5px;color:#4b5563;word-break:break-all;text-align:center;background:#f3f4f6;padding:8px 12px;border-radius:10px;width:100%}
")

(defun bt-full-css ()
  (concatenate 'string *bt-base-css* (string #\Newline) (bt-theme-css)))

;;; ---------------- Parenscript Client Logic ----------------

(defparameter *bt-client-js*
  (bt-ps
   '(progn
     (defun bt-by-id (id)
       (ps:chain document (get-element-by-id id)))

     (defun bt-ls-get (k fallback)
       (ps:try
        (let ((v (ps:chain local-storage (get-item k))))
          (if (or (eql v nil) (eql v ps:undefined)) fallback v))
        (:catch (e) fallback)))

     (defun bt-ls-set (k v)
       (ps:try (ps:chain local-storage (set-item k v)) (:catch (e) nil)))

     (defun bt-ls-json (k fallback)
       (ps:try
        (let ((raw (bt-ls-get k "")))
          (if (and raw (> (ps:@ raw length) 0))
              (ps:chain -j-s-o-n (parse raw))
              fallback))
        (:catch (e) fallback)))

     ;; -------- Pure-Parenscript ISO/IEC 18004 QR Code Generator (Byte Mode, Level L, V1-V6) --------
     (ps:var qr-exp (ps:new (-array 512)))
     (ps:var qr-log (ps:new (-array 256)))
     (let ((v 1))
       (dotimes (i 255)
         (setf (aref qr-exp i) v)
         (setf (aref qr-log v) i)
         (setf v (* v 2))
         (when (not (eql (logand v 256) 0))
           (setf v (logxor v 285))))
       (dotimes (i 255)
         (setf (aref qr-exp (+ i 255)) (aref qr-exp i))))

     (defun qr-gf-mul (a b)
       (if (or (eql a 0) (eql b 0))
           0
           (aref qr-exp (+ (aref qr-log a) (aref qr-log b)))))

     (defun qr-rs-gen (ec-count)
       (let ((g (array 1)))
         (dotimes (i ec-count)
           (let ((ng (ps:new (-array (+ (ps:@ g length) 1))))
                 (fac (aref qr-exp i)))
             (dotimes (k (ps:@ ng length)) (setf (aref ng k) 0))
             (dotimes (j (ps:@ g length))
               (setf (aref ng j) (logxor (aref ng j) (aref g j)))
               (setf (aref ng (+ j 1)) (logxor (aref ng (+ j 1)) (qr-gf-mul (aref g j) fac))))
             (setf g ng)))
         g))

     (defun qr-rs-ec (data ec-count)
       (let* ((gen (qr-rs-gen ec-count))
              (n (ps:@ data length))
              (buf (ps:new (-array (+ n ec-count)))))
         (dotimes (i (+ n ec-count))
           (setf (aref buf i) (if (< i n) (aref data i) 0)))
         (dotimes (i n)
           (let ((fac (aref buf i)))
             (when (not (eql fac 0))
               (do ((j 1 (+ j 1))) ((> j ec-count))
                 (setf (aref buf (+ i j))
                       (logxor (aref buf (+ i j)) (qr-gf-mul (aref gen j) fac)))))))
         (ps:chain buf (slice n))))

     (defun qr-utf8-bytes (str)
       (let ((out (array)))
         (ps:try
          (if (not (eql (ps:typeof -text-encoder) "undefined"))
              (let ((arr (ps:chain (ps:new (-text-encoder)) (encode str))))
                (dotimes (i (ps:@ arr length))
                  (ps:chain out (push (aref arr i)))))
              (dotimes (i (ps:@ str length))
                (ps:chain out (push (logand (ps:chain str (char-code-at i)) 255)))))
          (:catch (e)
            (dotimes (i (ps:@ str length))
              (ps:chain out (push (logand (ps:chain str (char-code-at i)) 255))))))
         out))

     ;; Version specs: [ver, totalData, blocks, dataPerBlock, ecPerBlock, alignCenters]
     (ps:var qr-specs
       (array
        (array 1  19 1 19  7 (array))
        (array 2  34 1 34 10 (array 6 18))
        (array 3  55 1 55 15 (array 6 22))
        (array 4  80 1 80 20 (array 6 26))
        (array 5 108 1 108 26 (array 6 30))
        (array 6 136 2 68 18 (array 6 34))))

     ;; The most bytes a code here holds: version 6's data codewords, less the
     ;; mode and count (and the terminator's room).  A longer text gets no code.
     (ps:var qr-max-bytes (- (aref (aref qr-specs (- (ps:@ qr-specs length) 1)) 1) 2))

     (defun qr-pick-spec (byte-len)
       (let ((needed (+ byte-len 2))
             (chosen (aref qr-specs (- (ps:@ qr-specs length) 1))))
         (dotimes (i (ps:@ qr-specs length))
           (let ((sp (aref qr-specs i)))
             (when (>= (aref sp 1) needed)
               (setf chosen sp)
               (return))))
         chosen))

     (defun qr-encode-codewords (bytes spec)
       (let* ((total-data (aref spec 1))
              (num-blocks (aref spec 2))
              (dpb (aref spec 3))
              (ecpb (aref spec 4))
              ;; qr-build-matrix refuses a text over qr-max-bytes, so it all fits
              (payload bytes)
              (bits (array)))
         (defun push-bits (val count)
           (do ((i (- count 1) (- i 1))) ((< i 0))
             (ps:chain bits (push (logand (ash val (- i)) 1)))))
         (push-bits 4 4)
         (push-bits (ps:@ payload length) 8)
         (dotimes (i (ps:@ payload length))
           (push-bits (aref payload i) 8))
         (let ((cap-bits (* total-data 8)))
           (dotimes (i 4)
             (when (< (ps:@ bits length) cap-bits)
               (ps:chain bits (push 0))))
           (loop while (not (eql (rem (ps:@ bits length) 8) 0))
                 do (ps:chain bits (push 0))))
         (let ((data (array))
               (pad-toggle t))
           (do ((i 0 (+ i 8))) ((>= i (ps:@ bits length)))
             (let ((b 0))
               (dotimes (k 8)
                 (setf b (logior (* b 2) (aref bits (+ i k)))))
               (ps:chain data (push b))))
           (loop while (< (ps:@ data length) total-data)
                 do (ps:chain data (push (if pad-toggle 236 17)))
                    (setf pad-toggle (not pad-toggle)))
           (let ((dblocks (array))
                 (eblocks (array))
                 (out (array)))
             (dotimes (b num-blocks)
               (let ((blk (ps:chain data (slice (* b dpb) (* (+ b 1) dpb)))))
                 (ps:chain dblocks (push blk))
                 (ps:chain eblocks (push (qr-rs-ec blk ecpb)))))
             (dotimes (i dpb)
               (dotimes (b num-blocks)
                 (ps:chain out (push (aref (aref dblocks b) i)))))
             (dotimes (i ecpb)
               (dotimes (b num-blocks)
                 (ps:chain out (push (aref (aref eblocks b) i)))))
             out))))

     (defun qr-format-bits (mask-id)
       (let* ((data5 (logior 8 (logand mask-id 7)))
              (rem-v (ash data5 10)))
         (do ((i 4 (- i 1))) ((< i 0))
           (when (not (eql (logand rem-v (ash 1 (+ i 10))) 0))
             (setf rem-v (logxor rem-v (ash 1335 i)))))
         (logxor (logior (ash data5 10) rem-v) 21522)))

     (defun qr-mask-bit (mask-id r c)
       (cond ((eql mask-id 0) (eql (rem (+ r c) 2) 0))
             ((eql mask-id 1) (eql (rem r 2) 0))
             ((eql mask-id 2) (eql (rem c 3) 0))
             ((eql mask-id 3) (eql (rem (+ r c) 3) 0))
             ((eql mask-id 4) (eql (rem (+ (ps:chain -math (floor (/ r 2))) (ps:chain -math (floor (/ c 3)))) 2) 0))
             ((eql mask-id 5) (eql (+ (rem (* r c) 2) (rem (* r c) 3)) 0))
             ((eql mask-id 6) (eql (rem (+ (rem (* r c) 2) (rem (* r c) 3)) 2) 0))
             (t (eql (rem (+ (rem (+ r c) 2) (rem (* r c) 3)) 2) 0))))

     (defun qr-penalty (mod size)
       (let ((pen 0) (dark 0))
         (dotimes (r size)
           (let ((run-c 1) (last (aref (aref mod r) 0)))
             (when (eql last 1) (incf dark))
             (do ((c 1 (+ c 1))) ((>= c size))
               (let ((v (aref (aref mod r) c)))
                 (when (eql v 1) (incf dark))
                 (if (eql v last)
                     (incf run-c)
                     (progn
                       (when (>= run-c 5) (incf pen (+ 3 (- run-c 5))))
                       (setf last v run-c 1)))))
             (when (>= run-c 5) (incf pen (+ 3 (- run-c 5))))))
         (dotimes (c size)
           (let ((run-c 1) (last (aref (aref mod 0) c)))
             (do ((r 1 (+ r 1))) ((>= r size))
               (let ((v (aref (aref mod r) c)))
                 (if (eql v last)
                     (incf run-c)
                     (progn
                       (when (>= run-c 5) (incf pen (+ 3 (- run-c 5))))
                       (setf last v run-c 1)))))
             (when (>= run-c 5) (incf pen (+ 3 (- run-c 5))))))
         (dotimes (r (- size 1))
           (dotimes (c (- size 1))
             (let ((v (aref (aref mod r) c)))
               (when (and (eql v (aref (aref mod r) (+ c 1)))
                          (eql v (aref (aref mod (+ r 1)) c))
                          (eql v (aref (aref mod (+ r 1)) (+ c 1))))
                 (incf pen 3)))))
         (let* ((total (* size size))
                (pct (/ (* dark 100) total))
                (steps (ps:chain -math (floor (/ (ps:chain -math (abs (- pct 50))) 5)))))
           (incf pen (* steps 10)))
         pen))

     ;; nil for a text over qr-max-bytes: the caller says so (open-qr-sheet)
     (defun qr-build-matrix (text)
       (let ((bytes (qr-utf8-bytes text)))
         (if (> (ps:@ bytes length) qr-max-bytes)
             nil
             (qr-matrix-for-bytes bytes))))

     (defun qr-matrix-for-bytes (bytes)
       (let* ((spec (qr-pick-spec (ps:@ bytes length)))
              (ver (aref spec 0))
              (align (aref spec 5))
              (size (+ 17 (* 4 ver)))
              (codewords (qr-encode-codewords bytes spec))
              (base (ps:new (-array size)))
              (fn-map (ps:new (-array size))))
         (dotimes (r size)
           (setf (aref base r) (ps:new (-array size)))
           (setf (aref fn-map r) (ps:new (-array size)))
           (dotimes (c size)
             (setf (aref (aref base r) c) 0)
             (setf (aref (aref fn-map r) c) nil)))
         (defun set-fn (r c val)
           (when (and (>= r 0) (< r size) (>= c 0) (< c size))
             (setf (aref (aref base r) c) val)
             (setf (aref (aref fn-map r) c) t)))
         (defun draw-finder (tr tc)
           (do ((dr -1 (+ dr 1))) ((> dr 7))
             (do ((dc -1 (+ dc 1))) ((> dc 7))
               (let ((r (+ tr dr)) (c (+ tc dc)))
                 (when (and (>= r 0) (< r size) (>= c 0) (< c size))
                   (let ((on (and (>= dr 0) (<= dr 6) (>= dc 0) (<= dc 6)
                                  (or (eql dr 0) (eql dr 6) (eql dc 0) (eql dc 6)
                                      (and (>= dr 2) (<= dr 4) (>= dc 2) (<= dc 4))))))
                     (set-fn r c (if on 1 0))))))))
         (draw-finder 0 0)
         (draw-finder 0 (- size 7))
         (draw-finder (- size 7) 0)
         (dotimes (i (ps:@ align length))
           (dotimes (j (ps:@ align length))
             (let ((ar (aref align i)) (ac (aref align j)))
               (unless (or (and (< ar 9) (< ac 9))
                           (and (< ar 9) (> ac (- size 10)))
                           (and (> ar (- size 10)) (< ac 9)))
                 (do ((dr -2 (+ dr 1))) ((> dr 2))
                   (do ((dc -2 (+ dc 1))) ((> dc 2))
                     (let ((on (or (eql (ps:chain -math (abs dr)) 2)
                                   (eql (ps:chain -math (abs dc)) 2)
                                   (and (eql dr 0) (eql dc 0)))))
                       (set-fn (+ ar dr) (+ ac dc) (if on 1 0)))))))))
         (do ((i 8 (+ i 1))) ((>= i (- size 8)))
           (let ((v (if (eql (rem i 2) 0) 1 0)))
             (set-fn 6 i v)
             (set-fn i 6 v)))
         (dotimes (i 9)
           (unless (eql i 6)
             (set-fn 8 i 0)
             (set-fn i 8 0)))
         (dotimes (i 8)
           (set-fn 8 (- size 1 i) 0)
           (set-fn (- size 1 i) 8 0))
         ;; the dark module, (4V+9, 8) = (size-8, 8): after the reserve loop
         ;; above, whose last pass would clear it
         (set-fn (+ (* 4 ver) 9) 8 1)
         (let ((bit-idx 0)
               (total-bits (* (ps:@ codewords length) 8))
               (up t)
               (col (- size 1)))
           (loop while (> col 0)
                 do (when (eql col 6) (decf col))
                    (dotimes (step size)
                      (let ((r (if up (- size 1 step) step)))
                        (dotimes (dx 2)
                          (let ((c (- col dx)))
                            (unless (aref (aref fn-map r) c)
                              (let ((bit 0))
                                (when (< bit-idx total-bits)
                                  (let ((cw (aref codewords (ash bit-idx -3)))
                                        (sh (- 7 (rem bit-idx 8))))
                                    (setf bit (logand (ash cw (- sh)) 1)))
                                  (incf bit-idx))
                                (setf (aref (aref base r) c) bit)))))))
                    (setf up (not up))
                    (decf col 2)))
         (let ((best-mod nil) (best-pen 999999999))
           (dotimes (m 8)
             (let ((cand (ps:new (-array size))))
               (dotimes (r size)
                 (setf (aref cand r) (ps:new (-array size)))
                 (dotimes (c size)
                   (let ((v (aref (aref base r) c)))
                     (when (and (not (aref (aref fn-map r) c)) (qr-mask-bit m r c))
                       (setf v (logxor v 1)))
                     (setf (aref (aref cand r) c) v))))
               (let ((fb (qr-format-bits m)))
                 (defun fbit (idx) (logand (ash fb (- idx)) 1))
                 (setf (aref (aref cand 8) 0) (fbit 14))
                 (setf (aref (aref cand 8) 1) (fbit 13))
                 (setf (aref (aref cand 8) 2) (fbit 12))
                 (setf (aref (aref cand 8) 3) (fbit 11))
                 (setf (aref (aref cand 8) 4) (fbit 10))
                 (setf (aref (aref cand 8) 5) (fbit 9))
                 (setf (aref (aref cand 8) 7) (fbit 8))
                 (setf (aref (aref cand 8) 8) (fbit 7))
                 (setf (aref (aref cand 7) 8) (fbit 6))
                 (setf (aref (aref cand 5) 8) (fbit 5))
                 (setf (aref (aref cand 4) 8) (fbit 4))
                 (setf (aref (aref cand 3) 8) (fbit 3))
                 (setf (aref (aref cand 2) 8) (fbit 2))
                 (setf (aref (aref cand 1) 8) (fbit 1))
                 (setf (aref (aref cand 0) 8) (fbit 0))
                 (setf (aref (aref cand (- size 1)) 8) (fbit 14))
                 (setf (aref (aref cand (- size 2)) 8) (fbit 13))
                 (setf (aref (aref cand (- size 3)) 8) (fbit 12))
                 (setf (aref (aref cand (- size 4)) 8) (fbit 11))
                 (setf (aref (aref cand (- size 5)) 8) (fbit 10))
                 (setf (aref (aref cand (- size 6)) 8) (fbit 9))
                 (setf (aref (aref cand (- size 7)) 8) (fbit 8))
                 (setf (aref (aref cand 8) (- size 8)) (fbit 7))
                 (setf (aref (aref cand 8) (- size 7)) (fbit 6))
                 (setf (aref (aref cand 8) (- size 6)) (fbit 5))
                 (setf (aref (aref cand 8) (- size 5)) (fbit 4))
                 (setf (aref (aref cand 8) (- size 4)) (fbit 3))
                 (setf (aref (aref cand 8) (- size 3)) (fbit 2))
                 (setf (aref (aref cand 8) (- size 2)) (fbit 1))
                 (setf (aref (aref cand 8) (- size 1)) (fbit 0)))
               (let ((p (qr-penalty cand size)))
                 (when (< p best-pen)
                   (setf best-pen p best-mod cand)))))
           (ps:create :size size :modules best-mod))))

     ;; the code as an SVG string, or nil for a text too long to hold
     (defun qr-svg-for-text (text)
       (let ((res (qr-build-matrix text)))
         (when res (qr-svg-for-matrix res))))

     (defun qr-svg-for-matrix (res)
       (let* ((sz (ps:@ res size))
              (mod (ps:@ res modules))
              (q 4)
              (vb (+ sz (* 2 q)))
              (parts (array)))
         (dotimes (r sz)
           (dotimes (c sz)
             (when (eql (aref (aref mod r) c) 1)
               (ps:chain parts (push (+ "M" (+ c q) " " (+ r q) "h1v1h-1z"))))))
         (+ "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 " vb " " vb
            "' shape-rendering='crispEdges' role='img' aria-label='QR Code'>"
            "<rect width='" vb "' height='" vb "' fill='#ffffff'/>"
            "<path d='" (ps:chain parts (join "")) "' fill='#111111'/></svg>")))

     (setf (ps:@ window -big-text-qr-svg) qr-svg-for-text)

     ;; -------- Application State --------
     (ps:var st-theme (bt-ls-get "bt-theme" "light"))
     (ps:var st-text (bt-ls-get "bt-text" ""))
     (ps:var st-saved (bt-ls-json "bt-saved" (array)))
     (ps:var st-recent (bt-ls-json "bt-recent" (array)))
     (ps:var st-clear-after-speech (eql (bt-ls-get "bt-clear-speech" "0") "1"))
     (ps:var st-focus-after-clear (eql (bt-ls-get "bt-focus-clear" "0") "1"))
     (ps:var st-flip-180 (eql (bt-ls-get "bt-flip-180" "0") "1"))
     (ps:var st-voice-uri (bt-ls-get "bt-voice-uri" ""))
     (ps:var st-tone (bt-ls-get "bt-tone" "natural"))
     (ps:var st-pitch (or (parse-float (bt-ls-get "bt-pitch" "1.0")) 1.0))
     (ps:var st-rate (or (parse-float (bt-ls-get "bt-rate" "1.0")) 1.0))
     (ps:var st-chime (eql (bt-ls-get "bt-chime" "0") "1"))

     (ps:var disp-open nil)
     (ps:var disp-mode "fit")
     (ps:var disp-speed-idx 1)
     (ps:var disp-speeds (array 0.6 1.0 1.65))
     (ps:var disp-speed-names (array "Slow" "Normal" "Fast"))
     (ps:var disp-boost nil)
     (ps:var disp-flash nil)
     (ps:var disp-raf nil)
     (ps:var disp-toast-tmr nil)
     (ps:var wake-lock nil)
     (ps:var disp-gen 0)
     (ps:var undo-text nil)
     (ps:var toast-tmr nil)
     (ps:var speaking? nil)
     (ps:var active-utterance nil)
     (ps:var speak-gen 0)
     (ps:var speak-keepalive nil)
     (ps:var speak-saw-active nil)
     (ps:var voice-refresh-tmr nil)
     (ps:var pending-speak-text nil)
     (ps:var chime-ctx nil)
     (ps:var theme-meta (or (aref window "BT_THEMES") (ps:create)))

     (ps:var el-root (bt-by-id "bt-root"))
     (ps:var el-stage (bt-by-id "bt-stage"))
     (ps:var el-input (bt-by-id "bt-input"))
     (ps:var el-mirror (bt-by-id "bt-mirror"))
     (ps:var el-toast (bt-by-id "bt-toast"))
     (ps:var el-toast-msg (bt-by-id "bt-toast-msg"))
     (ps:var el-toast-act (bt-by-id "bt-toast-action"))
     (ps:var el-display (bt-by-id "bt-display"))
     (ps:var el-disp-stage (bt-by-id "bt-display-stage"))
     (ps:var el-disp-text (bt-by-id "bt-display-text"))
     (ps:var el-disp-toast (bt-by-id "bt-display-toast"))
     (ps:var el-mq-text (bt-by-id "bt-marquee-text"))

     ;; -------- Toast Helper --------
     (defun hide-toast ()
       (when toast-tmr (clear-timeout toast-tmr) (setf toast-tmr nil))
       (ps:chain el-toast class-list (remove "bt-show")))

     (defun show-toast (msg action-label action-fn dur-ms)
       (when toast-tmr (clear-timeout toast-tmr))
       (setf (ps:@ el-toast-msg text-content) msg)
       (if action-label
           (progn
             (setf (ps:@ el-toast-act text-content) action-label
                   (ps:@ el-toast-act style display) "inline-block"
                   (ps:@ el-toast-act onclick)
                   (lambda ()
                     (ps:chain el-toast class-list (remove "bt-show"))
                     (when action-fn (funcall action-fn)))))
           (setf (ps:@ el-toast-act style display) "none"
                 (ps:@ el-toast-act onclick) nil))
       (ps:chain el-toast class-list (add "bt-show"))
       (setf toast-tmr
             (set-timeout (lambda () (ps:chain el-toast class-list (remove "bt-show")))
                          (or dur-ms 2800))))

     (defun show-display-toast (msg dur-ms)
       (when disp-toast-tmr (clear-timeout disp-toast-tmr))
       (setf (ps:@ el-disp-toast text-content) msg)
       (ps:chain el-disp-toast class-list (add "bt-show"))
       (setf disp-toast-tmr
             (set-timeout (lambda () (ps:chain el-disp-toast class-list (remove "bt-show")))
                          (or dur-ms 3000))))

     ;; -------- Fast Binary-Search Auto-Fitter --------
     (defun fit-target (text-str target-el box-el is-input?)
       (when (and target-el box-el)
         (let* ((rect (ps:chain box-el (get-bounding-client-rect)))
                (cs (ps:chain window (get-computed-style box-el)))
                (pad-x (+ (or (parse-float (ps:@ cs padding-left)) 0)
                          (or (parse-float (ps:@ cs padding-right)) 0)))
                (pad-y (+ (or (parse-float (ps:@ cs padding-top)) 0)
                          (or (parse-float (ps:@ cs padding-bottom)) 0)))
                (avail-w (ps:chain -math (max 60 (- (ps:@ rect width) pad-x 4))))
                (avail-h (ps:chain -math (max 48 (- (ps:@ rect height) pad-y 4))))
                (sample (if (and text-str (> (ps:@ text-str length) 0)) text-str "Tap to type..."))
                (tcs (ps:chain window (get-computed-style target-el)))
                (lo 16)
                (hi (ps:chain -math (min 260 (ps:chain -math (floor (* avail-h 0.88))))))
                (best 16)
                (trailing-nl (and is-input?
                                  (> (ps:@ sample length) 0)
                                  (eql (ps:chain sample (char-code-at (- (ps:@ sample length) 1))) 10))))
           (when (< hi lo) (setf hi lo))
           (setf (ps:@ el-mirror style width) (+ avail-w "px")
                 (ps:@ el-mirror style font-family) (ps:@ tcs font-family)
                 (ps:@ el-mirror style font-weight) (ps:@ tcs font-weight)
                 (ps:@ el-mirror style letter-spacing) (ps:@ tcs letter-spacing)
                 (ps:@ el-mirror style overflow-wrap) "normal"
                 (ps:@ el-mirror style word-break) "normal"
                 (ps:@ el-mirror text-content) (if trailing-nl (+ sample " ") sample))
           (loop while (<= lo hi)
                 do (let ((mid (ash (+ lo hi) -1)))
                      (setf (ps:@ el-mirror style font-size) (+ mid "px"))
                      (if (and (<= (ps:@ el-mirror scroll-width) (+ avail-w 1))
                               (<= (ps:@ el-mirror scroll-height) (+ avail-h 1)))
                          (setf best mid lo (+ mid 1))
                          (setf hi (- mid 1)))))
           (setf (ps:@ el-mirror style font-size) (+ best "px"))
           (let ((wrap-any? (> (ps:@ el-mirror scroll-width) (+ avail-w 1))))
             (if wrap-any?
                 (progn
                   (setf (ps:@ el-mirror style overflow-wrap) "anywhere")
                   (ps:chain target-el class-list (add "bt-wrap-any")))
                 (ps:chain target-el class-list (remove "bt-wrap-any")))
             (setf (ps:@ target-el style font-size) (+ best "px"))
             (when is-input?
               (let ((mh (ps:chain -math (min avail-h (+ (ps:@ el-mirror scroll-height) 6)))))
                 (setf (ps:@ target-el style height) (+ (ps:chain -math (max mh (+ best 8))) "px"))))))))

     (defun fit-editor ()
       (fit-target (ps:@ el-input value) el-input el-stage t))

     (defun fit-display ()
       (when (and disp-open (eql disp-mode "fit"))
         (let ((txt (or (ps:chain (ps:@ el-input value) (trim)) "")))
           (setf (ps:@ el-disp-text text-content) (if (> (ps:@ txt length) 0) (ps:@ el-input value) " "))
           (fit-target (ps:@ el-disp-text text-content) el-disp-text el-disp-stage nil))))

     ;; -------- Virtual Keyboard & Viewport Sync --------
     (defun sync-viewport ()
       (let ((vv (ps:@ window visual-viewport)))
         (if vv
             (setf (ps:@ el-root style height) (+ (ps:chain -math (round (ps:@ vv height))) "px")
                   (ps:@ el-root style top) (+ (ps:chain -math (round (ps:@ vv offset-top))) "px"))
             (setf (ps:@ el-root style height) "100%"
                   (ps:@ el-root style top) "0px")))
       (fit-editor)
       (when disp-open
         (if (eql disp-mode "fit")
             (fit-display)
             (start-marquee))))

     ;; -------- Themes --------
     (defun apply-theme (id)
       (let ((meta (or (aref theme-meta id) (aref theme-meta "light") (ps:create :theme-color "#ffffff" :is-dark nil :overlay "none"))))
         (setf st-theme (if (aref theme-meta id) id "light"))
         (bt-ls-set "bt-theme" st-theme)
         (ps:chain el-root (set-attribute "data-theme" st-theme))
         (ps:chain el-root (set-attribute "data-dark" (if (ps:@ meta is-dark) "true" "false")))
         (ps:chain el-root (set-attribute "data-overlay" (or (ps:@ meta overlay) "none")))
         ;; every theme-color meta: a deployment's head carries the lab's one ahead of ours
         (let ((tcs (ps:chain document (query-selector-all "meta[name='theme-color']"))))
           (dotimes (i (ps:@ tcs length))
             (ps:chain (aref tcs i) (set-attribute "content" (or (ps:@ meta theme-color) "#ffffff")))))
         (let ((cards (ps:chain document (query-selector-all ".bt-tcard"))))
           (dotimes (i (ps:@ cards length))
             (let ((c (aref cards i)))
               (if (eql (ps:chain c (get-attribute "data-theme")) st-theme)
                   (ps:chain c class-list (add "bt-selected"))
                   (ps:chain c class-list (remove "bt-selected"))))))
         (fit-editor)
         (when disp-open (fit-display))))

     ;; -------- Recent & Saved Phrases --------
     (defun record-recent (txt)
       (let ((clean (ps:chain (or txt "") (trim))))
         (when (> (ps:@ clean length) 0)
           (let ((next (array clean)))
             (dotimes (i (ps:@ st-recent length))
               (let ((item (aref st-recent i)))
                 (when (and (not (eql item clean)) (< (ps:@ next length) 15))
                   (ps:chain next (push item)))))
             (setf st-recent next)
             (bt-ls-set "bt-recent" (ps:chain -j-s-o-n (stringify st-recent)))))))

     (defun save-phrase (txt)
       (let ((clean (ps:chain (or txt "") (trim))))
         (when (> (ps:@ clean length) 0)
           (let ((next (array clean)))
             (dotimes (i (ps:@ st-saved length))
               (let ((item (aref st-saved i)))
                 (when (not (eql item clean))
                   (ps:chain next (push item)))))
             (setf st-saved next)
             (bt-ls-set "bt-saved" (ps:chain -j-s-o-n (stringify st-saved)))
             (render-saved-sheet)
             (show-toast "Phrase saved" nil nil 2000)))))

     (defun delete-saved (idx)
       (ps:chain st-saved (splice idx 1))
       (bt-ls-set "bt-saved" (ps:chain -j-s-o-n (stringify st-saved)))
       (render-saved-sheet))

     (defun load-phrase (txt)
       (hide-toast)
       (setf (ps:@ el-input value) txt
             st-text txt)
       (bt-ls-set "bt-text" txt)
       (close-all-sheets)
       (fit-editor))

     (defun make-load-fn (txt) (lambda () (load-phrase txt)))
     (defun make-del-fn (idx) (lambda () (delete-saved idx)))
     (defun make-save-fn (txt) (lambda () (save-phrase txt)))
     (defun make-theme-fn (tid) (lambda () (apply-theme tid) (close-all-sheets)))

     (defun render-saved-sheet ()
       (let ((save-btn (bt-by-id "bt-save-current-btn"))
             (saved-box (bt-by-id "bt-saved-list"))
             (recent-box (bt-by-id "bt-recent-list"))
             (cur (ps:chain (or (ps:@ el-input value) "") (trim))))
         (when save-btn
           (setf (ps:@ save-btn disabled) (eql (ps:@ cur length) 0)))
         (when saved-box
           (setf (ps:@ saved-box inner-h-t-m-l) "")
           (if (eql (ps:@ st-saved length) 0)
               (let ((p (ps:chain document (create-element "div"))))
                 (setf (ps:@ p class-name) "bt-empty-note"
                       (ps:@ p text-content) "No saved phrases yet. Tap Save current text above to keep frequent messages ready.")
                 (ps:chain saved-box (append-child p)))
               (dotimes (i (ps:@ st-saved length))
                 (let ((phrase (aref st-saved i))
                       (idx i)
                       (row (ps:chain document (create-element "div")))
                       (b-load (ps:chain document (create-element "button")))
                       (b-del (ps:chain document (create-element "button"))))
                   (setf (ps:@ row class-name) "bt-pitem"
                         (ps:@ b-load type) "button"
                         (ps:@ b-load class-name) "bt-pitem-load"
                         (ps:@ b-load text-content) phrase
                         (ps:@ b-load onclick) (make-load-fn phrase)
                         (ps:@ b-del type) "button"
                         (ps:@ b-del class-name) "bt-pitem-act bt-pitem-del"
                         (ps:@ b-del title) "Delete"
                         (ps:@ b-del text-content) "✕"
                         (ps:@ b-del onclick) (make-del-fn idx))
                   (ps:chain row (append-child b-load))
                   (ps:chain row (append-child b-del))
                   (ps:chain saved-box (append-child row))))))
         (when recent-box
           (setf (ps:@ recent-box inner-h-t-m-l) "")
           (if (eql (ps:@ st-recent length) 0)
               (let ((p (ps:chain document (create-element "div"))))
                 (setf (ps:@ p class-name) "bt-empty-note"
                       (ps:@ p text-content) "Displayed or cleared messages appear here automatically.")
                 (ps:chain recent-box (append-child p)))
               (dotimes (i (ps:@ st-recent length))
                 (let ((phrase (aref st-recent i))
                       (row (ps:chain document (create-element "div")))
                       (b-load (ps:chain document (create-element "button")))
                       (b-pin (ps:chain document (create-element "button"))))
                   (setf (ps:@ row class-name) "bt-pitem"
                         (ps:@ b-load type) "button"
                         (ps:@ b-load class-name) "bt-pitem-load"
                         (ps:@ b-load text-content) phrase
                         (ps:@ b-load onclick) (make-load-fn phrase)
                         (ps:@ b-pin type) "button"
                         (ps:@ b-pin class-name) "bt-pitem-act"
                         (ps:@ b-pin title) "Save phrase"
                         (ps:@ b-pin text-content) "＋"
                         (ps:@ b-pin onclick) (make-save-fn phrase))
                   (ps:chain row (append-child b-load))
                   (ps:chain row (append-child b-pin))
                   (ps:chain recent-box (append-child row))))))))

     ;; -------- Web Speech API, Voices & Tones --------
     ;; Only a voice with localService true speaks on this device; the others
     ;; (Chrome's "Google ..." voices among them) send the text to their
     ;; provider.  So BigText prefers on-device voices unless the user picks
     ;; an online one, which the list groups and labels clearly.
     ;; When the browser reports no voice list at all there is nothing to
     ;; choose from: speak-text then leaves the voice unset, the browser's
     ;; default voice speaks, and whether that one is on-device cannot be
     ;; known here.  The note under the voice list and the README say so.
     (ps:var tone-presets
       (ps:create
        :natural  (ps:create :label "Natural"  :pitch 1.00 :rate 1.00)
        :warm     (ps:create :label "Warm"     :pitch 0.78 :rate 0.92)
        :bright   (ps:create :label "Bright"   :pitch 1.18 :rate 1.05)
        :calm     (ps:create :label "Calm"     :pitch 0.90 :rate 0.80)
        :announce (ps:create :label "Announce" :pitch 1.02 :rate 0.90)
        :lively   (ps:create :label "Lively"   :pitch 1.28 :rate 1.12)))

     (defun clamp-speech-num (v lo hi fallback)
       (let ((n (parse-float v)))
         (if (ps:chain -number (is-finite n))
             (ps:chain -math (max lo (ps:chain -math (min hi n))))
             fallback)))

     (setf st-pitch (clamp-speech-num st-pitch 0.5 2.0 1.0)
           st-rate (clamp-speech-num st-rate 0.5 2.0 1.0))
     (when (and (not (eql st-tone "custom")) (not (aref tone-presets st-tone)))
       (setf st-tone "natural"))

     (defun format-pitch (n)
       (ps:chain (clamp-speech-num n 0.5 2.0 1.0) (to-fixed 2)))

     (defun format-rate (n)
       (let ((s (ps:chain (clamp-speech-num n 0.5 2.0 1.0) (to-fixed 2))))
         (+ (if (eql (ps:chain s (slice -1)) "0")
                (ps:chain s (slice 0 -1))
                s)
            "×")))

     (defun tone-label (id)
       (let ((p (aref tone-presets id)))
         (if p (ps:@ p label) "Custom")))

     (defun local-voice-p (v) (eql (ps:@ v local-service) t))

     (defun lang-of (s) (aref (ps:chain (or s "") (to-lower-case) (split "-")) 0))

     (defun voice-sort-list (arr)
       (let ((lang (lang-of (ps:@ navigator language)))
             (copy (ps:chain arr (slice))))
         (ps:chain copy
           (sort (lambda (a b)
                   (let ((am (and (> (ps:@ lang length) 0) (eql (lang-of (ps:@ a lang)) lang)))
                         (bm (and (> (ps:@ lang length) 0) (eql (lang-of (ps:@ b lang)) lang))))
                     (cond ((and am (not bm)) -1)
                           ((and bm (not am)) 1)
                           ((and (ps:@ a default) (not (ps:@ b default))) -1)
                           ((and (ps:@ b default) (not (ps:@ a default))) 1)
                           (t (ps:chain (or (ps:@ a name) "")
                                        (locale-compare (or (ps:@ b name) "")))))))))))

     (defun voice-option (v online?)
       (let ((opt (ps:chain document (create-element "option"))))
         (setf (ps:@ opt value) (ps:@ v voice-u-r-i)
               (ps:@ opt text-content) (+ (ps:@ v name) " (" (ps:@ v lang) ")"
                                          (if online? " - online" "")))
         (when (eql (ps:@ v voice-u-r-i) st-voice-uri)
           (setf (ps:@ opt selected) t))
         opt))

     ;; The voice to speak with: the one picked by the user, else an on-device
     ;; one (the default, else one in the browser's language, else the first),
     ;; else nil -- never an online voice the user did not pick.  (With an
     ;; EMPTY voice list this is nil too, and speak-text then speaks with
     ;; the browser's default voice; see the note above.)
     (defun speech-voice ()
       (if (not (ps:@ window speech-synthesis))
           nil
           (let ((vs (ps:chain window speech-synthesis (get-voices)))
                 (lang (lang-of (ps:@ navigator language)))
                 (picked nil) (fallback nil) (same-lang nil) (first-local nil))
             (dotimes (i (ps:@ vs length))
               (let ((v (aref vs i)))
                 (cond ((and st-voice-uri (> (ps:@ st-voice-uri length) 0)
                             (eql (ps:@ v voice-u-r-i) st-voice-uri))
                        (setf picked v))
                       ((local-voice-p v)
                        (unless first-local (setf first-local v))
                        (when (and (ps:@ v default) (not fallback)) (setf fallback v))
                        (when (and (not same-lang) (eql (lang-of (ps:@ v lang)) lang))
                          (setf same-lang v))))))
             (or picked fallback same-lang first-local))))

     (defun best-online-voice ()
       (when (ps:@ window speech-synthesis)
         (let* ((vs (ps:chain window speech-synthesis (get-voices)))
                (online (voice-sort-list (ps:chain vs (filter (lambda (v) (not (local-voice-p v))))))))
           (when (> (ps:@ online length) 0) (aref online 0)))))

     (defun update-voice-summary ()
       (let ((lbl (bt-by-id "bt-settings-voice-summary"))
             (v (speech-voice))
             (tname (tone-label st-tone)))
         (when lbl
           (let ((vname (cond (v (+ (ps:@ v name) (if (local-voice-p v) "" " (online)")))
                              ((and (ps:@ window speech-synthesis)
                                    (> (ps:@ (ps:chain window speech-synthesis (get-voices)) length) 0))
                               "Pick online voice")
                              (t "System default"))))
             (setf (ps:@ lbl text-content) (+ vname " · " tname " (" (format-rate st-rate) ")"))))))

     (defun sync-tone-ui ()
       (let ((btns (ps:chain document (query-selector-all ".bt-tone-btn")))
             (badge (bt-by-id "bt-tone-badge"))
             (pill-lbl (bt-by-id "bt-voice-pill-label"))
             (rng-p (bt-by-id "bt-pitch-range"))
             (lbl-p (bt-by-id "bt-pitch-val"))
             (rng-r (bt-by-id "bt-rate-range"))
             (lbl-r (bt-by-id "bt-rate-val"))
             (tname (tone-label st-tone)))
         (dotimes (i (ps:@ btns length))
           (let ((b (aref btns i)))
             (ps:chain b class-list (toggle "bt-selected"
                                            (eql (ps:chain b (get-attribute "data-tone")) st-tone)))))
         (when badge
           (setf (ps:@ badge text-content) tname)
           (ps:chain badge class-list (toggle "bt-custom" (eql st-tone "custom"))))
         (when pill-lbl
           (setf (ps:@ pill-lbl text-content) tname))
         (when rng-p (setf (ps:@ rng-p value) (format-pitch st-pitch)))
         (when lbl-p (setf (ps:@ lbl-p text-content) (format-pitch st-pitch)))
         (when rng-r (setf (ps:@ rng-r value) (ps:chain st-rate (to-fixed 2))))
         (when lbl-r (setf (ps:@ lbl-r text-content) (format-rate st-rate)))
         (update-voice-summary)))

     (defun populate-voices ()
       (let ((sel (bt-by-id "bt-voice-select"))
             (note (bt-by-id "bt-voice-note"))
             (online-btn (bt-by-id "bt-btn-use-online")))
         (when (and sel (ps:@ window speech-synthesis))
           (let* ((voices (ps:chain window speech-synthesis (get-voices)))
                  (local (voice-sort-list (ps:chain voices (filter local-voice-p))))
                  (online (voice-sort-list (ps:chain voices (filter (lambda (v) (not (local-voice-p v))))))))
             (setf (ps:@ sel inner-h-t-m-l) "")
             (let ((def-opt (ps:chain document (create-element "option"))))
               (setf (ps:@ def-opt value) ""
                     (ps:@ def-opt text-content)
                     (cond ((> (ps:@ local length) 0) "Default on-device voice")
                           ((> (ps:@ online length) 0) "Choose an online voice below...")
                           (t "Default system voice")))
               (ps:chain sel (append-child def-opt)))
             (when (> (ps:@ local length) 0)
               (let ((lgrp (ps:chain document (create-element "optgroup"))))
                 (setf (ps:@ lgrp label) "On-device voices")
                 (dotimes (i (ps:@ local length))
                   (ps:chain lgrp (append-child (voice-option (aref local i) nil))))
                 (ps:chain sel (append-child lgrp))))
             (when (> (ps:@ online length) 0)
               (let ((grp (ps:chain document (create-element "optgroup"))))
                 (setf (ps:@ grp label) "Online voices (sends text to provider)")
                 (dotimes (i (ps:@ online length))
                   (ps:chain grp (append-child (voice-option (aref online i) t))))
                 (ps:chain sel (append-child grp))))
             (when (and st-voice-uri (> (ps:@ st-voice-uri length) 0))
               (setf (ps:@ sel value) st-voice-uri))
             (when note
               (setf (ps:@ note text-content)
                     (cond ((eql (ps:@ voices length) 0)
                            "No voice list reported yet. Speak uses your device's default voice; BigText cannot tell whether that voice is on-device.")
                           ((eql (ps:@ local length) 0)
                            "This browser has no on-device voice. Pick an online voice below to speak; it sends the spoken text to its provider.")
                           (t "Speech uses an on-device voice unless you pick an online one, which sends the spoken text to its provider."))))
             (when online-btn
               (let ((best-on (best-online-voice))
                     (picked? (and st-voice-uri (> (ps:@ st-voice-uri length) 0) (speech-voice))))
                 (if (and (eql (ps:@ local length) 0) (> (ps:@ online length) 0) (not picked?) best-on)
                     (setf (ps:@ online-btn text-content) (+ "Use " (ps:@ best-on name) " & Speak")
                           (ps:@ online-btn style display) "block")
                     (setf (ps:@ online-btn style display) "none"))))
             (update-voice-summary)))))

     (defun schedule-voice-refresh ()
       (when voice-refresh-tmr (clear-timeout voice-refresh-tmr))
       (setf voice-refresh-tmr
             (set-timeout (lambda ()
                            (setf voice-refresh-tmr nil)
                            (populate-voices))
                          350)))

     (defun set-speaking-ui (on?)
       (setf speaking? on?)
       (let ((b (bt-by-id "bt-btn-speak")))
         (when b
           (if on?
               (ps:chain b class-list (add "bt-speaking"))
               (ps:chain b class-list (remove "bt-speaking"))))))

     (defun stop-speech-keepalive ()
       (when speak-keepalive
         (clear-interval speak-keepalive)
         (setf speak-keepalive nil)))

     (defun cancel-speech ()
       (incf speak-gen)
       (stop-speech-keepalive)
       (setf active-utterance nil
             speak-saw-active nil)
       (when (ps:@ window speech-synthesis)
         (let ((synth (ps:@ window speech-synthesis)))
           (when (or (ps:@ synth speaking) (ps:@ synth pending))
             (ps:chain synth (cancel)))))
       (set-speaking-ui nil))

     (defun start-speech-keepalive (gen)
       (stop-speech-keepalive)
       (setf speak-keepalive
             (set-interval
              (lambda ()
                (let ((synth (ps:@ window speech-synthesis)))
                  (cond ((or (not (eql gen speak-gen)) (not synth))
                         (stop-speech-keepalive))
                        ((and (ps:@ synth speaking) (not (ps:@ synth paused)))
                         (setf speak-saw-active t)
                         (ps:chain synth (resume)))
                        ((and speak-saw-active (not (ps:@ synth speaking)) (not (ps:@ synth pending)))
                         (stop-speech-keepalive)
                         (setf active-utterance nil
                               speak-saw-active nil)
                         (set-speaking-ui nil)))))
              5000)))

     (defun play-speech-chime ()
       (ps:try
        (let ((ac (or (ps:@ window -audio-context) (ps:@ window webkit-audio-context))))
          (when ac
            (unless chime-ctx
              (setf chime-ctx (ps:new (ac))))
            (when (eql (ps:@ chime-ctx state) "suspended")
              (let ((res (ps:chain chime-ctx (resume))))
                (when (and res (ps:@ res catch))
                  (ps:chain res (catch (lambda () nil))))))
            (let ((now (ps:@ chime-ctx current-time)))
              (defun chime-note (freq offset dur)
                (let ((osc (ps:chain chime-ctx (create-oscillator)))
                      (gain (ps:chain chime-ctx (create-gain)))
                      (t0 (+ now offset)))
                  (setf (ps:@ osc type) "sine"
                        (ps:@ osc frequency value) freq)
                  (ps:chain gain gain (set-value-at-time 0.001 t0))
                  (ps:chain gain gain (exponential-ramp-to-value-at-time 0.11 (+ t0 0.02)))
                  (ps:chain gain gain (exponential-ramp-to-value-at-time 0.001 (+ t0 dur)))
                  (ps:chain osc (connect gain))
                  (ps:chain gain (connect (ps:@ chime-ctx destination)))
                  (ps:chain osc (start t0))
                  (ps:chain osc (stop (+ t0 dur 0.02)))))
              (chime-note 523.25 0.0 0.11)
              (chime-note 783.99 0.08 0.16))))
        (:catch (e) nil)))

     (defun open-voice-sheet ()
       (populate-voices)
       (sync-tone-ui)
       (open-sheet "bt-sheet-voice"))

     (defun preview-speech-text ()
       (let ((cur (ps:chain (or (ps:@ el-input value) "") (trim))))
         (if (> (ps:@ cur length) 0) cur "Hello from BigText.")))

     (defun apply-tone (id preview?)
       (let ((p (aref tone-presets id)))
         (when p
           (setf st-tone id
                 st-pitch (ps:@ p pitch)
                 st-rate (ps:@ p rate))
           (bt-ls-set "bt-tone" st-tone)
           (bt-ls-set "bt-pitch" (format-pitch st-pitch))
           (bt-ls-set "bt-rate" (ps:chain st-rate (to-fixed 2)))
           (sync-tone-ui)
           (when preview?
             (speak-text (preview-speech-text))))))

     (defun speak-text (override-text)
       (let ((txt (ps:chain (or override-text (ps:@ el-input value) "") (trim))))
         (unless (ps:@ window speech-synthesis)
           (show-toast "Speech is not supported in this browser" nil nil 2600)
           (return-from speak-text nil))
         (when (and speaking? (not override-text))
           (cancel-speech)
           (return-from speak-text nil))
         (when (eql (ps:@ txt length) 0)
           (show-toast "Type something to speak" nil nil 2000)
           (return-from speak-text nil))
         (let* ((synth (ps:@ window speech-synthesis))
                (voices (ps:chain synth (get-voices)))
                (voice (speech-voice)))
           (when (and (> (ps:@ voices length) 0) (not voice))
             (setf pending-speak-text txt)
             (let ((vs (bt-by-id "bt-sheet-voice")))
               (if (and vs (ps:chain vs class-list (contains "bt-open")))
                   (progn
                     (populate-voices)
                     (show-toast "Pick an online voice to speak" nil nil 2600))
                   (open-voice-sheet)))
             (return-from speak-text nil))
           (setf pending-speak-text nil)
           (ps:try
            (progn
              (incf speak-gen)
              (stop-speech-keepalive)
              (setf speak-saw-active nil)
              (when (or (ps:@ synth speaking) (ps:@ synth pending))
                (ps:chain synth (cancel)))
              (when (ps:@ synth paused)
                (ps:chain synth (resume)))
              (let ((gen speak-gen)
                    (u (ps:new (-speech-synthesis-utterance txt))))
                (setf (ps:@ u rate) st-rate
                      (ps:@ u pitch) st-pitch)
                (if voice
                    (setf (ps:@ u voice) voice
                          (ps:@ u lang) (or (ps:@ voice lang) (ps:@ navigator language) "en-US"))
                    (progn
                      (setf (ps:@ u lang) (or (ps:@ navigator language) "en-US"))
                      (schedule-voice-refresh)))
                (setf active-utterance u)
                (setf (ps:@ u onstart)
                      (lambda ()
                        (when (eql gen speak-gen)
                          (setf speak-saw-active t)
                          (set-speaking-ui t)))
                      (ps:@ u onerror)
                      (lambda (e)
                        (when (eql gen speak-gen)
                          (stop-speech-keepalive)
                          (when (eql active-utterance u) (setf active-utterance nil))
                          (setf speak-saw-active nil)
                          (set-speaking-ui nil)
                          (let ((err (and e (ps:@ e error))))
                            (unless (or (eql err "canceled") (eql err "interrupted"))
                              (show-toast (if err (+ "Speech failed: " err) "Speech failed") nil nil 3000)))))
                      (ps:@ u onend)
                      (lambda ()
                        (when (eql gen speak-gen)
                          (stop-speech-keepalive)
                          (when (eql active-utterance u) (setf active-utterance nil))
                          (setf speak-saw-active nil)
                          (set-speaking-ui nil)
                          (when (and (not override-text) st-clear-after-speech)
                            (clear-canvas t)))))
                (set-speaking-ui t)
                (when st-chime (play-speech-chime))
                (start-speech-keepalive gen)
                (ps:chain synth (speak u))))
            (:catch (e)
              (stop-speech-keepalive)
              (setf active-utterance nil
                    speak-saw-active nil)
              (set-speaking-ui nil)
              (show-toast "Unable to start speech" nil nil 2200))))))

     ;; -------- Clear Canvas with Undo --------
     (defun clear-canvas (from-speech?)
       (let ((prev (ps:@ el-input value)))
         (when (> (ps:@ (ps:chain prev (trim)) length) 0)
           (record-recent prev)
           (setf undo-text prev)
           (setf (ps:@ el-input value) ""
                 st-text "")
           (bt-ls-set "bt-text" "")
           (fit-editor)
           (unless from-speech?
             (show-toast "Cleared" "Undo"
                         (lambda ()
                           (when undo-text
                             (setf (ps:@ el-input value) undo-text
                                   st-text undo-text)
                             (bt-ls-set "bt-text" undo-text)
                             (fit-editor)
                             (setf undo-text nil)))
                         4000))
           (when (and (not from-speech?) st-focus-after-clear)
             (ps:chain el-input (focus))))))

     ;; -------- Screen Wake Lock & Fullscreen --------
     ;; The display says "Screen stays on" only once the lock is held, and says
     ;; so when the browser has no Wake Lock or refuses it.  disp-gen counts
     ;; each entry to and exit from the display: a lock granted after the
     ;; display it was asked for has closed is released at once.
     (defun wake-lock-unheld (why announce?)
       (when (and announce? disp-open)
         (show-display-toast (+ why " The screen may turn off. Tap anywhere to hide.") 4200)))

     (defun drop-lock (wl)
       (ps:try (ps:chain wl (release) (catch (lambda () nil))) (:catch (e) nil)))

     (defun acquire-wake-lock (announce?)
       (let ((gen disp-gen))
         (if (not (and (ps:@ navigator wake-lock) (ps:@ navigator wake-lock request)))
             (wake-lock-unheld "This browser cannot keep the screen on." announce?)
             (ps:try
              (ps:chain navigator wake-lock (request "screen")
                        (then (lambda (wl)
                                (if (or (not disp-open) (not (eql gen disp-gen)))
                                    (drop-lock wl)
                                    (progn
                                      (when (and wake-lock (not (eql wake-lock wl)))
                                        (drop-lock wake-lock))
                                      (setf wake-lock wl)
                                      (ps:chain wl (add-event-listener "release"
                                                     (lambda () (when (eql wake-lock wl) (setf wake-lock nil)))))
                                      (when announce?
                                        (show-display-toast "Screen stays on. Tap anywhere to hide." 3000))))))
                        (catch (lambda ()
                                 (when (eql gen disp-gen)
                                   (wake-lock-unheld "Keeping the screen on was refused." announce?)))))
              (:catch (e)
                (wake-lock-unheld "Keeping the screen on was refused." announce?))))))

     (defun release-wake-lock ()
       (when wake-lock
         (drop-lock wake-lock)
         (setf wake-lock nil)))

     ;; -------- Display Mode & Marquee Animation --------
     (defun stop-marquee ()
       (when disp-raf
         (cancel-animation-frame disp-raf)
         (setf disp-raf nil)))

     (defun start-marquee ()
       (stop-marquee)
       (when (and disp-open (or (eql disp-mode "scroll-left") (eql disp-mode "scroll-up")))
         (let* ((raw (or (ps:@ el-input value) ""))
                (txt (if (> (ps:@ (ps:chain raw (trim)) length) 0) raw "BigText"))
                (vw (ps:@ window inner-width))
                (vh (ps:@ window inner-height))
                (speed (aref disp-speeds disp-speed-idx)))
           (if (eql disp-mode "scroll-left")
               (let ((fs (ps:chain -math (max 42 (ps:chain -math (min 240 (ps:chain -math (floor (* vh 0.54)))))))))
                 (setf (ps:@ el-mq-text text-content) (ps:chain txt (replace (ps:regex "/\\s+/g") " "))
                       (ps:@ el-mq-text style font-size) (+ fs "px"))
                 (let ((tw (ps:chain -math (max 120 (ps:@ el-mq-text scroll-width))))
                       (pos vw)
                       (last-ts nil)
                       (px-per-sec (* (ps:chain -math (max 140 (* vw 0.42))) speed)))
                   (defun tick-left (ts)
                     (when (and disp-open (eql disp-mode "scroll-left"))
                       (when last-ts
                         (let ((dt (ps:chain -math (min 0.08 (/ (- ts last-ts) 1000.0)))))
                           (decf pos (* px-per-sec dt))
                           (when (< pos (- (+ tw 40)))
                             (setf pos (+ vw 24)))))
                       (setf last-ts ts
                             (ps:@ el-mq-text style transform)
                             (+ "translate3d(" (ps:chain -math (round pos)) "px,-50%,0)"))
                       (setf disp-raf (request-animation-frame tick-left))))
                   (setf disp-raf (request-animation-frame tick-left))))
               (let ((fs (ps:chain -math (max 34 (ps:chain -math (min 116 (ps:chain -math (floor (* vw 0.14)))))))))
                 (setf (ps:@ el-mq-text text-content) txt
                       (ps:@ el-mq-text style font-size) (+ fs "px"))
                 (let ((th (ps:chain -math (max 80 (ps:@ el-mq-text scroll-height))))
                       (pos vh)
                       (last-ts nil)
                       (px-per-sec (* (ps:chain -math (max 95 (* vh 0.24))) speed)))
                   (defun tick-up (ts)
                     (when (and disp-open (eql disp-mode "scroll-up"))
                       (when last-ts
                         (let ((dt (ps:chain -math (min 0.08 (/ (- ts last-ts) 1000.0)))))
                           (decf pos (* px-per-sec dt))
                           (when (< pos (- (+ th 40)))
                             (setf pos (+ vh 24)))))
                       (setf last-ts ts
                             (ps:@ el-mq-text style transform)
                             (+ "translate3d(0," (ps:chain -math (round pos)) "px,0)"))
                       (setf disp-raf (request-animation-frame tick-up))))
                   (setf disp-raf (request-animation-frame tick-up))))))))

     (defun set-display-mode (mode)
       (if (and (eql disp-mode mode) (or (eql mode "scroll-left") (eql mode "scroll-up")))
           (progn
             (setf disp-speed-idx (rem (+ disp-speed-idx 1) 3))
             (show-display-toast (+ "Speed: " (aref disp-speed-names disp-speed-idx)) 1600))
           (setf disp-mode mode))
       (ps:chain el-display (set-attribute "data-mode" disp-mode))
       (let ((b-fit (bt-by-id "bt-mode-fit"))
             (b-left (bt-by-id "bt-mode-left"))
             (b-up (bt-by-id "bt-mode-up")))
         (when b-fit (ps:chain b-fit class-list (toggle "bt-active" (eql disp-mode "fit"))))
         (when b-left (ps:chain b-left class-list (toggle "bt-active" (eql disp-mode "scroll-left"))))
         (when b-up (ps:chain b-up class-list (toggle "bt-active" (eql disp-mode "scroll-up")))))
       (if (eql disp-mode "fit")
           (progn (stop-marquee) (fit-display))
           (start-marquee)))

     (defun sync-flip-ui ()
       (ps:chain el-disp-stage class-list (toggle "bt-flipped" st-flip-180))
       (let ((b (bt-by-id "bt-disp-flip"))
             (cb (bt-by-id "bt-opt-flip-180")))
         (when b (ps:chain b class-list (toggle "bt-active" st-flip-180)))
         (when cb (setf (ps:@ cb checked) st-flip-180))))

     (defun enter-display ()
       (hide-toast)
       (close-all-sheets)
       (ps:chain el-input (blur))
       (record-recent (ps:@ el-input value))
       (setf disp-open t)
       (incf disp-gen)
       (ps:chain el-display class-list (add "bt-open"))
       (ps:chain el-display class-list (remove "bt-controls-hidden"))
       (sync-flip-ui)
       (set-display-mode "fit")
       (show-display-toast "Tap anywhere to hide." 3000)
       (acquire-wake-lock t)
       (ps:try
        (when (and (ps:@ document document-element request-fullscreen)
                   (not (ps:@ document fullscreen-element)))
          (ps:chain document document-element (request-fullscreen) (catch (lambda () nil))))
        (:catch (e) nil)))

     (defun exit-display ()
       (setf disp-open nil)
       (incf disp-gen)
       (stop-marquee)
       (release-wake-lock)
       (ps:chain el-display class-list (remove "bt-open"))
       (ps:chain el-display class-list (remove "bt-flashing"))
       (ps:chain el-display class-list (remove "bt-boost"))
       (setf disp-flash nil disp-boost nil)
       (let ((bc (bt-by-id "bt-disp-contrast"))
             (bf (bt-by-id "bt-disp-flash")))
         (when bc (ps:chain bc class-list (remove "bt-active")))
         (when bf (ps:chain bf class-list (remove "bt-active"))))
       (ps:try
        (when (ps:@ document fullscreen-element)
          (ps:chain document (exit-fullscreen) (catch (lambda () nil))))
        (:catch (e) nil))
       (fit-editor))

     ;; -------- Bottom Sheets --------
     (defun close-all-sheets ()
       (let ((bds (ps:chain document (query-selector-all ".bt-backdrop"))))
         (dotimes (i (ps:@ bds length))
           (ps:chain (aref bds i) class-list (remove "bt-open")))))

     (defun open-sheet (id)
       (hide-toast)
       (close-all-sheets)
       (ps:chain el-input (blur))
       (let ((el (bt-by-id id)))
         (when el (ps:chain el class-list (add "bt-open")))))

     ;; The address to share, never this page's own /sessions/<id>/ one (that
     ;; address is this visit).  A deployed page carries d=<name> in its query:
     ;; on the deployment's own host (<name>.<domain>) its root is the app;
     ;; elsewhere (the lab's host) the deployment's path is, as biritch links.
     ;; A lab preview links back to its session; a session with neither is a
     ;; local load (load.lisp), published at /bigtext.
     (defun share-url ()
       (let* ((q (ps:new (-u-r-l-search-params (ps:@ location search))))
              (d (ps:chain q (get "d")))
              (s (ps:chain q (get "session")))
              (origin (ps:@ location origin))
              (host-label (aref (ps:chain (ps:@ location hostname) (split ".")) 0)))
         (cond ((and d (eql host-label d)) (+ origin "/"))
               (d (+ origin "/prompt-lab/d/" (encode-u-r-i-component d)))
               (s (+ origin "/prompt-lab/app?session=" (encode-u-r-i-component s)))
               ((eql (ps:chain (ps:@ location pathname) (index-of "/sessions/")) 0) (+ origin "/bigtext"))
               (t (+ origin (ps:@ location pathname))))))

     (defun open-qr-sheet ()
       (let ((url (share-url))
             (target (bt-by-id "bt-qr-target"))
             (lbl (bt-by-id "bt-qr-url")))
         (when target
           (let ((svg (qr-svg-for-text url)))
             (if svg
                 (setf (ps:@ target inner-h-t-m-l) svg)
                 (let ((p (ps:chain document (create-element "div"))))
                   (setf (ps:@ p class-name) "bt-empty-note"
                         (ps:@ p text-content)
                         (+ "This link is too long for a QR code here ("
                            (ps:@ (qr-utf8-bytes url) length) " bytes; the most is "
                            qr-max-bytes "). Use Copy link instead.")
                         (ps:@ target inner-h-t-m-l) "")
                   (ps:chain target (append-child p))))))
         (when lbl (setf (ps:@ lbl text-content) url))
         (open-sheet "bt-sheet-qr")))

     (defun share-app-link ()
       (let ((url (share-url)))
         (if (ps:@ navigator share)
             (ps:chain navigator (share (ps:create :title "BigText" :text "Free, ad-free giant text display" :url url))
                       (catch (lambda () nil)))
             (if (and (ps:@ navigator clipboard) (ps:@ navigator clipboard write-text))
                 (ps:chain navigator clipboard (write-text url)
                           (then (lambda () (show-toast "Link copied" nil nil 2200)))
                           (catch (lambda () (show-toast url nil nil 3000))))
                 (show-toast url nil nil 3000)))))

     ;; -------- Event Wiring --------
     (ps:chain el-stage (add-event-listener "click"
       (lambda (e)
         (when (not (eql (ps:@ e target) el-input))
           (ps:chain el-input (focus))))))

     (ps:chain el-input (add-event-listener "input"
       (lambda ()
         (hide-toast)
         (setf st-text (ps:@ el-input value))
         (bt-ls-set "bt-text" st-text)
         (fit-editor))))

     (ps:chain el-input (add-event-listener "keydown"
       (lambda (e)
         (when (and (eql (ps:@ e key) "Enter") (or (ps:@ e ctrl-key) (ps:@ e meta-key)))
           (ps:chain e (prevent-default))
           (enter-display)))))

     (ps:chain document (add-event-listener "keydown"
       (lambda (e)
         (when (eql (ps:@ e key) "Escape")
           (let ((any-open (ps:chain document (query-selector ".bt-backdrop.bt-open"))))
             (cond (any-open (close-all-sheets))
                   (disp-open (exit-display))))))))

     ;; Toolbar buttons
     (ps:chain (bt-by-id "bt-btn-settings") (add-event-listener "click"
       (lambda () (update-voice-summary) (open-sheet "bt-sheet-settings"))))
     (ps:chain (bt-by-id "bt-btn-themes") (add-event-listener "click"
       (lambda () (open-sheet "bt-sheet-themes"))))
     (ps:chain (bt-by-id "bt-btn-clear") (add-event-listener "click"
       (lambda () (clear-canvas nil))))
     (ps:chain (bt-by-id "bt-btn-speak") (add-event-listener "click"
       (lambda () (speak-text nil))))
     (when (bt-by-id "bt-btn-voice")
       (ps:chain (bt-by-id "bt-btn-voice") (add-event-listener "click" open-voice-sheet)))
     (ps:chain (bt-by-id "bt-btn-saved") (add-event-listener "click"
       (lambda () (render-saved-sheet) (open-sheet "bt-sheet-saved"))))
     (ps:chain (bt-by-id "bt-btn-display") (add-event-listener "click"
       (lambda () (enter-display))))

     ;; Theme cards
     (let ((tcards (ps:chain document (query-selector-all ".bt-tcard"))))
       (dotimes (i (ps:@ tcards length))
         (let ((card (aref tcards i)))
           (ps:chain card (add-event-listener "click"
             (make-theme-fn (ps:chain card (get-attribute "data-theme"))))))))

     ;; Sheet backdrops & close buttons
     (let ((bds (ps:chain document (query-selector-all ".bt-backdrop"))))
       (dotimes (i (ps:@ bds length))
         (let ((bd (aref bds i)))
           (ps:chain bd (add-event-listener "click"
             (lambda (e)
               (when (eql (ps:@ e target) (ps:@ e current-target)) (close-all-sheets))))))))
     (let ((cls (ps:chain document (query-selector-all ".bt-sheet-close"))))
       (dotimes (i (ps:@ cls length))
         (ps:chain (aref cls i) (add-event-listener "click" close-all-sheets))))

     ;; Saved phrases action
     (ps:chain (bt-by-id "bt-save-current-btn") (add-event-listener "click"
       (lambda () (save-phrase (ps:@ el-input value)))))

     ;; Settings & Voice/Tone controls
     (defun make-tone-fn (tid)
       (lambda () (apply-tone tid t)))

     (let ((cb-cs (bt-by-id "bt-opt-clear-speech"))
           (cb-fc (bt-by-id "bt-opt-focus-clear"))
           (cb-fl (bt-by-id "bt-opt-flip-180"))
           (cb-chime (bt-by-id "bt-opt-chime"))
           (sel-v (bt-by-id "bt-voice-select"))
           (rng-p (bt-by-id "bt-pitch-range"))
           (rng-r (bt-by-id "bt-rate-range"))
           (tbtns (ps:chain document (query-selector-all ".bt-tone-btn")))
           (btn-sv (bt-by-id "bt-settings-voice-btn"))
           (btn-on (bt-by-id "bt-btn-use-online"))
           (btn-sp (bt-by-id "bt-btn-speak-sheet")))
       (when cb-cs
         (setf (ps:@ cb-cs checked) st-clear-after-speech)
         (ps:chain cb-cs (add-event-listener "change"
           (lambda ()
             (setf st-clear-after-speech (ps:@ cb-cs checked))
             (bt-ls-set "bt-clear-speech" (if st-clear-after-speech "1" "0"))))))
       (when cb-fc
         (setf (ps:@ cb-fc checked) st-focus-after-clear)
         (ps:chain cb-fc (add-event-listener "change"
           (lambda ()
             (setf st-focus-after-clear (ps:@ cb-fc checked))
             (bt-ls-set "bt-focus-clear" (if st-focus-after-clear "1" "0"))))))
       (when cb-fl
         (setf (ps:@ cb-fl checked) st-flip-180)
         (ps:chain cb-fl (add-event-listener "change"
           (lambda ()
             (setf st-flip-180 (ps:@ cb-fl checked))
             (bt-ls-set "bt-flip-180" (if st-flip-180 "1" "0"))
             (sync-flip-ui)))))
       (when cb-chime
         (setf (ps:@ cb-chime checked) st-chime)
         (ps:chain cb-chime (add-event-listener "change"
           (lambda ()
             (setf st-chime (ps:@ cb-chime checked))
             (bt-ls-set "bt-chime" (if st-chime "1" "0"))))))
       (when btn-sv
         (ps:chain btn-sv (add-event-listener "click" open-voice-sheet)))
       (when sel-v
         (ps:chain sel-v (add-event-listener "change"
           (lambda ()
             (setf st-voice-uri (ps:@ sel-v value))
             (bt-ls-set "bt-voice-uri" st-voice-uri)
             (populate-voices)))))
       (dotimes (i (ps:@ tbtns length))
         (let ((btn (aref tbtns i)))
           (ps:chain btn (add-event-listener "click"
             (make-tone-fn (ps:chain btn (get-attribute "data-tone")))))))
       (when rng-p
         (ps:chain rng-p (add-event-listener "input"
           (lambda ()
             (setf st-pitch (clamp-speech-num (ps:@ rng-p value) 0.5 2.0 1.0)
                   st-tone "custom")
             (bt-ls-set "bt-pitch" (format-pitch st-pitch))
             (bt-ls-set "bt-tone" "custom")
             (sync-tone-ui)))))
       (when rng-r
         (ps:chain rng-r (add-event-listener "input"
           (lambda ()
             (setf st-rate (clamp-speech-num (ps:@ rng-r value) 0.5 2.0 1.0)
                   st-tone "custom")
             (bt-ls-set "bt-rate" (ps:chain st-rate (to-fixed 2)))
             (bt-ls-set "bt-tone" "custom")
             (sync-tone-ui)))))
       (when btn-on
         (ps:chain btn-on (add-event-listener "click"
           (lambda ()
             (let ((best-on (best-online-voice)))
               (when best-on
                 (setf st-voice-uri (ps:@ best-on voice-u-r-i))
                 (bt-ls-set "bt-voice-uri" st-voice-uri)
                 (populate-voices)
                 (let ((cur (ps:chain (or (ps:@ el-input value) "") (trim)))
                       (p pending-speak-text))
                   (setf pending-speak-text nil)
                   (cond ((and p (> (ps:@ cur length) 0) (eql p cur))
                          (close-all-sheets)
                          (speak-text nil))
                         (p (speak-text p))
                         (t (speak-text (preview-speech-text)))))))))))
       (when btn-sp
         (ps:chain btn-sp (add-event-listener "click"
           (lambda ()
             (let ((cur (ps:chain (or (ps:@ el-input value) "") (trim))))
               (close-all-sheets)
               (speak-text (if (> (ps:@ cur length) 0) nil "Hello from BigText."))))))))

     (ps:chain (bt-by-id "bt-btn-test-voice") (add-event-listener "click"
       (lambda () (speak-text (preview-speech-text)))))
     (ps:chain (bt-by-id "bt-btn-share-link") (add-event-listener "click" share-app-link))
     (ps:chain (bt-by-id "bt-btn-show-qr") (add-event-listener "click" open-qr-sheet))
     (ps:chain (bt-by-id "bt-qr-copy-btn") (add-event-listener "click" share-app-link))

     ;; Display Mode controls
     (ps:chain el-disp-stage (add-event-listener "click"
       (lambda ()
         (ps:chain el-disp-toast class-list (remove "bt-show"))
         (ps:chain el-display class-list (toggle "bt-controls-hidden")))))
     (ps:chain (bt-by-id "bt-disp-back") (add-event-listener "click"
       (lambda (e) (ps:chain e (stop-propagation)) (exit-display))))
     (ps:chain (bt-by-id "bt-disp-contrast") (add-event-listener "click"
       (lambda (e)
         (ps:chain e (stop-propagation))
         (setf disp-boost (not disp-boost))
         (ps:chain el-display class-list (toggle "bt-boost" disp-boost))
         (ps:chain (bt-by-id "bt-disp-contrast") class-list (toggle "bt-active" disp-boost)))))
     (ps:chain (bt-by-id "bt-disp-flash") (add-event-listener "click"
       (lambda (e)
         (ps:chain e (stop-propagation))
         (setf disp-flash (not disp-flash))
         (ps:chain el-display class-list (toggle "bt-flashing" disp-flash))
         (ps:chain (bt-by-id "bt-disp-flash") class-list (toggle "bt-active" disp-flash)))))
     (ps:chain (bt-by-id "bt-disp-flip") (add-event-listener "click"
       (lambda (e)
         (ps:chain e (stop-propagation))
         (setf st-flip-180 (not st-flip-180))
         (bt-ls-set "bt-flip-180" (if st-flip-180 "1" "0"))
         (sync-flip-ui))))
     (ps:chain (bt-by-id "bt-mode-fit") (add-event-listener "click"
       (lambda (e) (ps:chain e (stop-propagation)) (set-display-mode "fit"))))
     (ps:chain (bt-by-id "bt-mode-left") (add-event-listener "click"
       (lambda (e) (ps:chain e (stop-propagation)) (set-display-mode "scroll-left"))))
     (ps:chain (bt-by-id "bt-mode-up") (add-event-listener "click"
       (lambda (e) (ps:chain e (stop-propagation)) (set-display-mode "scroll-up"))))

     ;; Re-acquire wake lock when returning to foreground in display mode
     (ps:chain document (add-event-listener "visibilitychange"
       (lambda ()
         (when (and disp-open (eql (ps:@ document visibility-state) "visible"))
           (acquire-wake-lock nil)))))

     ;; Resize & visualViewport listeners
     (ps:chain window (add-event-listener "resize" sync-viewport))
     (ps:chain window (add-event-listener "orientationchange"
       (lambda () (set-timeout sync-viewport 120))))
     (when (ps:@ window visual-viewport)
       (ps:chain window visual-viewport (add-event-listener "resize" sync-viewport))
       (ps:chain window visual-viewport (add-event-listener "scroll" sync-viewport)))
     (when (not (eql (ps:typeof -resize-observer) "undefined"))
       (let ((ro (ps:new (-resize-observer (lambda () (fit-editor) (when disp-open (fit-display)))))))
         (ps:chain ro (observe el-stage))))

     ;; Speech voices async load
     (when (ps:@ window speech-synthesis)
       (let ((synth (ps:@ window speech-synthesis)))
         (if (ps:@ synth add-event-listener)
             (ps:chain synth (add-event-listener "voiceschanged" populate-voices))
             (setf (ps:@ synth onvoiceschanged) populate-voices))
         (populate-voices)
         (when (eql (ps:@ (ps:chain synth (get-voices)) length) 0)
           (set-timeout populate-voices 250)
           (set-timeout populate-voices 1000))))

     ;; Initial state hydration
     (setf (ps:@ el-input value) st-text)
     (apply-theme st-theme)
     (sync-tone-ui)
     (sync-viewport))))

;;; ---------------- HTML Shell Builder ----------------

(defun bt-theme-cards-html ()
  "Render all 6 theme categories and 23 unlocked theme cards."
  (with-lhtml-string ()
    (dolist (cat *bt-theme-categories*)
      (let ((cat-id (getf cat :id))
            (label (getf cat :label))
            (icon (getf cat :icon)))
        (htm
         (:section :class "bt-cat"
           (:h3 :class "bt-cat-title" (str (bt-esc-html label)) " " (str icon))
           (:div :class "bt-tgrid"
             (dolist (th (bt-themes-in-category cat-id))
               (htm
                (:button :type "button"
                         :class "bt-tcard"
                         :data-theme (getf th :id)
                         :data-overlay (getf th :overlay)
                         :aria-label (format nil "Theme ~a" (getf th :name))
                         (:span :class "bt-tcard-label" (str (bt-esc-html (getf th :card-label))))))))))))))

(defun bt-render-body-html ()
  "Render the complete BigText application DOM, inline CSS, and Parenscript."
  (with-lhtml-string ()
    (:style (str (bt-full-css)))
    (:div :id "bt-root" :data-theme "light" :data-dark "false" :data-overlay "none"
      ;; Main editable canvas
      (:main :id "bt-stage"
        (:div :class "bt-overlay" :aria-hidden "true")
        (:textarea :id "bt-input"
                   :rows "1"
                   :placeholder "Tap to type..."
                   :aria-label "BigText message"
                   :autocomplete "off"
                   :autocapitalize "sentences"
                   :spellcheck "true"))

      ;; 6-icon bottom toolbar (zero ads, zero upsell banners)
      (:nav :id "bt-toolbar" :aria-label "BigText tools"
        (:button :type "button" :id "bt-btn-settings" :class "bt-tbtn" :title "Settings" :aria-label "Settings"
                 (str *bt-svg-settings*))
        (:button :type "button" :id "bt-btn-themes" :class "bt-tbtn" :title "Themes" :aria-label "Themes"
                 (str *bt-svg-palette*))
        (:button :type "button" :id "bt-btn-clear" :class "bt-tbtn" :title "Clear text" :aria-label "Clear text"
                 (str *bt-svg-trash*))
        (:div :class "bt-speak-group"
          (:button :type "button" :id "bt-btn-speak" :class "bt-tbtn" :title "Speak text" :aria-label "Speak text"
                   (str *bt-svg-speaker*))
          (:button :type "button" :id "bt-btn-voice" :class "bt-vpill" :title "Voice and tone" :aria-label "Voice and tone"
                   (str *bt-svg-voice-tune*)
                   (:span :id "bt-voice-pill-label" "Natural")))
        (:button :type "button" :id "bt-btn-saved" :class "bt-tbtn" :title "Saved phrases" :aria-label "Saved phrases"
                 (str *bt-svg-save*))
        (:button :type "button" :id "bt-btn-display" :class "bt-tbtn" :title "Fullscreen display" :aria-label "Fullscreen display"
                 (str *bt-svg-signboard*)))

      ;; Offscreen auto-fit measurement mirror
      (:div :id "bt-mirror" :aria-hidden "true")

      ;; Floating toast with optional Undo button
      (:div :id "bt-toast" :role "status" :aria-live "polite"
        (:span :id "bt-toast-msg")
        (:button :type "button" :id "bt-toast-action" :style "display:none"))

      ;; Fullscreen Signboard Display Mode
      (:div :id "bt-display" :data-mode "fit" :role "dialog" :aria-label "Signboard display"
        (:div :class "bt-overlay" :aria-hidden "true")
        (:div :id "bt-display-toast" "Tap anywhere to hide.")
        (:div :id "bt-display-stage"
          (:div :id "bt-display-text")
          (:div :id "bt-marquee-wrap"
            (:div :id "bt-marquee-text")))
        (:div :id "bt-display-dock" :aria-label "Display controls"
          (:button :type "button" :id "bt-disp-back" :class "bt-dbtn" :title "Back to editor" :aria-label "Back to editor"
                   (str *bt-svg-back*))
          (:button :type "button" :id "bt-disp-contrast" :class "bt-dbtn" :title "High contrast invert" :aria-label "High contrast invert"
                   (str *bt-svg-contrast*))
          (:button :type "button" :id "bt-disp-flash" :class "bt-dbtn" :title "Flash display" :aria-label "Flash display"
                   (str *bt-svg-flash*))
          (:button :type "button" :id "bt-disp-flip" :class "bt-dbtn" :title "Flip 180 degrees" :aria-label "Flip 180 degrees"
                   (str *bt-svg-flip*))
          (:div :id "bt-disp-modes" :role "group" :aria-label "Display layout mode"
            (:button :type "button" :id "bt-mode-fit" :class "bt-mbtn bt-active" :title "Fit to screen" :aria-label "Fit to screen"
                     (str *bt-svg-fit*))
            (:button :type "button" :id "bt-mode-left" :class "bt-mbtn" :title "Scroll left (tap again for speed)" :aria-label "Scroll left"
                     (str *bt-svg-scroll-left*))
            (:button :type "button" :id "bt-mode-up" :class "bt-mbtn" :title "Scroll up (tap again for speed)" :aria-label "Scroll up"
                     (str *bt-svg-scroll-up*)))))

      ;; Themes Bottom Sheet
      (:div :id "bt-sheet-themes" :class "bt-backdrop" :role "dialog" :aria-modal "true" :aria-label "Themes"
        (:div :class "bt-sheet"
          (:div :class "bt-sheet-head"
            (:div :class "bt-sheet-handle")
            (:h2 :class "bt-sheet-title" "Themes")
            (:button :type "button" :class "bt-sheet-close" :aria-label "Close themes" (str *bt-svg-close*)))
          (:div :class "bt-sheet-body"
            (str (bt-theme-cards-html)))))

      ;; Saved Phrases & Recent History Sheet
      (:div :id "bt-sheet-saved" :class "bt-backdrop" :role "dialog" :aria-modal "true" :aria-label "Saved phrases"
        (:div :class "bt-sheet"
          (:div :class "bt-sheet-head"
            (:div :class "bt-sheet-handle")
            (:h2 :class "bt-sheet-title" "Saved Phrases")
            (:button :type "button" :class "bt-sheet-close" :aria-label "Close saved phrases" (str *bt-svg-close*)))
          (:div :class "bt-sheet-body"
            (:button :type "button" :id "bt-save-current-btn" :class "bt-primary-btn" "Save current text")
            (:div :class "bt-sec-h" "Saved")
            (:div :id "bt-saved-list" :class "bt-plist")
            (:div :class "bt-sec-h" "Recent")
            (:div :id "bt-recent-list" :class "bt-plist"))))

      ;; Voice & Tone Bottom Sheet
      (:div :id "bt-sheet-voice" :class "bt-backdrop" :role "dialog" :aria-modal "true" :aria-label "Voice and tone"
        (:div :class "bt-sheet"
          (:div :class "bt-sheet-head"
            (:div :class "bt-sheet-handle")
            (:h2 :class "bt-sheet-title" "Voice & Tone")
            (:button :type "button" :class "bt-sheet-close" :aria-label "Close voice and tone" (str *bt-svg-close*)))
          (:div :class "bt-sheet-body"
            (:div :class "bt-srow-col"
              (:div :class "bt-slabel" (str *bt-svg-speaker*) (:span "Voice"))
              (:select :id "bt-voice-select" :class "bt-select" :aria-label "Speech voice"
                (:option :value "" "Default on-device voice"))
              (:div :id "bt-voice-note" :class "bt-sdesc"
                    "Speech uses an on-device voice unless you pick an online one, which sends the spoken text to its provider.")
              (:button :type "button" :id "bt-btn-use-online" :class "bt-online-btn" :style "display:none"
                       "Use online voice & Speak"))
            (:div :class "bt-srow-col"
              (:div :class "bt-tone-head"
                (:div :class "bt-slabel" (str *bt-svg-voice-tune*) (:span "Tone"))
                (:span :id "bt-tone-badge" :class "bt-tone-badge" "Natural"))
              (:div :id "bt-tone-grid" :class "bt-tone-grid"
                (:button :type "button" :class "bt-tone-btn bt-selected" :data-tone "natural"
                         (:span "Natural") (:span :class "bt-tone-sub" "1.00 pitch · 1.0×"))
                (:button :type "button" :class "bt-tone-btn" :data-tone "warm"
                         (:span "Warm / Deep") (:span :class "bt-tone-sub" "0.78 pitch · 0.92×"))
                (:button :type "button" :class "bt-tone-btn" :data-tone "bright"
                         (:span "Bright / Crisp") (:span :class "bt-tone-sub" "1.18 pitch · 1.05×"))
                (:button :type "button" :class "bt-tone-btn" :data-tone "calm"
                         (:span "Calm / Slow") (:span :class "bt-tone-sub" "0.90 pitch · 0.8×"))
                (:button :type "button" :class "bt-tone-btn" :data-tone "announce"
                         (:span "Announce / Clear") (:span :class "bt-tone-sub" "1.02 pitch · 0.9×"))
                (:button :type "button" :class "bt-tone-btn" :data-tone "lively"
                         (:span "Lively / Expressive") (:span :class "bt-tone-sub" "1.28 pitch · 1.12×")))
              (:div :class "bt-rate-row"
                (:span :class "bt-rate-lbl" "Pitch")
                (:input :type "range" :id "bt-pitch-range" :min "0.5" :max "2.0" :step "0.05" :value "1.00" :aria-label "Speech pitch")
                (:span :id "bt-pitch-val" :class "bt-rate-val" "1.00"))
              (:div :class "bt-rate-row"
                (:span :class "bt-rate-lbl" "Speed")
                (:input :type "range" :id "bt-rate-range" :min "0.5" :max "2.0" :step "0.05" :value "1.00" :aria-label "Speech speed")
                (:span :id "bt-rate-val" :class "bt-rate-val" "1.0×")))
            (:div :class "bt-srow"
              (:div
                (:div :class "bt-slabel" (:span "Chime before speaking"))
                (:div :class "bt-sdesc" "Play a gentle attention chime right before speaking."))
              (:label :class "bt-switch"
                (:input :type "checkbox" :id "bt-opt-chime" :aria-label "Chime before speaking")
                (:span :class "bt-slider")))
            (:div :class "bt-voice-actions"
              (:button :type "button" :id "bt-btn-test-voice" :class "bt-chip-btn" "Test")
              (:button :type "button" :id "bt-btn-speak-sheet" :class "bt-primary-btn" "Speak")))))

      ;; Settings Bottom Sheet
      (:div :id "bt-sheet-settings" :class "bt-backdrop" :role "dialog" :aria-modal "true" :aria-label "Settings"
        (:div :class "bt-sheet"
          (:div :class "bt-sheet-head"
            (:div :class "bt-sheet-handle")
            (:h2 :class "bt-sheet-title" "Settings")
            (:button :type "button" :class "bt-sheet-close" :aria-label "Close settings" (str *bt-svg-close*)))
          (:div :class "bt-sheet-body"
            (:div :class "bt-srow-col"
              (:div :class "bt-slabel" (str *bt-svg-speaker*) (:span "Voice & Tone"))
              (:button :type "button" :id "bt-settings-voice-btn" :class "bt-voice-summary-btn"
                (:div
                  (:div :style "font-weight:600;font-size:15px" "Customize voice, pitch & speed")
                  (:div :id "bt-settings-voice-summary" :class "bt-voice-summary-sub" "System default · Natural (1.0×)"))
                (:span :class "bt-voice-summary-cta" "Choose")))
            (:div :class "bt-srow"
              (:div
                (:div :class "bt-slabel" (str *bt-svg-speaker*) (:span "Clear text after speech")))
              (:label :class "bt-switch"
                (:input :type "checkbox" :id "bt-opt-clear-speech" :aria-label "Clear text after speech")
                (:span :class "bt-slider")))
            (:div :class "bt-srow"
              (:div
                (:div :class "bt-slabel" (:span "Flip display 180°"))
                (:div :class "bt-sdesc" "Rotate signboard text upside-down for showing across a table."))
              (:label :class "bt-switch"
                (:input :type "checkbox" :id "bt-opt-flip-180" :aria-label "Flip display 180 degrees")
                (:span :class "bt-slider")))
            (:div :class "bt-srow"
              (:div
                (:div :class "bt-slabel" (:span "Auto-open keyboard after Clear"))
                (:div :class "bt-sdesc" "Focus the text area immediately when you tap Clear."))
              (:label :class "bt-switch"
                (:input :type "checkbox" :id "bt-opt-focus-clear" :aria-label "Auto-open keyboard after Clear")
                (:span :class "bt-slider")))
            (:div :class "bt-srow-col"
              (:div :class "bt-slabel" (str *bt-svg-share*) (:span "Share this app"))
              (:div :class "bt-share-actions"
                (:button :type "button" :id "bt-btn-share-link" :class "bt-link-btn" (str *bt-svg-link*) (:span "Share link"))
                (:button :type "button" :id "bt-btn-show-qr" :class "bt-link-btn" (str *bt-svg-qr*) (:span "Show QR Code"))))
            (:div :class "bt-privacy"
              (str *bt-svg-info*)
              (:span "What you type and save is kept in this browser's storage; BigText does not send it anywhere. Speech uses an on-device voice unless you pick an online one, which sends the spoken text to its provider."))
            (:p :class "bt-colophon"
                "Built in Common Lisp with "
                (:a :href "https://genworks.com" :target "_blank" :rel "noopener noreferrer" "Gendl")
                " · Free, open source (AGPL-3.0), zero ads."))))

      ;; QR Code Modal Sheet
      (:div :id "bt-sheet-qr" :class "bt-backdrop" :role "dialog" :aria-modal "true" :aria-label "App QR Code"
        (:div :class "bt-sheet"
          (:div :class "bt-sheet-head"
            (:div :class "bt-sheet-handle")
            (:h2 :class "bt-sheet-title" "Scan to Open BigText")
            (:button :type "button" :class "bt-sheet-close" :aria-label "Close QR code" (str *bt-svg-close*)))
          (:div :class "bt-sheet-body"
            (:div :class "bt-qr-box"
              (:div :id "bt-qr-target")
              (:div :id "bt-qr-url" :class "bt-qr-url")
              (:button :type "button" :id "bt-qr-copy-btn" :class "bt-primary-btn" :style "margin-bottom:0" "Copy link")))))

      ;; Theme metadata & Parenscript client code
      (:script
       (str (format nil "window.BT_THEMES=~a;~%(function(){~a})();"
                    (bt-themes-meta-json)
                    *bt-client-js*))))))
