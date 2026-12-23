import org.gradle.api.file.DirectoryProperty
import org.gradle.api.file.RegularFileProperty
import org.gradle.api.tasks.InputFile
import org.gradle.api.tasks.Internal
import org.gradle.api.tasks.OutputDirectory
import org.gradle.api.tasks.TaskAction
import org.gradle.process.ExecOperations
import java.util.Properties
import javax.inject.Inject

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "dev.luminyra.sail_example"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "dev.luminyra.sail_example"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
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

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

abstract class PrepareLauncherIcons @Inject constructor(
    private val exec: ExecOperations,
) : DefaultTask() {
    @get:Internal
    abstract val dart: RegularFileProperty

    @get:InputFile
    abstract val downloader: RegularFileProperty

    @get:InputFile
    abstract val manifest: RegularFileProperty

    @get:OutputDirectory
    abstract val resources: DirectoryProperty

    @TaskAction
    fun prepare() {
        exec.exec {
            commandLine(
                dart.get().asFile,
                downloader.get().asFile,
                "android",
                resources.get().asFile,
            )
        }
    }
}

val flutterSdk = providers.fileContents(
    rootProject.layout.projectDirectory.file("local.properties"),
).asText.map { contents ->
    Properties().apply { load(contents.reader()) }.getProperty("flutter.sdk")
}
val dartExecutable = if (System.getProperty("os.name").startsWith("Windows")) "dart.exe" else "dart"

androidComponents.onVariants { variant ->
    val variantName = variant.name.replaceFirstChar { it.uppercaseChar() }
    val task = tasks.register<PrepareLauncherIcons>("prepare${variantName}LauncherIcons") {
        dart.set(layout.file(flutterSdk.map { File(it, "bin/cache/dart-sdk/bin/$dartExecutable") }))
        downloader.set(layout.projectDirectory.file("../../tool/native_icons.dart"))
        manifest.set(layout.projectDirectory.file("../../tool/native_icons.json"))
        outputs.upToDateWhen { false }
    }
    checkNotNull(variant.sources.res).addGeneratedSourceDirectory(
        task,
        PrepareLauncherIcons::resources,
    )
}
