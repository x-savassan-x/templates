plugins {
    application
}

group = "com.example"
version = "0.1.0"

java {
    toolchain {
        languageVersion = JavaLanguageVersion.of(25)
    }
}

repositories {
    mavenCentral()
}

dependencies {
    // Add dependencies via gradle/libs.versions.toml, e.g.:
    // implementation(libs.guava)
    // testImplementation(platform(libs.junit.bom))
    // testImplementation(libs.junit.jupiter)
    // testRuntimeOnly(libs.junit.platform.launcher)
}

application {
    mainClass = "app.Main"
}

tasks.withType<JavaCompile>().configureEach {
    options.encoding = "UTF-8"
    options.compilerArgs.addAll(
        listOf(
            "-Xlint:all",
            "-Xlint:-processing",
            "-parameters",
            // "-Werror",
        ),
    )
}

tasks.withType<Test>().configureEach {
    // useJUnitPlatform()
    failOnNoDiscoveredTests = false
}
