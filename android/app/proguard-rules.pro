#############################
# Flutter related
#############################
# Keep Flutter classes
-keep class io.flutter.app.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.Log { *; }

# Keep annotation classes
-keepattributes *Annotation*

#############################
# Google Play Core Library
#############################
-keep class com.google.android.play.core.** { *; }
-keep class com.google.android.play.core.splitcompat.** { *; }
-keep class com.google.android.play.core.splitinstall.** { *; }
-keep class com.google.android.play.core.tasks.** { *; }
-dontwarn com.google.android.play.core.**

#############################
# Stripe SDK rules
#############################
-keep class com.stripe.** { *; }
-dontwarn com.stripe.**
-keepclassmembers class * extends com.stripe.android.model.StripeModel {
    public static ** CREATOR;
}

#############################
# Firebase SDK rules
#############################
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Firebase Firestore
-keep class com.google.firestore.** { *; }
-dontwarn com.google.firestore.**

# Firebase Messaging
-keep class com.google.firebase.messaging.** { *; }

#############################
# Gson (used by Stripe + Firebase)
#############################
-keep class com.google.gson.** { *; }
-dontwarn com.google.gson.**
-keepattributes Signature
-keepattributes *Annotation*

#############################
# Kotlin coroutines
#############################
-dontwarn kotlinx.coroutines.**
-keep class kotlinx.coroutines.** { *; }

#############################
# AndroidX
#############################
-dontwarn androidx.**