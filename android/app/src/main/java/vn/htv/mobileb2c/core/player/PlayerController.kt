package vn.htv.mobileb2c.core.player

import io.flutter.plugin.common.MethodCall

interface PlayerController {
    fun pushCommand(command: String,  args: MethodCall)
    fun initMedia(videoUrl: String)
    fun initMedias(videoUrls: List<String>, isClearMediaList: Boolean)
}