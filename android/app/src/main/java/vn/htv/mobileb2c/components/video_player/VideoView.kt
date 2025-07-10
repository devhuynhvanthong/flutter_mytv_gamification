package vn.htv.mobileb2c.components.video_player

import android.content.Context
import android.util.Log
import android.view.LayoutInflater
import android.view.View
import androidx.annotation.OptIn
import androidx.lifecycle.LifecycleCoroutineScope
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.common.Player.Listener
import androidx.media3.common.util.UnstableApi
import androidx.media3.exoplayer.ExoPlayer
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.platform.PlatformView
import kotlinx.coroutines.cancelChildren
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import vn.htv.mobileb2c.databinding.PlayerViewBinding
import vn.htv.mobileb2c.repository.data.EventType


@OptIn(UnstableApi::class)
internal class VideoView(
    context: Context,
    private val exoPlayer: ExoPlayer,
    private val methodChannel: MethodChannel,
    private val lifecycleScope: LifecycleCoroutineScope? = null
) : PlatformView {

    private val rootViewBinding = PlayerViewBinding.inflate(LayoutInflater.from(context))
    private var isPushDuration = false

    init {
        rootViewBinding.apply {

            exoPlayer.apply {
                playWhenReady = true
                repeatMode = ExoPlayer.REPEAT_MODE_ALL
                addListener(object : Listener {
                    override fun onPlayerError(error: PlaybackException) {
                        Log.e("AAAAAAAAA", "Player error: ${error.message}")
                    }

                    override fun onIsPlayingChanged(isPlaying: Boolean) {
                        super.onIsPlayingChanged(isPlaying)

                        if (isPlaying) {
                            lifecycleScope?.launch {
                                do {
                                    methodChannel.invokeMethod(
                                        EventType.GET_CURRENT_POSITION.value,
                                        exoPlayer.currentPosition
                                    )
                                    delay(1000)
                                } while (isPlaying)
                            }
                        } else {
                            lifecycleScope?.coroutineContext?.cancelChildren()
                        }

                        if (exoPlayer.playbackState == ExoPlayer.STATE_READY) {
                            methodChannel.invokeMethod(EventType.PLAYING_STATUS.value, isPlaying)
                        }
                    }

                    override fun onPlaybackStateChanged(state: Int) {
                        Log.d("AAAAAAAAA", "Playback state: $state")

                        when (state) {
                            ExoPlayer.STATE_READY -> {
                                loadingView.visibility = View.GONE

                                if(exoPlayer.duration > 0 && !isPushDuration) {
                                    isPushDuration = true
                                    methodChannel.invokeMethod(
                                        EventType.GET_DURATION.value,
                                        exoPlayer.duration
                                    )
                                }
                            }

                            ExoPlayer.STATE_BUFFERING, ExoPlayer.STATE_IDLE -> {
                                loadingView.visibility = View.VISIBLE
                                methodChannel.invokeMethod(
                                    EventType.PLAYING_STATUS.value,
                                    isPlaying
                                )
                            }

                            Player.STATE_ENDED -> {
                                loadingView.visibility = View.GONE
                            }
                        }
                    }

                    override fun onMediaItemTransition(mediaItem: MediaItem?, reason: Int) {
                        super.onMediaItemTransition(mediaItem, reason)
                        val urlPlay = mediaItem?.localConfiguration?.uri
                        Log.d("AAAAAAAAAAAAA", "urlPlay: $urlPlay")
                        if (urlPlay != null) {
                            isPushDuration = false
                        }
                    }
                })
            }

            playerView.apply {
                player = exoPlayer
                useController = false
                keepScreenOn = true
            }
        }
        Log.d("AAAAAAAAAA", "Init player View")
    }

    override fun getView(): View = rootViewBinding.root
    override fun dispose() {
        Log.d("AAAAAAAAAA", "Disposing ExoPlayer")
//        exoPlayer.pause()
    }
}