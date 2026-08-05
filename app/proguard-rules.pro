# Keep JS interface if any is added later
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
