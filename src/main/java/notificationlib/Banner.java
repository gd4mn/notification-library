package notificationlib;

import javafx.scene.control.Label;
import javafx.scene.layout.StackPane;
import javafx.scene.text.TextAlignment;

/**
 * A wide band across a window, in orange and black caution stripes, its words on a dark pill in the
 * middle: something is going on that the user must know before they act (another program is working on
 * the same file, say). Hidden, and taking no room, until {@link #show} is called.
 *
 * <p>Put it under a window's toolbar, and add {@link Notifications#css()} or
 * {@link Notifications#stylesheet()} to the scene.
 */
public class Banner extends StackPane {
    private final Label words = new Label();

    public Banner() {
        getChildren().add(words);
        getStyleClass().add("notify-banner");
        words.getStyleClass().add("notify-banner-words");
        words.setWrapText(true);
        words.setTextAlignment(TextAlignment.CENTER);
        setMaxWidth(Double.MAX_VALUE);
        shown(false);
    }

    /** Show the banner, saying `text` (a line break starts a second line). */
    public void show(String text) {
        words.setText(text);
        shown(true);
    }

    /** Hide the banner: it takes no room until shown again. */
    public void hide() { shown(false); }

    /** Whether the banner is showing. */
    public boolean isShowing() { return isVisible(); }

    /** The words shown. */
    public String getText() { return words.getText(); }

    private void shown(boolean on) {
        if (isVisible() == on && isManaged() == on) return;
        setVisible(on);
        setManaged(on);
    }
}
