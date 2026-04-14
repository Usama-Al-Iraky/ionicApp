import { registerPlugin } from '@capacitor/core';
import type { ProgressNotificationsPlugin } from './definitions';

const ProgressNotification = registerPlugin<ProgressNotificationsPlugin>('ProgressNotification', {
  web: () => import('./web').then(m => new m.ProgressNotificationsWeb()),
});

export * from './definitions';
export { ProgressNotification };