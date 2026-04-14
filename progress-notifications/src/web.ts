import { WebPlugin } from '@capacitor/core';
import type { ProgressNotificationsPlugin } from './definitions';

export class ProgressNotificationsWeb extends WebPlugin implements ProgressNotificationsPlugin {
  async show(options: { id: number; title?: string; body?: string }): Promise<void> {
    console.log('Show notification', options);
  }
  async update(options: { id: number; progress: number }): Promise<void> {
    console.log('Update notification', options);
  }
  async complete(options: { id: number }): Promise<void> {
    console.log('Complete notification', options.id);
  }
}