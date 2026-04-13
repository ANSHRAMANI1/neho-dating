# Fix missing OkHttp classes (R8 shrinking issue)
-dontwarn okhttp3.Call
-dontwarn okhttp3.Dispatcher
-dontwarn okhttp3.OkHttpClient
-dontwarn okhttp3.Request$Builder
-dontwarn okhttp3.Request
-dontwarn okhttp3.Response
-dontwarn okhttp3.ResponseBody

# Stronger (recommended in most OkHttp-based Flutter plugins)
-keep class okhttp3.** { *; }
-keep class okio.** { *; }
-dontwarn okio.**
