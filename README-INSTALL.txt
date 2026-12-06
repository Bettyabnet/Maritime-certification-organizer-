MARITIME CERTIFICATE MANAGER — ANDROID PWA FILES

Upload these four files to your GitHub repository, preserving paths:
- manifest.json
- sw.js
- icons/icon-192.png
- icons/icon-512.png

In index.html, inside <head>, after the theme-color meta tag, add:
<link rel="manifest" href="./manifest.json">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="default">
<link rel="icon" type="image/png" sizes="192x192" href="./icons/icon-192.png">

Immediately before </body>, add:
<script>
if ("serviceWorker" in navigator) {
  window.addEventListener("load", () => {
    navigator.serviceWorker.register("./sw.js")
      .catch(error => console.error("Service worker registration failed:", error));
  });
}
</script>

Commit the changes and wait for GitHub Pages to publish. Then open the live HTTPS
site in Chrome on your Samsung phone and choose Chrome menu > Install app
(or Add to Home screen).

To generate an APK, visit https://www.pwabuilder.com/ on a computer, enter your live
app URL, validate the PWA, choose Android / Generate Package, and follow the signing
and download instructions.

This ZIP prepares the PWA; it is not itself an APK. The service worker caches only
the app shell/static same-origin files, not Supabase authentication or private files.
