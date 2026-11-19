package kleinbdels.util;

import jakarta.servlet.http.HttpSession;

public class SessionUtil {

    // Wert nur setzen, wenn er noch nicht existiert oder leer ist
    public static void setOnce(HttpSession session, String key, String value) {
        if (value == null || value.trim().isEmpty()) {
            return; // null zählt nicht als Wert
        }

        String existing = (String) session.getAttribute(key);

        if (existing == null || existing.trim().isEmpty()) {
            session.setAttribute(key, value);
        }
    }

    // Wert immer überschreiben (bewusster Reset)
    public static void setForce(HttpSession session, String key, String value) {
        session.setAttribute(key, value);
    }

    // Wert holen, mit Fallback
    public static String get(HttpSession session, String key, String fallback) {
        String value = (String) session.getAttribute(key);
        if (value == null || value.trim().isEmpty()) {
            return fallback;
        }
        return value;
    }

    // Wert löschen
    public static void clear(HttpSession session, String key) {
        session.removeAttribute(key);
    }
}
