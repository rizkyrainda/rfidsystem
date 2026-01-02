package com.zebra.android.devdemo.zbr;

import androidx.annotation.NonNull;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Looper;
import android.provider.MediaStore;
import android.widget.CheckBox;

import com.zebra.android.devdemo.zbr.imageprint.ImagePrintDemo;
import com.zebra.android.devdemo.zbr.util.SettingsHelper;
import com.zebra.android.devdemo.zbr.util.UIHelper;
import com.zebra.sdk.comm.BluetoothConnection;
import com.zebra.sdk.comm.Connection;
import com.zebra.sdk.comm.ConnectionException;
import com.zebra.sdk.comm.TcpConnection;
import com.zebra.sdk.device.ZebraIllegalArgumentException;
import com.zebra.sdk.graphics.internal.ZebraImageAndroid;
import com.zebra.sdk.printer.ZebraPrinter;
import com.zebra.sdk.printer.ZebraPrinterFactory;
import com.zebra.sdk.printer.ZebraPrinterLanguageUnknownException;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;

/** ZbrPlugin */
public class ZbrPlugin implements FlutterPlugin, MethodCallHandler, ActivityAware {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private MethodChannel channel;
  private UIHelper helper;

  private Context mycontext;
  private Activity myactivity;

  @Override
  public void onDetachedFromActivity() {

  }

  @Override
  public void onDetachedFromActivityForConfigChanges() {

  }

  @Override
  public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding activityPluginBinding) {

  }

  @Override
  public void onAttachedToActivity(@NonNull ActivityPluginBinding activityPluginBinding) {
    myactivity = activityPluginBinding.getActivity();
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "zbr");
    mycontext = flutterPluginBinding.getApplicationContext();
    channel.setMethodCallHandler(this);
  }

  private Connection getZebraPrinterConn(final String MacAddr) {
    return new BluetoothConnection(MacAddr);
  }

  private void getAndSaveSettings(final String MacAddr) {
    SettingsHelper.saveBluetoothAddress(myactivity, MacAddr);
  }

  private void printPhotoFromExternal(final Bitmap bitmap, final String MacAddr) {
    new Thread(new Runnable() {
      public void run() {
        try {
          getAndSaveSettings(MacAddr);

          Looper.prepare();
          helper.showLoadingDialog("Sending image to printer");
          Connection connection = getZebraPrinterConn(MacAddr);
          connection.open();
          ZebraPrinter printer = ZebraPrinterFactory.getInstance(connection);

          printer.printImage(new ZebraImageAndroid(bitmap), 0, 0, 573, 899, false);
          connection.close();


        } catch (ConnectionException e) {
          helper.showErrorDialogOnGuiThread(e.getMessage());
        } catch (ZebraPrinterLanguageUnknownException e) {
          helper.showErrorDialogOnGuiThread(e.getMessage());
        } finally {
          bitmap.recycle();
          helper.dismissLoadingDialog();
          Looper.myLooper().quit();
        }
      }
    }).start();

  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    if (call.method.equals("getPlatformVersion")) {
      result.success("Android " + android.os.Build.VERSION.RELEASE);
    } else if (call.method.equals("getStarted")) {
      result.success("Success");
      helper = new UIHelper(myactivity);
      String MacAddr=call.argument("macAddr");
      String imgPathString=call.argument("imgPath");
      Uri imgPath = Uri.fromFile(new File(imgPathString));
      String a="";
      printPhotoFromExternal(BitmapFactory.decodeFile(imgPathString), MacAddr);
      /*
      Bitmap myBitmap = null;
      try {
        myBitmap = MediaStore.Images.Media.getBitmap(mycontext.getContentResolver(), imgPath);
      } catch (FileNotFoundException e) {
        helper.showErrorDialog(e.getMessage());
      } catch (IOException e) {
        helper.showErrorDialog(e.getMessage());
      }
      printPhotoFromExternal(myBitmap, MacAddr);
       */

      /*
      Intent intent = new Intent(myactivity, ImagePrintDemo.class);
      intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
      mycontext.startActivity(intent);
      */
    } else {
      result.notImplemented();
    }
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    channel.setMethodCallHandler(null);
  }
}
