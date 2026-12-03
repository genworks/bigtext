;;;; Copyright (C) 2026 Genworks International
;;;;
;;;; This program is free software: you can redistribute it and/or modify
;;;; it under the terms of the GNU Affero General Public License as
;;;; published by the Free Software Foundation, either version 3 of the
;;;; License, or (at your option) any later version.  Distributed WITHOUT
;;;; ANY WARRANTY; see <https://www.gnu.org/licenses/agpl-3.0.html>.

;;; source/app.lisp -- Prompt Lab web-app object and standalone PWA assets.
;;; BigText in Gendl.  The deployable single file is built from source/ in
;;; file-ordering.sexp order by build/handover.lisp.

(in-package :bigtext)

(defparameter *bt-manifest-json*
  "{\"name\":\"BigText\",\"short_name\":\"BigText\",\"description\":\"Ad-free, offline-capable giant text display.\",\"display\":\"standalone\",\"orientation\":\"any\",\"background_color\":\"#ffffff\",\"theme_color\":\"#ffffff\",\"icons\":[{\"src\":\"data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='14' fill='%2319539e'/%3E%3Ctext x='32' y='46' text-anchor='middle' font-family='system-ui,Arial,sans-serif' font-size='38' font-weight='800' fill='%23ffffff'%3EBT%3C/text%3E%3C/svg%3E\",\"sizes\":\"any\",\"type\":\"image/svg+xml\",\"purpose\":\"any\"}]}")

(defparameter *bt-manifest-data-uri*
  "data:application/manifest+json;charset=utf-8,%7B%22name%22%3A%22BigText%22%2C%22short_name%22%3A%22BigText%22%2C%22display%22%3A%22standalone%22%2C%22background_color%22%3A%22%23ffffff%22%2C%22theme_color%22%3A%22%23ffffff%22%7D")

(defparameter *bt-sw-js*
  "const CACHE='bigtext-v1';
const URLS=['/bigtext','/bigtext/manifest.json'];
self.addEventListener('install',e=>{e.waitUntil(caches.open(CACHE).then(c=>c.addAll(URLS)).then(()=>self.skipWaiting()));});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(ks=>Promise.all(ks.filter(k=>k!==CACHE).map(k=>caches.delete(k)))).then(()=>self.clients.claim()));});
self.addEventListener('fetch',e=>{
  if(e.request.method!=='GET')return;
  e.respondWith(
    caches.match(e.request).then(hit=>{
      const net=fetch(e.request).then(res=>{
        if(res&&res.ok){const cp=res.clone();caches.open(CACHE).then(c=>c.put(e.request,cp));}
        return res;
      }).catch(()=>hit);
      return hit||net;
    })
  );
});
")

(defun bt-head-content ()
  "Self-contained PWA head metadata with inline SVG icon and data-URI manifest (zero external fetches)."
  (format nil
          "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1, maximum-scale=1, viewport-fit=cover, interactive-widget=resizes-content\" />~
<meta name=\"apple-mobile-web-app-capable\" content=\"yes\" />~
<meta name=\"mobile-web-app-capable\" content=\"yes\" />~
<meta name=\"apple-mobile-web-app-status-bar-style\" content=\"black-translucent\" />~
<meta name=\"apple-mobile-web-app-title\" content=\"BigText\" />~
<meta name=\"theme-color\" content=\"#ffffff\" id=\"bt-theme-color\" />~
<link rel=\"icon\" type=\"image/svg+xml\" href=\"~a\" />~
<link rel=\"apple-touch-icon\" href=\"~a\" />~
<link rel=\"manifest\" href=\"~a\" />~
<style>#demo-busy-overlay{display:none !important}</style>"
          *bt-svg-favicon-data-uri*
          *bt-svg-favicon-data-uri*
          *bt-manifest-data-uri*))

(define-object app (prompt-lab:web-app)
  :input-slots
  ((title "BigText")
   (objects nil))
  :computed-slots
  ((use-tailwind? nil)
   (use-x-ite? nil)
   (use-x3dom? nil)
   (use-svgpanzoom? nil)
   (use-fontawesome? nil)
   (use-jquery? nil)
   (use-anyresize? nil)
   (use-ajax? nil)
   (include-default-favicon? nil)
   (additional-header-content (bt-head-content))
   (body (bt-render-body-html))))
