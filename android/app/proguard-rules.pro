# =============================================================================
# Flutter — keep embedding & plugins (required for release minification)
# =============================================================================
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**

-keepclasseswithmembernames class * {
    native <methods>;
}

# =============================================================================
# Attributes (reflection, stack traces, Firebase / Gson-style serializers)
# =============================================================================
-keepattributes SourceFile,LineNumberTable
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes InnerClasses
-keepattributes EnclosingMethod

# =============================================================================
# Firebase & Google Play services
# =============================================================================
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**

# =============================================================================
# Kotlin
# =============================================================================
-dontwarn kotlin.reflect.jvm.internal.**
-keep class kotlin.Metadata { *; }
-keepclassmembers class kotlin.Metadata {
    public <methods>;
}

# =============================================================================
# OkHttp / Okio (used by many Flutter plugins; common R8 missing-class source)
# =============================================================================
-dontwarn okhttp3.**
-dontwarn okio.**
-dontwarn javax.annotation.**
-keepnames class okhttp3.internal.publicsuffix.PublicSuffixDatabase

# =============================================================================
# Logging / DI stubs pulled transitively
# =============================================================================
-dontwarn org.slf4j.**
-dontwarn org.slf4j.impl.**
-dontwarn javax.inject.**

# =============================================================================
# Retrofit / coroutines (safe keeps for reflection)
# =============================================================================
-keep,allowobfuscation,allowshrinking interface retrofit2.Call
-keep,allowobfuscation,allowshrinking class kotlin.coroutines.Continuation

# =============================================================================
# Facebook Login
# =============================================================================
-keep class com.facebook.** { *; }
-dontwarn com.facebook.**

# =============================================================================
# Google Maps & location (geolocator / maps)
# =============================================================================
-keep class com.google.android.gms.maps.** { *; }
-keep class com.google.android.gms.location.** { *; }
-keep class com.google.android.gms.common.** { *; }

# =============================================================================
# image_cropper (uCrop)
# =============================================================================
-keep class com.yalantis.ucrop** { *; }
-keep interface com.yalantis.ucrop** { *; }

# =============================================================================
# mobile_scanner — ML Kit & CameraX
# =============================================================================
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**
-keep class androidx.camera.** { *; }
-dontwarn androidx.camera.**

# =============================================================================
# Protobuf (Firestore, gRPC-style clients)
# =============================================================================
-keep class * extends com.google.protobuf.GeneratedMessageLite { *; }
-keepclassmembers class * extends com.google.protobuf.GeneratedMessageLite {
    <fields>;
}
-dontwarn com.google.protobuf.**

# =============================================================================
# Guava / desugaring edge cases
# =============================================================================
-dontwarn com.google.common.util.concurrent.ListenableFuture
-dontwarn java.lang.ClassValue
-dontwarn javax.lang.model.element.Modifier
-dontwarn java.lang.invoke.StringConcatFactory

# =============================================================================
# Kotlin coroutines
# =============================================================================
-keepclassmembernames class kotlinx.** {
    volatile <fields>;
}

# =============================================================================
# Play Core / legacy HTTP (transitive GMS)
# =============================================================================
-dontwarn com.google.android.play.core.**
-dontwarn org.apache.http.**
-dontwarn android.net.http.**
