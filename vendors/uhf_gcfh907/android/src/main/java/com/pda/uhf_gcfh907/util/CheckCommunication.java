package com.pda.uhf_gcfh907.util;

import com.gg.reader.api.protocol.gx.MsgBaseStop;

public class CheckCommunication {

    public static boolean check() {
        MsgBaseStop msg = new MsgBaseStop();
        GlobalClient.getClient().sendSynMsg(msg);
        if (msg.getRtCode() == 0) {
            return true;
        } else {
            //ToastUtils.showText(ToastUtils.mContext.getString(R.string.communication_timeout));
            return false;
        }
    }
}
