// The Notification Library: JavaFX notices that stand out: a striped banner across a window, a notice
// for a status bar coloured by its kind, and the red "Claudette testing" sign for Claude's own test runs.
plugins { `java-library` }

// how an app names it: implementation("notificationlib:notification-library:1.+"), with includeBuild("../NotificationLibrary")
// in its settings.gradle.kts while the library isn't published anywhere
group = "notificationlib"
// 1.<number of commits>: each commit moves it on by one, by itself (1.0 outside a git checkout)
val commits = providers.exec {
    workingDir = layout.projectDirectory.asFile  // this repository's, even when built from another project
    commandLine("git", "rev-list", "--count", "HEAD")
    isIgnoreExitValue = true
}.standardOutput.asText.map { it.trim().ifEmpty { "0" } }
version = "1." + commits.getOrElse("0")

repositories { mavenCentral() }

val javafxVersion = "27.0.1"
val platform = run {
    val os = System.getProperty("os.name").lowercase()
    val arm = System.getProperty("os.arch").let { it == "aarch64" || it == "arm64" }
    when {
        os.contains("mac") -> if (arm) "mac-aarch64" else "mac"
        os.contains("win") -> "win"
        else -> if (arm) "linux-aarch64" else "linux"
    }
}

dependencies {
    // JavaFX comes from the app that uses the library
    for (m in listOf("javafx-base", "javafx-graphics", "javafx-controls")) {
        compileOnly("org.openjfx:$m:$javafxVersion:$platform")
    }
}

java { toolchain { languageVersion = JavaLanguageVersion.of(27) } }

// ./gradlew javadoc writes the API documentation to doc/, kept in the repository beside the code
tasks.javadoc {
    setDestinationDir(file("doc"))
    title = "Notification Library"  // no version: it moves on with every commit, and the doc would always be behind
    (options as StandardJavadocDocletOptions).apply {
        windowTitle = "Notification Library"
        links("https://docs.oracle.com/en/java/javase/27/docs/api/", "https://openjfx.io/javadoc/27/")
        addBooleanOption("Xdoclint:all,-missing", true)
    }
}
