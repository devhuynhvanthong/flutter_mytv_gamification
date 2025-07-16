package vn.htv.mobileb2c

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import vn.htv.mobileb2c.repository.data.CommendAction
import vn.htv.mobileb2c.repository.data.EventType
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class MainActivity : FlutterActivity() {

    private lateinit var methodChannel: MethodChannel

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        pushInitData()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        methodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CommendAction.GAMIFICATION.value
        )
        methodChannel.setMethodCallHandler { call, _ ->
            when(call.method) {
                EventType.CLOSE_GAME.value -> {
                    finish()
                }
            }
        }
    }

    fun getCurrentFormattedTime(): String {
        val sdf = SimpleDateFormat("HH:mm:ss dd/MM/yyyy", Locale.getDefault())
        return sdf.format(Date())
    }

    fun pushInitData() {
        val params = HashMap<String, String>()
        params.put("deviceId", "5887058")
        params.put("memberId", "41372339")
        params.put("profileId", "288630731")
        params.put("manufacturerId", "424343372a17e860")
        params.put("env", "staging")
        params.put("serverTime", getCurrentFormattedTime())
        params.put("accessToken", "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0eXBlIjowLCJpcCI6IjE0LjE2MS4yNS43NSIsIm1hbnVmYWN0dXJlcl9pZCI6IjQyNDM0MzM3MmExN2U4NjAiLCJleHBpcmUiOjE3NTI4MDI4MzAsImJvZHkiOiJNVUxUSVNDUkVFTi0tRUNPLS0zNjU1NTI3OC0tNDI0MzQzMzcyYTE3ZTg2MCIsImlhdCI6MTc1MjcxMjgzMH0.xmJah9GdHYv4pC5nGJQ8N_OaW7cSdE36NAm3lX5fyuE")

        methodChannel.invokeMethod(EventType.INIT_DATA.value, params)
    }
}
