package io.ionic.starter;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.os.Build;

import androidx.core.app.NotificationCompat;

import com.getcapacitor.Plugin;
import com.getcapacitor.annotation.CapacitorPlugin;
import com.getcapacitor.PluginCall;
import com.getcapacitor.PluginMethod;

import java.util.HashMap;
import java.util.Map;

@CapacitorPlugin(name = "ProgressNotification")
public class ProgressNotificationsPlugin extends Plugin {

    private static final String CHANNEL_ID = "progress_channel";

    private NotificationManager notificationManager;
    private final Map<Integer, NotificationState> states = new HashMap<>();

    @Override
    public void load() {
        notificationManager = getContext().getSystemService(NotificationManager.class);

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

        NotificationState state = new NotificationState();
        state.title = call.getString("title", "Downloading...");
        state.subtitle = call.getString("subtitle", "");
        state.body = call.getString("body", "");
        state.iconRes = resolveIcon(call.getString("androidIcon"), android.R.drawable.stat_sys_download);
        states.put(id, state);

        notificationManager.notify(id, buildNotification(state, 0, false));
        call.resolve();
    }

    @PluginMethod
    public void update(PluginCall call) {
        int id = call.getInt("id", 1);
        int progress = call.getInt("progress", 0);

        NotificationState state = states.get(id);
        if (state == null) {
            call.reject("No active progress notification for id " + id + ". Call show() first.");
            return;
        }

        applyOverrides(state, call, false);
        notificationManager.notify(id, buildNotification(state, progress, false));
        call.resolve();
    }

    @PluginMethod
    public void complete(PluginCall call) {
        int id = call.getInt("id", 1);

        NotificationState state = states.get(id);
        if (state == null) {
            call.reject("No active progress notification for id " + id + ". Call show() first.");
            return;
        }

        applyOverrides(state, call, true);
        notificationManager.notify(id, buildNotification(state, 100, true));
        states.remove(id);
        call.resolve();
    }

    private void applyOverrides(NotificationState state, PluginCall call, boolean allowIconOverride) {
        String title = call.getString("title");
        String subtitle = call.getString("subtitle");
        String body = call.getString("body");
        if (title != null) state.title = title;
        if (subtitle != null) state.subtitle = subtitle;
        if (body != null) state.body = body;
        if (allowIconOverride) {
            String iconName = call.getString("androidIcon");
            if (iconName != null) {
                state.iconRes = resolveIcon(iconName, android.R.drawable.stat_sys_download_done);
            }
        }
    }

    private android.app.Notification buildNotification(NotificationState state, int progress, boolean complete) {
        NotificationCompat.Builder builder = new NotificationCompat.Builder(getContext(), CHANNEL_ID)
                .setContentTitle(state.title)
                .setContentText(state.body)
                .setSmallIcon(state.iconRes)
                .setOnlyAlertOnce(true);
        if (!state.subtitle.isEmpty()) {
            builder.setSubText(state.subtitle);
        }
        if (complete) {
            builder.setProgress(0, 0, false);
        } else {
            builder.setProgress(100, progress, false);
        }
        return builder.build();
    }

    private int resolveIcon(String name, int fallback) {
        if (name == null || name.isEmpty()) return fallback;
        int resId = getContext().getResources().getIdentifier(name, "drawable", getContext().getPackageName());
        return resId != 0 ? resId : fallback;
    }

    private static class NotificationState {
        String title;
        String subtitle;
        String body;
        int iconRes;
    }
}
