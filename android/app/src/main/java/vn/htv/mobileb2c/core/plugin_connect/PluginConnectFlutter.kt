package vn.htv.mobileb2c.core.plugin_connect

import io.flutter.plugin.common.MethodCall

interface PluginConnectFlutter {
    fun pushCommand(command: String, action: String, args: MethodCall)
}