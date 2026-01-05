// android/app/build.gradle.kts

// Ensure these imports are at the very top of the file
import java.io.FileInputStream
import java.util.Properties
import org.gradle.api.JavaVersion // Explicitly import JavaVersion for clarity

plugins {
    id("com.android.application")
    // Keep only this one for Kotlin Android plugin
//    id("org.jetbrains.kotlin.android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
//    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
    // Remove id("kotlin-android") if it was also present, as it's redundant

    kotlin("android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.firebase.crashlytics")
    kotlin("kapt")
}

// =====================================================================
// Keystore properties loading (as discussed)
// =====================================================================
val keystoreProperties = Properties()
// Check for "key.properties" as per your existing code
val keystorePropertiesFile = rootProject.file("key.properties")

if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
} else {
    println("WARNING: key.properties not found at ${keystorePropertiesFile.absolutePath}.")
    println("Release signing configurations will attempt to use environment variables or default to empty values.")

    keystoreProperties.setProperty("storeFile", System.getenv("KEYSTORE_FILE") ?: "")
    keystoreProperties.setProperty("storePassword", System.getenv("KEYSTORE_PASSWORD") ?: "")
    keystoreProperties.setProperty("keyAlias", System.getenv("KEY_ALIAS") ?: "")
    keystoreProperties.setProperty("keyPassword", System.getenv("KEY_PASSWORD") ?: "")
}
// =====================================================================


android {
    namespace = "com.dozen_diamonds.kosh" // Your app's unique namespace
    compileSdk = 36 // 35 // flutter.compileSdkVersion
    ndkVersion = "28.2.13676358" // "27.3.13750724" // "27.0.12077973" // "28.0.5197824" // "27.0.12077973" // Good to specify explicitly if needed

    // =====================================================================
    // Core Library Desugaring Configuration - CORRECTED
    // =====================================================================
    compileOptions {
        // This is the most crucial line for desugaring.
        isCoreLibraryDesugaringEnabled = true
        // For compatibility with flutter_local_notifications and common desugaring needs,
        // it's safest to set to Java 8.
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    packagingOptions {
        jniLibs {
            useLegacyPackaging = true
        }
    }

    kotlinOptions {
        // jvmTarget should typically match targetCompatibility for consistency.
        // If source/target are 1.8, jvmTarget should be "1.8".
        jvmTarget = "11"
    }
    // =====================================================================

    defaultConfig {
        applicationId = "com.dozen_diamonds.kosh" // Your application ID
        minSdk = 24 // 23 //flutter.minSdkVersion
        targetSdk = 35 // flutter.targetSdkVersion
        versionCode = flutter.versionCode.toInt() // Ensure this is .toInt() if from flutter.versionCode
        versionName = flutter.versionName

        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"

        // Uncomment this line if you face "Too many references" or similar issues on older Android versions (pre-API 21)
        // multiDexEnabled = true
        multiDexEnabled = true // Essential for many apps with multiple libraries like Firebase/Facebook

        externalNativeBuild {
            // For ndk-build, instead use the ndkBuild block.
            cmake {
                // Passes optional arguments to CMake.
                arguments += listOf("-DANDROID_SUPPORT_FLEXIBLE_PAGE_SIZES=ON")
            }
        }

    }

    // =====================================================================
    // Signing Configs (as discussed previously)
    // =====================================================================
    signingConfigs {
        create("release") {
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
        }
    }
    // =====================================================================

    buildTypes {
        release {
            // Apply the correctly defined 'release' signing config
            signingConfig = signingConfigs.getByName("release") // <--- CORRECTED THIS LINE

            isShrinkResources = true
            isMinifyEnabled = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
//            proguardFiles(
//                getDefaultProguardFile("proguard-android-optimize.txt"),
//                file("proguard-rules.pro")
//            )
        }

        debug {
            // Debug build type usually uses Android Studio's default debug signing,
            // or you can explicitly set it to the debug signing config if you have one.
            // signingConfig = signingConfigs.getByName("debug") // Uncomment if you have a custom debug signing config
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // =====================================================================
    // Core Library Desugaring Dependency - IMPORTANT: Use the latest stable version
    // =====================================================================
    // I recommend updating to 2.1.5 or newer, as 2.0.4 might have issues with newer AGP versions.
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")

    // Other dependencies
    testImplementation("junit:junit:4.13.2")
    androidTestImplementation("androidx.test.ext:junit:1.1.5")
    androidTestImplementation("androidx.test.espresso:espresso-core:3.5.1")

    // Import the Firebase BoM (Bill of Materials) to manage library versions
    // This ensures all Firebase libraries you use are compatible
    // Check https://firebase.google.com/docs/android/setup#available-libraries for the latest BOM version
//    implementation(platform("com.google.firebase:firebase-bom:32.7.4")) // Use the latest stable version
    implementation(platform("com.google.firebase:firebase-bom:34.2.0"))

//    // START: Firebase Core (already detected in your logs)
//    implementation("com.google.firebase:firebase-core") // This pulls in Analytics by default
//    implementation("com.google.firebase:firebase-analytics-ktx") // Explicitly for Kotlin extension
//    implementation("com.google.firebase:firebase-messaging-ktx") // Explicitly for Kotlin extension
//    // END: Firebase Core
//
//    // Add dependencies for other Firebase products you use (e.g., Auth, Firestore, Crashlytics)
//    implementation("com.google.firebase:firebase-auth-ktx")
    implementation("com.google.firebase:firebase-auth")
//    // For Facebook login integrated with Firebase Auth
//    implementation("com.google.firebase:firebase-auth") // firebase-auth-ktx might pull this in, but explicitly include if needed.


    // START: Facebook SDK (for flutter_facebook_auth or similar)
    // Use the latest stable version from https://developers.facebook.com/docs/android/getting-started
    val facebookSdkVersion = "17.0.0" // Check for the latest stable version
    implementation("com.facebook.android:facebook-login:$facebookSdkVersion")
    // END: Facebook SDK

    // Add the multidex support library if your minSdkVersion is 20 or lower
    implementation("androidx.multidex:multidex:2.0.1") // Or the latest version

    implementation("com.google.android.gms:play-services-auth:20.7.0")
    implementation("com.google.android.gms:play-services-identity:18.0.1") // for Credentials API

    // Required by Razorpay for Google Pay India (Paisa API)
//    implementation("com.google.android.apps.nbu.paisa:inapp-client:1.0.0") // This is unofficial. See note below.

    implementation("com.google.firebase:firebase-crashlytics")
    implementation("com.google.firebase:firebase-analytics")

}