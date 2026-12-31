package com.flutify.music.flutify_app

import android.Manifest
import android.app.Activity
import android.content.pm.PackageManager
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.nio.ByteBuffer
import java.nio.ByteOrder

/** One foreground recording. No file, background service or persistent listener. */
class SongFinderMic(private val activity: Activity, messenger: BinaryMessenger) {
    companion object {
        const val REQUEST = 18742
        private const val RATE = 16000
        private const val LENGTH = RATE * 2 * 8
    }

    private val handler = Handler(Looper.getMainLooper())
    private val channel = MethodChannel(messenger, "flutify/song_finder")
    private var pending: MethodChannel.Result? = null
    @Volatile private var generation = 0
    private val timeout = Runnable { cancel() }

    init {
        channel.setMethodCallHandler { call, reply ->
            when (call.method) {
                "cancel" -> { cancel(); reply.success(null) }
                "listen" -> {
                    if (pending != null) {
                        reply.error("busy", null, null)
                    } else {
                        pending = reply
                        if (activity.checkSelfPermission(Manifest.permission.RECORD_AUDIO) ==
                            PackageManager.PERMISSION_GRANTED) {
                            begin()
                        } else {
                            activity.requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), REQUEST)
                        }
                    }
                }
                else -> reply.notImplemented()
            }
        }
    }

    fun permission(granted: Boolean) {
        if (granted) begin() else cancel()
    }

    fun cancel() {
        generation++
        handler.removeCallbacks(timeout)
        val result = pending
        pending = null
        result?.error("microphone", null, null)
    }

    fun detach() {
        cancel()
        channel.setMethodCallHandler(null)
    }

    private fun begin() {
        if (pending == null || activity.isFinishing) return cancel()
        val ticket = ++generation
        handler.postDelayed(timeout, 12000)
        Thread({
            val clip = runCatching { record(ticket) }.getOrNull()
            handler.post {
                if (generation != ticket) return@post
                if (clip == null) return@post cancel()
                handler.removeCallbacks(timeout)
                val result = pending
                pending = null
                result?.success(clip)
            }
        }, "SongFinderMic").start()
    }

    @Suppress("MissingPermission")
    private fun record(ticket: Int): ByteArray {
        val mono = AudioFormat.CHANNEL_IN_MONO
        val pcm = AudioFormat.ENCODING_PCM_16BIT
        val min = AudioRecord.getMinBufferSize(RATE, mono, pcm)
        check(min > 0 && generation == ticket)
        val recorder = AudioRecord(MediaRecorder.AudioSource.MIC, RATE, mono, pcm, maxOf(min, 8192))
        try {
            val buffer = ByteBuffer.allocate(LENGTH + 44).order(ByteOrder.LITTLE_ENDIAN)
            buffer.put("RIFF".toByteArray()).putInt(LENGTH + 36).put("WAVEfmt ".toByteArray())
                .putInt(16).putShort(1).putShort(1).putInt(RATE).putInt(RATE * 2)
                .putShort(2).putShort(16).put("data".toByteArray()).putInt(LENGTH)
            val bytes = buffer.array()
            check(generation == ticket)
            recorder.startRecording()
            check(recorder.recordingState == AudioRecord.RECORDSTATE_RECORDING)
            var pos = 44
            while (pos < bytes.size) {
                check(generation == ticket)
                val n = recorder.read(bytes, pos, minOf(3200, bytes.size - pos), AudioRecord.READ_NON_BLOCKING)
                check(n >= 0)
                if (n == 0) Thread.sleep(50) else pos += n
            }
            return bytes
        } finally {
            recorder.release()
        }
    }
}
