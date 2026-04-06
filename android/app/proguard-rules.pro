########################################################
## ✅ Flutter + Razorpay + Firebase Safe Rules
########################################################

# --- Flutter core ---
-keep class io.flutter.** { *; }
-dontwarn io.flutter.embedding.**

# --- Razorpay SDK ---
-keep class com.razorpay.** { *; }
-dontwarn com.razorpay.**

# --- Fix missing annotations ---
-dontwarn proguard.annotation.Keep
-dontwarn proguard.annotation.KeepClassMembers

# --- Firebase (if used) ---
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# --- General safe rules ---
-keepattributes *Annotation*
-dontwarn javax.annotation.**
-dontwarn org.codehaus.mojo.animal_sniffer.IgnoreJRERequirement
