plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") // ✅ لتفعيل Firebase
}

android {
    namespace = "com.example.my_project2"
    compileSdk = 34          // 🔹 حدد النسخة صراحة
    ndkVersion = "27.0.12077973"  // 🔹 النسخة التي ثبتتها

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.my_project2"
        minSdk = 23              // 🔹 لتوافق Firebase
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
