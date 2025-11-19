plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // لازم يكون بعدهم
    id("dev.flutter.flutter-gradle-plugin")
    // إضافة Google Services Plugin
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.day4"
    compileSdk = flutter.compileSdkVersion

    ndkVersion = "26.3.11579264"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.day4"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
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

dependencies {
    // Firebase BoM
    implementation(platform("com.google.firebase:firebase-bom:34.6.0"))

    // Firebase Analytics
    implementation("com.google.firebase:firebase-analytics")

    // Firestore (لو هتستخدمه)
    implementation("com.google.firebase:firebase-firestore")

    // Authentication (لو محتاج)
    implementation("com.google.firebase:firebase-auth")
}
