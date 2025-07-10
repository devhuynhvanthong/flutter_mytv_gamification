package vn.htv.mobileb2c.utils

import android.content.Context
import org.chromium.net.CronetEngine

class NetworkPlayer {

    companion object {
        fun createDefaultCronetEngine(context: Context, agent: String): CronetEngine? {
            return CronetEngine.Builder(context).setUserAgent(agent).build()
        }
    }
}