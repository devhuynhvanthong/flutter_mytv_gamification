package vn.htv.mobileb2c.core.player

import android.R
import android.util.Log
import androidx.core.net.toUri
import androidx.media3.common.MediaItem
import androidx.media3.exoplayer.ExoPlayer
import io.flutter.plugin.common.MethodCall
import vn.htv.mobileb2c.repository.data.EventType

class PlayerControllerImpl(private val exoPlayer: ExoPlayer) : PlayerController {

    override fun pushCommand(command: String, args: MethodCall) {
        when (command) {
            EventType.INIT_PLAYER.value -> {
                val videoUrl = args.argument<String>(EventType.VIDEO_URL.value)
                Log.d("AAAAAAAA", "videoUrl: $videoUrl")
                if (videoUrl != null) {
                    initMedia(videoUrl)
                }
            }
            EventType.INIT_PLAYERS.value -> {
                val videoUrls = args.argument<List<String>>(EventType.VIDEO_URLS.value)
                val isClearMediaList = args.argument<Boolean>(EventType.CLEAR_MEDIA_LIST.value) == true
                Log.d("AAAAAAAA", "videoUrls: $videoUrls")
                if (videoUrls != null) {
                    initMedias(videoUrls, isClearMediaList)
                }
            }
            EventType.PLAY.value -> {
                exoPlayer.play()
                val isSeekToDefaultPosition = args.arguments as? Boolean
                if (isSeekToDefaultPosition == true) {
                    exoPlayer.seekToDefaultPosition()
                }
            }

            EventType.PAUSE.value -> {
                exoPlayer.pause()
            }

            EventType.STOP.value -> {
                exoPlayer.stop()
            }

            EventType.DESTROY.value -> {
                exoPlayer.stop()
                exoPlayer.clearMediaItems()
            }

            EventType.SEEK_TO.value -> {
                val duration = args.arguments.toString().toLongOrNull() ?: 0
                if(duration > 0) {
                    exoPlayer.seekTo(duration)
                }
            }

            EventType.SEEK_PREVIOUS.value -> {
                val duration = args.arguments.toString().toLongOrNull() ?: 0
                Log.d("AAAAAAAA", "SEEK_PREVIOUS duration: $duration")
                if(duration > 0) {
                    val currentPlay = exoPlayer.currentPosition
                    val newPosition = currentPlay - duration
                    if(newPosition > 0) {
                        exoPlayer.seekTo(newPosition)
                    }
                }
            }

            EventType.SEEK_NEXT.value -> {
                val duration = args.arguments.toString().toLongOrNull() ?: 0
                Log.d("AAAAAAAA", "SEEK_NEXT duration: $duration")
                if(duration > 0) {
                    val currentPlay = exoPlayer.currentPosition
                    val newPosition = currentPlay + duration
                    if(newPosition > 0) {
                        exoPlayer.seekTo(newPosition)
                    }
                }
            }

            EventType.SET_SPEED_PLAYER.value -> {
                val duration = args.arguments.toString().toFloatOrNull() ?: 1f
                if(duration > 0) {
                    exoPlayer.setPlaybackSpeed(duration)
                }
            }
        }
    }

    override fun initMedia(videoUrl: String) {
        val mediaItem = MediaItem.fromUri(videoUrl)
        exoPlayer.setMediaItem(mediaItem)
        exoPlayer.prepare()
        exoPlayer.play()
    }

    override fun initMedias(videoUrls: List<String>, isClearMediaList: Boolean) {
        if (isClearMediaList) {
            exoPlayer.clearMediaItems()
        }
        exoPlayer.addMediaItems(videoUrls.map { MediaItem.fromUri(it.toUri()) })
        exoPlayer.prepare()
        exoPlayer.play()
    }
}
