package com.flutify.music.flutify_app

import android.content.Intent
import androidx.core.content.FileProvider
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

object StoryPlugin {
    fun register(engine: FlutterEngine, activity: MainActivity) {
        MethodChannel(engine.dartExecutor.binaryMessenger, "flutify/story")
            .setMethodCallHandler { call, result ->
                if (call.method != "share") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                try {
                    val card = File(call.arguments as String).canonicalFile
                    require(card.parentFile == File(activity.cacheDir, "lyric-cards").canonicalFile)
                    require(card.isFile && card.extension == "png")
                    val uri = FileProvider.getUriForFile(activity, "${activity.packageName}.updates", card)
                    val share = Intent(Intent.ACTION_SEND).apply {
                        type = "image/png"
                        putExtra(Intent.EXTRA_STREAM, uri)
                        addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                    }
                    activity.startActivity(Intent.createChooser(share, null))
                    result.success(null)
                } catch (e: Exception) {
                    result.error("share_failed", e.message, null)
                }
            }
    }
}
