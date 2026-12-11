importScripts(
  'https://www.gstatic.com/firebasejs/10.13.2/firebase-app-compat.js'
);
importScripts(
  'https://www.gstatic.com/firebasejs/10.13.2/firebase-messaging-compat.js'
);

firebase.initializeApp({
  apiKey: 'AIzaSyDsNHyXVgo1SMkrdrottDGiJ7ubDLPBAgc',
  authDomain: 'brainybee-41.firebaseapp.com',
  projectId: 'brainybee-41',
  storageBucket: 'brainybee-41.firebasestorage.app',
  messagingSenderId: '774974757050',
  appId: '1:774974757050:web:8a3663e8785eb282ee0a83',
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  const title = payload.notification?.title || 'BrainyBee';
  const options = {
    body: payload.notification?.body || '',
    icon: '/icons/Icon-192.png',
  };

  self.registration.showNotification(title, options);
});