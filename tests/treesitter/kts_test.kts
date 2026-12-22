import org.jetbrains.kotlin.gradle.tasks.KotlinCompile

plugins {
    id("com.android.application")
    kotlin("android") version "2.0.0"
}

val compileSdkVersion by extra(34)

android {
    namespace = "com.example"
    defaultConfig {
        applicationId = "com.example"
        minSdk = 24
    }
    buildTypes {
        release {
            isMinifyEnabled = true
        }
        getByName("debug") {
            isDebuggable = true
        }
    }
}

dependencies {
    implementation("androidx.core:core-ktx:1.12.0")
    testImplementation(libs.junit)
}

tasks.register<Copy>("copyStuff") {
    from("a")
    into("b")
}

tasks.withType<KotlinCompile> {
    kotlinOptions.jvmTarget = "17"
}

val myTask by tasks.registering {
    doLast { println("hi") }
}

fun helper(x: Int) = x * 2

val names = listOf("a", "b").filter { it.isNotEmpty() }.map { it.uppercase() }
