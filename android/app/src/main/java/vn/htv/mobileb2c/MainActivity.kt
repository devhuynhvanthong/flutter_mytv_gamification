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
        params.put("memberId", "1000023596")
        params.put("profileId", "304136300")
        params.put("manufacturerId", "126f8c2afe762845")
        params.put("env", "staging")
        params.put("serverTime", getCurrentFormattedTime())
        params.put("accessToken", "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0eXBlIjowLCJpcCI6IjE0LjE2MS4yNS43NSIsIm1hbnVmYWN0dXJlcl9pZCI6IjEyNmY4YzJhZmU3NjI4NDUiLCJleHBpcmUiOjE3NTM5MzAwNDksImJvZHkiOiJNVUxUSVNDUkVFTi0tRUNPLS0xMDAwMDIzNTk2LS0xMjZmOGMyYWZlNzYyODQ1IiwiaWF0IjoxNzUzODQwMDQ5fQ.kHyNIG6WE8P_uUIwhN0mk9c0hXHYRldywkaFOX6lrPM")

        methodChannel.invokeMethod(EventType.INIT_DATA.value, params)
    }
}
