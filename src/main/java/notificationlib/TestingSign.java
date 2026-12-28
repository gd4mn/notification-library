package notificationlib;

import java.util.List;
import javafx.geometry.Pos;
import javafx.scene.Group;
import javafx.scene.control.Label;
import javafx.scene.control.Tooltip;
import javafx.scene.layout.HBox;
import javafx.scene.layout.Priority;
import javafx.scene.layout.Region;
import javafx.scene.paint.Color;
import javafx.scene.shape.SVGPath;
import javafx.scene.shape.StrokeLineCap;
import javafx.scene.shape.StrokeLineJoin;

/**
 * The sign Claude's own test runs show, so the person at the computer knows Claude is driving that window
 * and keeps their hands off: red and darker red stripes, a white siren at each end, and the words between.
 * It asks for little width and stretches to fill what it is given (a toolbar's empty middle, say).
 *
 * <p>Show it when {@link #requested} says so: the app was started with {@code --claudette}, or with the
 * app's own system property set to true. Add {@link Notifications#css()} or {@link Notifications#stylesheet()}
 * to the scene.
 */
public class TestingSign extends HBox {
    /** The program argument that asks for the sign. */
    public static final String ARGUMENT = "--claudette";

    /** Siren, from Lucide (https://lucide.dev, ISC License). */
    private static final String SIREN = "M7 18v-6a5 5 0 1 1 10 0v6 M5 21a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-1a2 2 0 0 0-2-2H7a2 2 0 0 0-2 2z"
        + " M21 12h1 M18.5 4.5 18 5 M2 12h1 M12 2v1 M4.929 4.929l.707.707 M12 12v6";

    /** "Claudette testing", with a tooltip saying to keep hands off. */
    public TestingSign() { this("Claudette testing", "Claudette is testing this: hands off until this is gone"); }

    /** The sign saying `words`, with `tip` as its tooltip (none if null). */
    public TestingSign(String words, String tip) {
        Label label = new Label(words);
        Region left = new Region(), right = new Region();
        HBox.setHgrow(left, Priority.ALWAYS);
        HBox.setHgrow(right, Priority.ALWAYS);
        getChildren().addAll(siren(18), left, label, right, siren(18));
        getStyleClass().add("testing-sign");
        setAlignment(Pos.CENTER);
        setMinWidth(Region.USE_PREF_SIZE);
        setPrefWidth(150);  // asks for little, so nothing overflows, and stretches over the room it is given
        if (tip != null) Tooltip.install(this, new Tooltip(tip));
    }

    /** Whether the sign was asked for: {@code --claudette} among `args`, or the system property `property` set to true. */
    public static boolean requested(String property, List<String> args) {
        return (property != null && Boolean.getBoolean(property)) || (args != null && args.contains(ARGUMENT));
    }

    /** A white siren, `size` pixels square: drawn here, so the app's own icon styles leave it alone. */
    static Group siren(double size) {
        SVGPath line = new SVGPath();
        line.setContent(SIREN);
        line.getStyleClass().add("testing-sign-siren");
        line.setFill(Color.TRANSPARENT);
        line.setStroke(Color.WHITE);
        line.setStrokeWidth(2);
        line.setStrokeLineCap(StrokeLineCap.ROUND);
        line.setStrokeLineJoin(StrokeLineJoin.ROUND);
        line.setScaleX(size / 24);
        line.setScaleY(size / 24);
        Group icon = new Group(line);
        icon.setMouseTransparent(true);
        return icon;
    }
}
