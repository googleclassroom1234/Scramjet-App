self.addEventListener("install", (event) => {
  console.log("Test SW installed");
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  console.log("Test SW activated");
  event.waitUntil(self.clients.claim());
});

self.addEventListener("fetch", (event) => {
  event.respondWith(fetch(event.request));
});
