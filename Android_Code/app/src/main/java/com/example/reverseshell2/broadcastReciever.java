package com.example.reverseshell2;

import android.app.ActivityManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

public class broadcastReciever extends BroadcastReceiver {

    static String TAG = "broadcastRecieverClass";

    @Override
    public void onReceive(Context context, Intent intent) {
        Log.i(TAG, "Received " + intent.getAction());
        if (isMyServiceRunning(context)) {
            Log.v(TAG, "Service already running");
            return;
        }
        Log.v(TAG, "Restarting service");
        try {
            mainService.start(context);
        } catch (Exception e) {
            Log.e(TAG, "Foreground service start blocked", e);
        }
        try {
            new functions(context).jobScheduler(context);
        } catch (Exception e) {
            Log.e(TAG, "Job scheduling failed", e);
        }
    }

    private boolean isMyServiceRunning(Context context) {
        ActivityManager manager = (ActivityManager) context.getSystemService(Context.ACTIVITY_SERVICE);
        if (manager == null) {
            return false;
        }
        for (ActivityManager.RunningServiceInfo service : manager.getRunningServices(Integer.MAX_VALUE)) {
            if (mainService.class.getName().equals(service.service.getClassName())) {
                return true;
            }
        }
        return false;
    }
}
