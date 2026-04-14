package io.ionic.starter;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.os.Build;
import android.util.Log;

import androidx.core.app.NotificationCompat;

import com.getcapacitor.Plugin;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;

@CapacitorPlugin(name = "ProgressNotification")
public class ProgressNotificationsPlugin extends Plugin {

    private static final String CHANNEL_ID = "progress_channel";
    private NotificationManager notificationManager;

    @Override
    public void load() {
        notificationManager = getContext().getSystemService(NotificationManager.class);

        Log.d("ProgressPlugin", "Plugin Loaded 🚀");

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel channel = new NotificationChannel(
                    CHANNEL_ID,
                    "Progress Notifications",
                    NotificationManager.IMPORTANCE_LOW
            );
            notificationManager.createNotificationChannel(channel);
        }
    }

    @PluginMethod
    public void show(PluginCall call) {
        int id = call.getInt("id", 1);
        String title = call.getString("title", "Downloading...");
        String body = call.getString("body", "");

        Notification notification = new NotificationCompat.Builder(getContext(), CHANNEL_ID)
                .setContentTitle(title)
                .setContentText(body)
                .setSmallIcon(android.R.drawable.stat_sys_download)
                .setProgress(100, 0, false)
                .build();

        notificationManager.notify(id, notification);
        call.resolve();
    }

    @PluginMethod
    public void update(PluginCall call) {
        int id = call.getInt("id", 1);
        int progress = call.getInt("progress", 0);

        Notification notification = new NotificationCompat.Builder(getContext(), CHANNEL_ID)
                .setContentTitle("Downloading...")
                .setContentText(progress + "%")
                .setSmallIcon(android.R.drawable.stat_sys_download)
                .setProgress(100, progress, false)
                .build();

        notificationManager.notify(id, notification);
        call.resolve();
    }

    @PluginMethod
    public void complete(PluginCall call) {
        int id = call.getInt("id", 1);

        Notification notification = new NotificationCompat.Builder(getContext(), CHANNEL_ID)
                .setContentTitle("Download Complete")
                .setContentText("Done ✅")
                .setSmallIcon(android.R.drawable.stat_sys_download_done)
                .setProgress(0, 0, false)
                .build();

        notificationManager.notify(id, notification);
        call.resolve();
    }
}
