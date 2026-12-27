package notificationlib;

import java.util.Arrays;
import javafx.geometry.Pos;
import javafx.scene.control.Label;

/**
 * A notice for a status bar, aligned right so that a longer one grows to the left, and coloured by its
 * {@link Kind}: plain, a caution (orange, in black), good (green, in white), or busy (black and mustard
 * caution tape, in white: don't interrupt). Bold, so it can be read at a glance.
 *
 * <p>Give it the whole width it may fill (a third of the status bar, say): the colour fills that width.
 * Add {@link Notifications#css()} or {@link Notifications#stylesheet()} to the scene.
 */
public class Notice extends Label {
    /** How a notice looks: each but PLAIN is a style class on it of the same name, in lower case. */
    public enum Kind {
        /** Just the words, as the status bar's other text. */
        PLAIN,
        /** Orange, in black: something to mind, not an error. */
        CAUTION,
        /** Green, in white: all is well. */
        GOOD,
        /** Black and mustard caution tape, in white: work is going on that must not be interrupted. */
        BUSY;

        String styleClass() { return name().toLowerCase(java.util.Locale.ROOT); }
    }

    private Kind kind = Kind.PLAIN;

    public Notice() {
        getStyleClass().add("notice");
        setAlignment(Pos.CENTER_RIGHT);
        setMinWidth(0);
        setMaxWidth(Double.MAX_VALUE);
        setMaxHeight(Double.MAX_VALUE);
    }

    /** Say `text`, looking as `kind` says. An empty text with PLAIN shows nothing. */
    public void show(String text, Kind kind) {
        setText(text);
        if (kind == this.kind) return;
        getStyleClass().removeAll(Arrays.stream(Kind.values()).map(Kind::styleClass).toList());
        if (kind != Kind.PLAIN) getStyleClass().add(kind.styleClass());
        this.kind = kind;
    }

    /** Show nothing. */
    public void clear() { show("", Kind.PLAIN); }

    /** How it looks now. */
    public Kind getKind() { return kind; }
}
