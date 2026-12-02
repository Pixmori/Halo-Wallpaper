package com.mobile.flutter.wallpaper

import android.app.Activity
import android.app.WallpaperManager
import android.content.Intent
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.graphics.BitmapFactory
import android.graphics.ImageFormat
import android.graphics.Rect
import android.graphics.YuvImage
import android.util.Log
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.GlobalScope
import kotlinx.coroutines.launch
import java.io.ByteArrayOutputStream


class AppPlugin : MethodChannel.MethodCallHandler, FlutterPlugin, ActivityAware {


    private var activity: Activity? = null
    private var channel: MethodChannel? = null
    private val FLUTTERPLUGIN = "com.mobile.flutter.wallpaper/plugin"
    private var flutterResult: MethodChannel.Result? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (flutterResult == null) {
            flutterResult == result
        }
        when (call.method) {
            "share" -> {
                val url = call.argument<String>("url")
                val textIntent = Intent(Intent.ACTION_SEND)
                textIntent.type = "text/plain"
                textIntent.putExtra(
                    Intent.EXTRA_TEXT, url
                )
                activity?.startActivity(Intent.createChooser(textIntent, "Share"))
            }

            "feedback" -> {
                val emailIntent = Intent(Intent.ACTION_SEND)
                emailIntent.setType("plain/text")
                val recipients = arrayOf("firefixcode@gmail.com")
                emailIntent.putExtra(Intent.EXTRA_EMAIL, recipients)
                activity?.startActivity(Intent.createChooser(emailIntent, "Send"))
            }

            "setWallpaper" -> {
                val image = call.argument<ByteArray>("image")
                if (image != null) {
                    GlobalScope.launch {
                        setWallpaper(image)
                    }
                    result.success(true)
                }
            }

            "getVersionName" -> {
                try {
                    val packageManager: PackageManager = activity?.packageManager!!
                    val packageInfo: PackageInfo =
                        packageManager.getPackageInfo(activity?.packageName!!, 0)
                    val versionName = packageInfo.versionName
                    result.success(versionName)
                } catch (e: PackageManager.NameNotFoundException) {
                    e.printStackTrace()
                }
            }


        }
    }

    private fun setWallpaper(image: ByteArray) {
        var options: BitmapFactory.Options = BitmapFactory.Options()
        options.inSampleSize = 2
        val bitmap = BitmapFactory.decodeByteArray(image, 0, image.size, options)
        val wallpaperManager = WallpaperManager.getInstance(activity)
        wallpaperManager.setBitmap(bitmap, null, true, WallpaperManager.FLAG_SYSTEM)
        bitmap.recycle()
    }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, FLUTTERPLUGIN)
        channel?.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null)
        channel = null
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
    }

    override fun onDetachedFromActivityForConfigChanges() {
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
    }

    override fun onDetachedFromActivity() {
    }


}