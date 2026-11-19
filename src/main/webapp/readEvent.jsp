<%@ page import="java.nio.file.*, java.nio.charset.StandardCharsets" %>
<%
    String eventFile = "C:/scripts/inotify_event.txt";
    String lastEvent = "";

    try {
        Path p = Paths.get(eventFile);
        if (Files.exists(p)) {
            lastEvent = new String(Files.readAllBytes(p), StandardCharsets.UTF_8).trim();
        }
    } catch (Exception e) {
        lastEvent = "Fehler: " + e.getMessage();
    }

    out.print(lastEvent);
%>
