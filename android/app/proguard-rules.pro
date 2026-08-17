# Flutter references Play Core's split-install APIs even without dynamic
# feature modules; this app doesn't use them, so silence the R8 warning.
-dontwarn com.google.android.play.core.**
