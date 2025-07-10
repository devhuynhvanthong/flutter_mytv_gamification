package vn.htv.mobileb2c.plugin_view.channel_view

import android.util.Log
import androidx.lifecycle.LifecycleCoroutineScope
import androidx.media3.exoplayer.ExoPlayer
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformViewRegistry
import vn.htv.mobileb2c.components.video_player.ChannelVideoPlayerViewFactory
import vn.htv.mobileb2c.repository.data.KeyNativeView

class ChannelVideoViewPluginFlutter(
    private val exoPlayer: ExoPlayer,
    private val methodChannel: MethodChannel,
    private val lifecycleScope: LifecycleCoroutineScope
) : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val registry: PlatformViewRegistry = binding.platformViewRegistry

        Log.d("AAAAAAAAAAAA", "add flugin ${KeyNativeView.CHANNEL_VIDEO_VIEW.value}")
        registry.registerViewFactory(
            KeyNativeView.CHANNEL_VIDEO_VIEW.value,
            ChannelVideoPlayerViewFactory(
                exoPlayer = exoPlayer,
                methodChannel = methodChannel,
                lifecycleScope = lifecycleScope
            )
        )
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {

    }
}