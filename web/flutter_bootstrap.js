{{flutter_js}}
{{flutter_build_config}}

// Rider Group : pas de service de cache Flutter (il gardait d'anciennes
// versions de l'application sur ordinateur). On retire celui installé par
// les versions précédentes ; le service des notifications (dossier push/)
// n'est pas touché.
if ('serviceWorker' in navigator) {
  navigator.serviceWorker.getRegistrations().then(function (regs) {
    regs.forEach(function (r) {
      var sw = r.active || r.waiting || r.installing;
      if (sw && /flutter_service_worker\.js/.test(sw.scriptURL)) r.unregister();
    });
  }).catch(function () {});
  if (window.caches) {
    caches.keys().then(function (keys) {
      keys.filter(function (k) { return /^flutter-/.test(k); })
        .forEach(function (k) { caches.delete(k); });
    }).catch(function () {});
  }
}

_flutter.loader.load();
