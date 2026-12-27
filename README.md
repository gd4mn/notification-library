# Notification Library

JavaFX notices that stand out, for when the person at the computer must notice something before they act:

- **`Banner`**: a wide band across a window in orange and black caution stripes, its words on a dark pill.
  Hidden, taking no room, until shown.
- **`Notice`**: a notice for a status bar, aligned right so it grows to the left, coloured by its kind:
  `PLAIN`, `CAUTION` (orange, in black), `GOOD` (green, in white) or `BUSY` (black and mustard caution
  tape, in white: don't interrupt).
- **`TestingSign`**: the red-striped "Claudette testing" sign, a siren at each end, that Claude's own test
  runs show so nobody touches that window. `TestingSign.requested(property, args)` says whether the app
  was started with `--claudette` or with its system property set to true.

Package `notificationlib`, for JavaFX 27 and Java 27. It knows nothing about the app that uses it: the app
decides what to say, and when.

## Using it

It isn't published anywhere yet. An app in a folder beside it uses it as a Gradle included build:

```kotlin
// settings.gradle.kts
includeBuild("../NotificationLibrary")

// build.gradle.kts
dependencies { implementation("notificationlib:notification-library:1.+") }
```

Then add its styles to each scene:

```java
scene.getStylesheets().add(Notifications.stylesheet());   // or append Notifications.css() to your own sheet

Banner banner = new Banner();                              // under the toolbar
banner.show("Claude Code is working on this module\nWait until it's done before saving here.");

Notice notice = new Notice();                              // in the status bar
notice.show("MCP: Claude Code is connected", Notice.Kind.GOOD);

if (TestingSign.requested("myapp.testing", getParameters().getRaw())) toolbar.getItems().add(new TestingSign());
```

`./gradlew javadoc` writes the API documentation to `doc/`.

The siren is [Lucide](https://lucide.dev)'s (ISC License).

## Licence

MIT: see LICENSE.
