package com.test.social.pinapp.pinapp_social_media_test

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.net.URL
import org.json.JSONArray
import kotlinx.coroutines.*

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.pinapp.social/comments"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "getComments") {
                val postId = call.argument<Int>("postId")
                if (postId != null) {
                    // Ejecutar petición HTTP en background thread
                    CoroutineScope(Dispatchers.IO).launch {
                        try {
                            val comments = fetchComments(postId)
                            withContext(Dispatchers.Main) {
                                result.success(comments)
                            }
                        } catch (e: Exception) {
                            withContext(Dispatchers.Main) {
                                result.error("FETCH_ERROR", "Error al obtener comentarios: ${e.message}", null)
                            }
                        }
                    }
                } else {
                    result.error("INVALID_ARGUMENT", "postId es requerido", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }

    private fun fetchComments(postId: Int): List<Map<String, Any>> {
        val url = "https://jsonplaceholder.typicode.com/comments?postId=$postId"
        val response = URL(url).readText()
        val jsonArray = JSONArray(response)
        
        val comments = mutableListOf<Map<String, Any>>()
        for (i in 0 until jsonArray.length()) {
            val jsonObject = jsonArray.getJSONObject(i)
            val comment = mapOf(
                "id" to jsonObject.getInt("id"),
                "postId" to jsonObject.getInt("postId"),
                "name" to jsonObject.getString("name"),
                "email" to jsonObject.getString("email"),
                "body" to jsonObject.getString("body")
            )
            comments.add(comment)
        }
        
        return comments
    }
}
