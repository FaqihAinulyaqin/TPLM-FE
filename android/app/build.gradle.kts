plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.lms_sdn_227_margut"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    applicationVariants.all { variant ->
        variant.outputs.all { output ->
            def appName = "LMS SDN 227 Margut" // Replace "MyAppName" with your desired name
            def versionName = variant.versionName
            def versionCode = variant.versionCode

            // Construct the new APK file name (example format: MyAppName_1.0.0_1.apk)
            def newApkName = "${appName}_${versionName}_${versionCode}.apk"
            output.outputFileName = newApkName
        }
    }


    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.lms_sdn_227_margut"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
