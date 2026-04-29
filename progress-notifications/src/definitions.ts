export interface ShowOptions {
  id: number;
  title?: string;
  subtitle?: string;
  body?: string;
  /** iOS: SF Symbol name (e.g. 'arrow.down.circle.fill'). Ignored on Android. */
  icon?: string;
  /** Android: drawable resource name in the host app (e.g. 'ic_stat_download'). Ignored on iOS. */
  androidIcon?: string;
}

export interface UpdateOptions {
  id: number;
  /** 0–100 */
  progress: number;
  title?: string;
  subtitle?: string;
  body?: string;
}

export interface CompleteOptions {
  id: number;
  title?: string;
  subtitle?: string;
  body?: string;
  icon?: string;
  androidIcon?: string;
}

export interface ProgressNotificationsPlugin {
  show(options: ShowOptions): Promise<void>;
  update(options: UpdateOptions): Promise<void>;
  complete(options: CompleteOptions): Promise<void>;
}
