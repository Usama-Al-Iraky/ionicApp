export interface ProgressNotificationsPlugin {
  show(options: { id: number; title?: string; body?: string }): Promise<void>;
  update(options: { id: number; progress: number }): Promise<void>;
  complete(options: { id: number }): Promise<void>;
}
