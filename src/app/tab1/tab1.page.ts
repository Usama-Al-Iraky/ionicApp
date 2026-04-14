import { Component, signal } from '@angular/core';
import {
  IonHeader,
  IonToolbar,
  IonTitle,
  IonContent,
} from '@ionic/angular/standalone';

import {
  ForegroundService,
  Importance,
} from '@capawesome-team/capacitor-android-foreground-service';
import { LocalNotifications } from '@capacitor/local-notifications';
import { ProgressNotification } from 'progress-notifications';
import { interval, of, switchMap, takeUntil, takeWhile, tap } from 'rxjs';

@Component({
  selector: 'app-tab1',
  templateUrl: 'tab1.page.html',
  styleUrls: ['tab1.page.scss'],
  imports: [IonHeader, IonToolbar, IonTitle, IonContent],
})
export class Tab1Page {
  constructor() {}

  progress = signal<number>(90);

  async startForegroundService() {
    await ProgressNotification.show({
      id: 10,
      title: 'بيتم التحميل...',
      body: 'برجاء الانتظار',
    });
     interval(1000)
    .pipe(
      takeWhile((val) => val <= 100),
      tap((val) => {
        this.progress.set(val);

        ProgressNotification.update({
          id: 10,
          progress: val,
        });
      })
    )
    .subscribe({
      complete: () => {
        ProgressNotification.complete({ id: 10 });
      },
    });
  }

  async updateForegroundService() {
    await ForegroundService.updateForegroundService({
      id: 1,
      title: 'Title',
      body: 'Body',
      smallIcon: 'ic_stat_icon_config_sample',
    });
  }

  async stopForegroundService() {
    await ForegroundService.stopForegroundService();
  }

  deleteNotificationChannel = async () => {
    await ForegroundService.deleteNotificationChannel({
      id: 'default',
    });
  };
}
