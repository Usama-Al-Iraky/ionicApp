import { WebPlugin } from '@capacitor/core';
import type {
  CompleteOptions,
  ProgressNotificationsPlugin,
  ShowOptions,
  UpdateOptions,
} from './definitions';

export class ProgressNotificationsWeb extends WebPlugin implements ProgressNotificationsPlugin {
  async show(options: ShowOptions): Promise<void> {
    console.log('[ProgressNotification] show', options);
  }
  async update(options: UpdateOptions): Promise<void> {
    console.log('[ProgressNotification] update', options);
  }
  async complete(options: CompleteOptions): Promise<void> {
    console.log('[ProgressNotification] complete', options);
  }
}
