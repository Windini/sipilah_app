plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")

    // ✅ Plugin Firebase (tanpa version & apply false)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.sipilah_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.sipilah_app"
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
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // 🔥 Firebase BoM (WAJIB)
    implementation(platform("com.google.firebase:firebase-bom:34.12.0"))

    // 🔥 Firestore (UNTUK LIKE SYSTEM KAMU)
    implementation("com.google.firebase:firebase-firestore")

    // (opsional)
    implementation("com.google.firebase:firebase-analytics")
}