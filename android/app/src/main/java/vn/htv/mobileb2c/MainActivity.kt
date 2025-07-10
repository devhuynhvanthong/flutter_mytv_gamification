package vn.htv.mobileb2c

import android.app.PictureInPictureParams
import android.content.res.Configuration
import android.os.Build
import android.util.Log
import android.util.Rational
import androidx.annotation.RequiresApi
import androidx.lifecycle.lifecycleScope
import androidx.media3.exoplayer.ExoPlayer
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import vn.htv.mobileb2c.core.player.PlayerControllerImpl
import vn.htv.mobileb2c.core.plugin_connect.PluginConnectFlutter
import vn.htv.mobileb2c.core.plugin_connect.PluginConnectImpl
import vn.htv.mobileb2c.plugin_view.channel_view.ChannelVideoViewPluginFlutter
import vn.htv.mobileb2c.plugin_view.vod_view.VodVideoViewPluginFlutter
import vn.htv.mobileb2c.repository.data.CommendAction
import vn.htv.mobileb2c.repository.data.EventType

class MainActivity : FlutterActivity() {

    private lateinit var exoChannelPlayer: ExoPlayer
    private lateinit var exoVodlPlayer: ExoPlayer

    private lateinit var pluginConnect: PluginConnectFlutter

    private lateinit var methodChannel: MethodChannel
    private lateinit var methodVod: MethodChannel

    override fun onUserLeaveHint() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            try {
                if (exoChannelPlayer.isPlaying || exoVodlPlayer.isPlaying) {
                    enterPictureInPictureMode(updatePictureInPictureParams())
                }
            } catch (e: Throwable) {
                Log.e("AAAAAAAAA", "onUserLeaveHint: $e")
            }
        }
        super.onUserLeaveHint()
    }

    override fun onPictureInPictureModeChanged(
        isInPictureInPictureMode: Boolean,
        newConfig: Configuration?
    ) {
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig)
        Log.d("AAAAAAAAA", "isInPictureInPictureMode: $isInPictureInPictureMode")
        try {
            val agm = mapOf(EventType.PIP.value to isInPictureInPictureMode)
            methodChannel.invokeMethod(EventType.PIP.value, agm)
            methodVod.invokeMethod(EventType.PIP.value, agm)
        } catch (_: Throwable) {
        }
    }

    private fun onInitData() {
        Log.d("AAAAAAAAAAAA", "onInitData")
        exoChannelPlayer = ExoPlayer.Builder(this).build()
        exoVodlPlayer = ExoPlayer.Builder(this).build()

        pluginConnect = PluginConnectImpl(
            channelPlayerController = PlayerControllerImpl(exoChannelPlayer),
            vodPlayerController = PlayerControllerImpl(exoVodlPlayer)
        )
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        onInitData()

        pluginChannelMethod(flutterEngine)
        pluginVodMethod(flutterEngine)

        addPluginView(flutterEngine)
    }

    private fun pluginChannelMethod(engine: FlutterEngine) {
        methodChannel = MethodChannel(
            engine.dartExecutor.binaryMessenger,
            CommendAction.CHANNEL_PLAY.value
        )
        methodChannel.setMethodCallHandler { call, _ ->
            pluginConnect.pushCommand(call.method, CommendAction.CHANNEL_PLAY.value, call)
        }
    }

    private fun pluginVodMethod(engine: FlutterEngine) {
        methodVod = MethodChannel(
            engine.dartExecutor.binaryMessenger,
            CommendAction.VOD_PLAY.value
        )
        methodVod.setMethodCallHandler { call, _ ->
            Log.d("AAAAAAAAAAAA", "call.method: ${engine.plugins.has(VodVideoViewPluginFlutter::class.java)}")
            pluginConnect.pushCommand(call.method, CommendAction.VOD_PLAY.value, call)
        }
    }

    private fun addPluginView(flutterEngine: FlutterEngine) {
        addChannelPluginView(flutterEngine)
        addVodPluginView(flutterEngine)
    }

    private fun addChannelPluginView(flutterEngine: FlutterEngine) {
        if (!flutterEngine.plugins.has(ChannelVideoViewPluginFlutter::class.java)) {
            flutterEngine.plugins.add(
                ChannelVideoViewPluginFlutter(
                    exoChannelPlayer, methodChannel, lifecycleScope
                )
            )
        }
    }

    private fun addVodPluginView(flutterEngine: FlutterEngine) {
        if (!flutterEngine.plugins.has(VodVideoViewPluginFlutter::class.java)) {
            flutterEngine.plugins.add(VodVideoViewPluginFlutter(
                exoVodlPlayer, methodVod, lifecycleScope
            ))
        }
    }

    @RequiresApi(Build.VERSION_CODES.O)
    private fun updatePictureInPictureParams(): PictureInPictureParams {
        val aspectRatio = Rational(16, 9)
        val params = PictureInPictureParams.Builder()
            .setAspectRatio(aspectRatio)
            .build()
        setPictureInPictureParams(params)
        return params
    }
}
