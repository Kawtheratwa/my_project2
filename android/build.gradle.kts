// File: android/build.gradle.kts

buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.android.tools.build:gradle:8.1.0")
        classpath("com.google.gms:google-services:4.4.2") // ✅ هذا السطر مهم
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// إعداد مجلدات البناء
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

// مهمة Clean
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

// ================================
// الإعدادات الخاصة بـ App Module
// يجب التأكد من تعديلها في android/app/build.gradle.kts
// ================================

/*
android {
    compileSdk = 34

    defaultConfig {
        applicationId = "com.example.my_project2" // عدل حسب اسم الباكيج لديك
        minSdk = 23     // 🔹 رفع الـ minSdkVersion لتوافق Firebase
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    ndkVersion = "27.0.12077973"  // 🔹 تحديد نسخة NDK المطلوبة لجميع الإضافات
}
*/

// ملاحظة: لا تنسى تفعيل الـ plugins في android/app/build.gradle.kts:
// plugins {
//     id("com.android.application")
//     id("org.jetbrains.kotlin.android")
//     id("com.google.gms.google-services")
// }
