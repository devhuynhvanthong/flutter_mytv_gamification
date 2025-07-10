package vn.htv.mobileb2c.components.video_player

import android.content.Context
import android.util.Log
import androidx.lifecycle.LifecycleCoroutineScope
import androidx.media3.exoplayer.ExoPlayer
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMessageCodec
import io.flutter.plugin.platform.PlatformView
import io.flutter.plugin.platform.PlatformViewFactory

class ChannelVideoPlayerViewFactory(
    private val exoPlayer: ExoPlayer,
    private val methodChannel: MethodChannel,
    private val lifecycleScope: LifecycleCoroutineScope
) :
    PlatformViewFactory(StandardMessageCodec.INSTANCE) {

    override fun create(context: Context, viewId: Int, args: Any?): PlatformView {
        Log.d("AAAAAAAAAAAA", "create VideoPlayerViewFactory")

        return VideoView(
            context = context,
            exoPlayer = exoPlayer,
            methodChannel = methodChannel,
            lifecycleScope = lifecycleScope
        )
    }
}