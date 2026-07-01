# Divine Advocacy ProGuard rules

# Keep data models for Gson serialization
-keep class com.divineadvocacy.app.data.model.** { *; }
-keepclassmembers class com.divineadvocacy.app.data.model.** { *; }

# Gson
-keepattributes Signature
-keepattributes *Annotation*
-dontwarn sun.misc.**
-keep class com.google.gson.** { *; }
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

# Keep enums
-keepclassmembers enum * { *; }

# Compose
-keep class androidx.compose.** { *; }
