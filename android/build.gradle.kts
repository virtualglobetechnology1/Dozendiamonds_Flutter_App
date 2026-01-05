// Top-level build file where you can add configuration options common to all sub-projects/modules.
plugins {
    // This plugin is typically for Android Gradle Plugin
    // REMOVE the 'version' attribute here
    id("com.android.application") version "8.7.3" apply false
    id("com.android.library") apply false
    id("org.jetbrains.kotlin.android") version "2.1.0" apply false // Keep Kotlin version unless it also conflicts

    // START: Firebase Configuration
    // Add the dependency for the Google services Gradle plugin
    id("com.google.gms.google-services") version "4.4.3" apply false // Keep this version
    // END: Firebase Configuration

    // If you're using the Flutter plugin loader (usually added by Flutter)
    id("dev.flutter.flutter-plugin-loader") apply false // Keep this version
}

buildscript {
    repositories {
        google()
        mavenCentral()
    }

    dependencies {
        classpath("com.google.gms:google-services:4.4.1")
        classpath("com.google.firebase:firebase-crashlytics-gradle:2.9.9")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
