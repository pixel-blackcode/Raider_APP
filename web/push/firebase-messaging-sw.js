// Rider Group — service de notifications de la version web (PWA).
// Reçoit les notifications envoyées par Firebase Cloud Messaging quand
// l'application est fermée ou en arrière-plan, les affiche, et ouvre le bon
// écran quand on les touche (lien fourni par le serveur).
importScripts('firebase-config.js');

const config = self.RIDER_FIREBASE_CONFIG || {};
if (config.appId) {
  importScripts('https://www.gstatic.com/firebasejs/11.10.0/firebase-app-compat.js');
  importScripts('https://www.gstatic.com/firebasejs/11.10.0/firebase-messaging-compat.js');
  firebase.initializeApp(config);
  // L'affichage et le clic sont gérés par le SDK : le serveur envoie
  // « notification » (titre, texte, icône) et « webpush.fcm_options.link ».
  firebase.messaging();
}

self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', (event) => event.waitUntil(self.clients.claim()));
