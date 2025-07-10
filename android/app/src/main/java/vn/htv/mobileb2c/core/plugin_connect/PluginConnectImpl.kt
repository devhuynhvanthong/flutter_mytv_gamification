package vn.htv.mobileb2c.core.plugin_connect

import android.util.Log
import io.flutter.plugin.common.MethodCall
import vn.htv.mobileb2c.core.player.PlayerController
import vn.htv.mobileb2c.repository.data.CommendAction

class PluginConnectImpl(
    private val channelPlayerController: PlayerController,
    private val vodPlayerController: PlayerController
) : PluginConnectFlutter {

    override fun pushCommand(command: String, action: String, args: MethodCall) {
        Log.d("AAAAAAAA", "PluginConnectImpl command: $command, action: $action, args: ${args.arguments}")
        when (action) {
            CommendAction.CHANNEL_PLAY.value -> {
                channelPlayerController.pushCommand(command, args)
            }

            CommendAction.VOD_PLAY.value -> {
                vodPlayerController.pushCommand(command, args)
            }
        }
    }
}