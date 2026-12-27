package notificationlib;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;

/**
 * The library's styles, for {@link Banner}, {@link Notice} and {@link TestingSign}: add the stylesheet to a
 * scene, {@code scene.getStylesheets().add(Notifications.stylesheet())}, or, for an app that builds its own
 * sheet as text, add {@link #css()} to the end of it.
 */
public final class Notifications {
    private Notifications() {}

    private static final String FILE = "/notificationlib/notifications.css";

    /** The stylesheet's URL, for Scene.getStylesheets(). */
    public static String stylesheet() {
        return Notifications.class.getResource(FILE).toExternalForm();
    }

    /** The stylesheet's text. */
    public static String css() {
        try (InputStream in = Notifications.class.getResourceAsStream(FILE)) {
            return new String(in.readAllBytes(), StandardCharsets.UTF_8);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
    }
}
