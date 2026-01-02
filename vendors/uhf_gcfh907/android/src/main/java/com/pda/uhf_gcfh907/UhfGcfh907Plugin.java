package com.pda.uhf_gcfh907;

import static android.content.Context.MODE_PRIVATE;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.widget.Toast;

import androidx.annotation.NonNull;

import cn.pda.serialport.Tools;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;

import com.handheld.uhfr.UHFRManager;
import com.pda.uhf_gcfh907.entity.TagInfo;
import com.pda.uhf_gcfh907.ui.fragment.InventoryFragment;
import com.pda.uhf_gcfh907.util.LogUtil;
import com.pda.uhf_gcfh907.util.SharedUtil;
import com.uhf.api.cls.Reader;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** UhfGcfh907Plugin */
public class UhfGcfh907Plugin implements FlutterPlugin, MethodCallHandler, ActivityAware {
  /// The MethodChannel that will the communication between Flutter and native Android
  ///
  /// This local reference serves to register the plugin with the Flutter Engine and unregister it
  /// when the Flutter Engine is detached from the Activity
  private MethodChannel channel;
  private Context context;
  private Activity activity;

  public UHFRManager mUhfrManager;
  SharedUtil sharedUtil ;
  public boolean isConnectUHF  = false;
  public static int type=-1;
  private SharedPreferences mSharedPreferences;
  private Long index = 1l;
  private Map<String, TagInfo> tagInfoMap = new LinkedHashMap<String, TagInfo>();

  private void setParam() {
    //session
    mUhfrManager.setGen2session(sharedUtil.getSession());
    //taget
    mUhfrManager.setTarget(sharedUtil.getTarget());
    //q value
    mUhfrManager.setQvaule(sharedUtil.getQvalue());
  }

  private void initModule() {
    mUhfrManager = UHFRManager.getInstance();// Init Uhf module
    if(mUhfrManager!=null){
      //5106和6106 /6107和6108 支持33db
      sharedUtil = new SharedUtil(context);
      Reader.READER_ERR err = mUhfrManager.setPower(sharedUtil.getPower(), sharedUtil.getPower());//set uhf module power

      if(err== Reader.READER_ERR.MT_OK_ERR){
        isConnectUHF = true ;
        Reader.READER_ERR err1 = mUhfrManager.setRegion(Reader.Region_Conf.valueOf(sharedUtil.getWorkFreq()));

        Toast.makeText(context,"FreRegion:"+Reader.Region_Conf.valueOf(sharedUtil.getWorkFreq())+
                "\n"+"Read Power:"+sharedUtil.getPower()+
                "\n"+"Write Power:"+sharedUtil.getPower(),Toast.LENGTH_LONG).show();

        setParam() ;
        if(mUhfrManager.getHardware().equals("1.1.01")){
          type=0;
        }

      }else {
        //5101 30db
        Reader.READER_ERR err1 = mUhfrManager.setPower(30, 30);//set uhf module power
        if(err1== Reader.READER_ERR.MT_OK_ERR) {
          isConnectUHF = true ;
          mUhfrManager.setRegion(Reader.Region_Conf.valueOf(mSharedPreferences.getInt("freRegion", 1)));
          Toast.makeText(context, "FreRegion:" + Reader.Region_Conf.valueOf(mSharedPreferences.getInt("freRegion", 1)) +
                  "\n" + "Read Power:" + 30 +
                  "\n" + "Write Power:" + 30, Toast.LENGTH_LONG).show();
          setParam() ;
        }else {
          AlertDialog alertDialog = new AlertDialog.Builder(activity).create();
          alertDialog.setTitle("INFO");
          alertDialog.setMessage("MODULE INIT FAILED");
          alertDialog.setButton(AlertDialog.BUTTON_NEUTRAL, "OK",
          new DialogInterface.OnClickListener() {
            public void onClick(DialogInterface dialog, int which) {
              dialog.dismiss();
            }
          });
          alertDialog.show();
        }
      }

    }else {
      AlertDialog alertDialog = new AlertDialog.Builder(activity).create();
      alertDialog.setTitle("INFO");
      alertDialog.setMessage("MODULE INIT FAILED");
      alertDialog.setButton(AlertDialog.BUTTON_NEUTRAL, "OK",
      new DialogInterface.OnClickListener() {
        public void onClick(DialogInterface dialog, int which) {
          dialog.dismiss();
        }
      });
      alertDialog.show();
    }


  }

