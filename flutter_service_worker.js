'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter_bootstrap.js": "7601165fe70ba1ef31b66ad57a758a7d",
"version.json": "1a1a7c816a1a60435eb522c7f6d14d08",
"index.html": "e44bc9a28e88779989b2703bb23491cd",
"/": "e44bc9a28e88779989b2703bb23491cd",
"main.dart.js": "26e3c584217c00bf68e7681f4d0f8190",
"flutter.js": "76f08d47ff9f5715220992f993002504",
"favicon.png": "c1b538e0dd23259f334f0903c84b44d9",
"icons/Icon-192.png": "869bdd91a62bbd9697e3c6713ef9edaf",
"icons/Icon-maskable-192.png": "869bdd91a62bbd9697e3c6713ef9edaf",
"icons/Icon-maskable-512.png": "268b0a7014e3eaea0cdda83f4cf8d775",
"icons/Icon-512.png": "268b0a7014e3eaea0cdda83f4cf8d775",
"manifest.json": "87a680821643453b266287573a8cba8e",
"assets/AssetManifest.json": "a2b9121d63c346be40c9922c73997541",
"assets/NOTICES": "26185ed13775cd0c81d6d1a1e21e9bdb",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/AssetManifest.bin.json": "4bf7f0a15c58c2a79026e2def4bd1c2b",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/AssetManifest.bin": "41a47f2970ff417e4f3f85922d42145a",
"assets/fonts/MaterialIcons-Regular.otf": "9b2f4384333612f08b66e45871324275",
"assets/assets/images/mayank_sharma.jpg": "c3c1826086817a76ebea8510e8b62836",
"assets/assets/logos/ashoka_emblem_sticky.png": "c50eb9ee29317beaf3d1f740fddf3e6f",
"assets/assets/logos/app_icon_1024.png": "fb80056553327aabeed4dfaa616569c5",
"assets/assets/logos/aadhaar_goi_tricolor.png": "190888ba2564fe5686dfee0ebf8cd605",
"assets/assets/logos/digilocker_logo_white.png": "817b11b802dd29f2738205992bd4ff29",
"assets/assets/logos/ashoka_emblem_dark.png": "1e00d3a39ffa01f530af37496d91c30b",
"assets/assets/logos/pan_logo.png": "acbab3107fa2ea3941863b60288725ec",
"assets/assets/logos/digilocker_icon_purple.png": "7dea83a5a4438b5e234c8f49d71416b2",
"assets/assets/logos/ashoka_emblem_white.png": "06b13ae4468e55ffc459ac4e9b224c52",
"assets/assets/logos/powered_by_digilocker.png": "8017bac658e02533cea3fe6f32a5ac3c",
"assets/assets/logos/aadhaar_mera_pehchan.png": "1d5043faa79609e427e018a8883b5686",
"assets/assets/logos/digilocker_icon_white.png": "f969071082ef8bca8a9d9acd7f77d775",
"assets/assets/logos/aadhaar_logo.png": "e3aebc5e2b649c9ca2e7ec8148648bd2",
"assets/assets/banners/credentials_wallet_card.png": "89f7ff1e6a11c2ce81a8fe5d99c28765",
"assets/assets/banners/new_npsc.png": "fc58e2997d2f3c9f949833350cd67f24",
"assets/assets/banners/new_cbse.png": "70a24575bdf86a021a501bf35789f4d0",
"assets/assets/banners/new_sje_gujarat.png": "f84e443e7a7fe835d8d1601fa2bf69c4",
"assets/assets/banners/vc_card_stack.png": "c017bcc804bd11be21eda3a033210f18",
"assets/assets/banners/umang_banner_art.png": "fdb4c177e75db22a473331eb7a552f6e",
"assets/assets/search/cat_identity.png": "93e98f6a047058eaae09c9da5654f6e7",
"assets/assets/search/cat_electricity.png": "c910639bdf87a4a33d0aacce06345ad2",
"assets/assets/search/cat_govt_psu.png": "52e828dee565012768bc0b7f37bf1de1",
"assets/assets/search/state_assam.png": "f633455f8158b248838e973d099d3648",
"assets/assets/search/cat_utilities.png": "c1e58ba417bce0441774888c43833232",
"assets/assets/search/cat_defence.png": "16140c0d19eed30745d5274efa1ed896",
"assets/assets/search/cat_social.png": "9f49ba359002fe4d47c7ecb6b61d1cf5",
"assets/assets/search/cat_business.png": "304d74a3d419deb3f75cc9a69d82c354",
"assets/assets/search/cat_transport.png": "2efb9a988b5d8dc6b29596501f9453b2",
"assets/assets/search/state_andhra.png": "aa50fb018258b3ed075e10f171d4b2ed",
"assets/assets/search/cat_central_govt.png": "3ab90ad720cc26f0fd80073a206bb7b6",
"assets/assets/search/state_arunachal.png": "6574f7abe586c8b9fa5b8fa08d25fe0b",
"assets/assets/search/state_andaman.png": "9aa7d3348625a531352671dcda0e3f69",
"assets/assets/search/cat_education.png": "44d09fe959c3dd4952afff1be55cc5d4",
"assets/assets/search/cat_skill.png": "832e3e1e4ad1963b7b1f74e1706215ee",
"assets/assets/search/cat_nss.png": "127185b5614e9d8d04c1aaa3d6d8de93",
"assets/assets/search/popular_uan.png": "f7d7601f2588407c4e09811c8226eda6",
"assets/assets/search/cat_sports.png": "9a366d9b2ce77a37668480a66c9af90a",
"assets/assets/search/state_bihar.png": "3ebb09231043d927f85ed41abc626289",
"assets/assets/search/state_chandigarh.png": "a2a9445b165344ac9f29be82052a42c0",
"assets/assets/search/cat_banking.png": "5c1fc081fa65072da217632d6b39a197",
"assets/assets/search/cat_health.png": "0f23c0c1e2ce4ecf0b43edca9c7fda91",
"assets/assets/search/new_degree.png": "de91007351239b5225282604dc7c8fe4",
"assets/assets/search/state_dadra.png": "02b23a3f69c9e47a171face7c39b5bdc",
"assets/assets/search/state_chhattisgarh.png": "d7f1ab51d47af3a6426d605f7d2bcd6d",
"assets/assets/search/popular_pan.png": "ac88962f4e580b8a93ec22ba852283cb",
"assets/assets/utilities/util_abha.png": "2cc382be900b3d08b75694216bc1c9de",
"assets/assets/utilities/util_govt_employee.png": "41770c21eab8dcf43ce8f3fd98e72e36",
"assets/assets/utilities/util_my_consent.png": "a2eac793bfc958ae40d738088989d6d3",
"assets/assets/utilities/util_scan_qr.png": "a37ad42c07c9f7ebdbae84a8db1f3378",
"assets/assets/utilities/util_nominee.png": "6b1dd39c9c65ad3aed305be3d72b4f43",
"assets/assets/utilities/util_drive.png": "613f765551ed5cef832e4a41638ddc67",
"assets/assets/utilities/util_umang.png": "2198aecb0a5cee33e7e8f6cd804e7577",
"assets/assets/utilities/util_authenticator.png": "7b3364826686f0765902f14c4a0ccd7a",
"assets/assets/utilities/util_verifiable_credential.png": "afa8c609710ee0cf1c80b95cef8ea871",
"assets/assets/utilities/util_my_activity.png": "0174086eae618c494e8271815b32224b",
"assets/assets/needed_docs/epfo.png": "017dc1b9bcd230d8da3e2065c948887e",
"assets/assets/needed_docs/morth.png": "17e380d27496e8d12fe60e81af52e701",
"assets/assets/needed_docs/abc.png": "f30adac47713a68c7a959f58b323a07a",
"assets/assets/needed_docs/cbse.png": "9227086c4bd749fb03b5ce01a74b634d",
"assets/assets/menu/menu_my_account.png": "01a0e5b9eb162fda9f9492676369b6e4",
"assets/assets/menu/menu_need_help.png": "76cc15a832f4b315856bf2fb2a01f1e9",
"assets/assets/menu/menu_switch_account.png": "18130a1d768eb45df9903ff7bee861a5",
"assets/assets/menu/menu_nominee.png": "88ad5897f56a8cdf188634a8e82b3109",
"assets/assets/menu/menu_logout.png": "8cb13535f7ff6135c73ecbfd31feea9c",
"assets/assets/menu/menu_drive.png": "f1a358958022f3f36e94e6a058489429",
"assets/assets/menu/menu_settings.png": "7ec29472bca9b119e4289a433f500c12",
"assets/assets/menu/menu_about.png": "cf67c5265eeb336d31ff2985ec9dd69b",
"assets/assets/menu/menu_scan_qr.png": "074d1c0ec9dc5afd6e5d9035ead08901",
"assets/assets/menu/menu_my_activity.png": "6a4efd1ee3e0ba87c194d087b8a044b9",
"canvaskit/skwasm_st.js": "d1326ceef381ad382ab492ba5d96f04d",
"canvaskit/skwasm.js": "f2ad9363618c5f62e813740099a80e63",
"canvaskit/skwasm.js.symbols": "80806576fa1056b43dd6d0b445b4b6f7",
"canvaskit/canvaskit.js.symbols": "68eb703b9a609baef8ee0e413b442f33",
"canvaskit/skwasm.wasm": "f0dfd99007f989368db17c9abeed5a49",
"canvaskit/chromium/canvaskit.js.symbols": "5a23598a2a8efd18ec3b60de5d28af8f",
"canvaskit/chromium/canvaskit.js": "ba4a8ae1a65ff3ad81c6818fd47e348b",
"canvaskit/chromium/canvaskit.wasm": "64a386c87532ae52ae041d18a32a3635",
"canvaskit/skwasm_st.js.symbols": "c7e7aac7cd8b612defd62b43e3050bdd",
"canvaskit/canvaskit.js": "6cfe36b4647fbfa15683e09e7dd366bc",
"canvaskit/canvaskit.wasm": "efeeba7dcc952dae57870d4df3111fad",
"canvaskit/skwasm_st.wasm": "56c3973560dfcbf28ce47cebe40f3206"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