  public Map<String, TagInfo> pooled6cData(Reader.TAGINFO info) {

    String epcAndTid = Tools.Bytes2HexString(info.EpcId, info.EpcId.length)
            ;
    if (tagInfoMap.containsKey(epcAndTid)) {
      TagInfo tagInfo = tagInfoMap.get(epcAndTid);
      Long count = tagInfo.getCount();
      count++;
      tagInfo.setRssi(info.RSSI + "");
      tagInfo.setCount(count);
      tagInfo.setIsShowTid(true);
      if (info.EmbededData != null && info.EmbededDatalen > 0) {
        tagInfo.setTid(Tools.Bytes2HexString(info.EmbededData, info.EmbededDatalen));
      }
      tagInfoMap.put(epcAndTid, tagInfo);
    } else {
      TagInfo tag = new TagInfo();
      tag.setIndex(index);
      tag.setType("6C");
      tag.setEpc(Tools.Bytes2HexString(info.EpcId, info.EpcId.length));
      tag.setCount(1l);
      tag.setIsShowTid(true);
      if (info.EmbededData != null && info.EmbededDatalen > 0) {
        tag.setTid(Tools.Bytes2HexString(info.EmbededData, info.EmbededDatalen));
      }
      tag.setRssi(info.RSSI + "");
      tagInfoMap.put(epcAndTid, tag);
      index++;
    }
    return tagInfoMap;
  }

  @Override
  public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
    channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), "uhf_gcfh907");
    channel.setMethodCallHandler(this);
    context = flutterPluginBinding.getApplicationContext();
  }

  public String hexToString(String inputString){
    //1.HEX DECODE
    String HexString = inputString;
    String OutputString = new String();
    char[] Temp_Char = HexString.toCharArray();
    for(int x = 0; x < Temp_Char.length; x=x+2) {
      String Temp_String = ""+Temp_Char[x]+""+Temp_Char[x+1];
      char character = (char)Integer.parseInt(Temp_String, 16);
      OutputString = OutputString + character;
    }
    return OutputString;
  }

  @Override
  public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
    if (call.method.equals("getPlatformVersion")) {
      result.success("Android " + android.os.Build.VERSION.RELEASE);
    } else if(call.method.equals("writeRfidPage")){
      result.success("writeRfidPage Executed");
      Intent intent = new Intent(context,MainActivity.class);
      activity.startActivity(intent);
    }else if(call.method.equals("getRFIDList")){
      mSharedPreferences = activity.getSharedPreferences("UHF", MODE_PRIVATE);
      initModule();
      List<Reader.TAGINFO> listTag = null;
      List<String> tags = new ArrayList<String>();
      //tags.add("Test 1");
      //tags.add("Test 2");
      try {
        listTag = this.mUhfrManager.tagEpcTidInventoryByTimer((short) 50) ;
        if (listTag == null) {
          LogUtil.e("listTag = null");
          this.mUhfrManager.asyncStopReading();
          this.mUhfrManager.asyncStartReading();
        }

        if (listTag != null && !listTag.isEmpty()) {
          for (Reader.TAGINFO taginfo : listTag) {
            Map<String, TagInfo> infoMap = pooled6cData(taginfo);
            for (Map.Entry<String, TagInfo> pair : infoMap.entrySet()) {
              tags.add(hexToString(pair.getKey()));
            }
          }

        }
      }
      catch(Exception e) {
        //tags.add("21ALLX-TST-001 ");
        //tags.add("21ALLX-TST-002 ");
        Toast.makeText(context, "RFID Failed", Toast.LENGTH_LONG).show();
      }



      result.success(tags);
    }
    else {
      result.notImplemented();
    }
  }

  @Override
  public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
    channel.setMethodCallHandler(null);
  }

  @Override
  public void onAttachedToActivity(@NonNull ActivityPluginBinding activityPluginBinding) {
    activity = activityPluginBinding.getActivity();
  }

  @Override
  public void onDetachedFromActivityForConfigChanges() {

  }

  @Override
  public void onReattachedToActivityForConfigChanges(@NonNull ActivityPluginBinding activityPluginBinding) {

  }

  @Override
  public void onDetachedFromActivity() {

  }
}
