# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Projektüberblick

`kleinbdels` ist eine schlanke Jakarta-Servlet/JSP-Webanwendung (BDE/Lieferschein-Erfassung, „Mobile Logistik“ der Eugen Klein GmbH) für Barcode-Scanner (u. a. Zebra-Geräte) und Tablets. Die gesamte Geschäftslogik liegt im **abas-ERP**; die Webapp ist nur eine dünne UI-Schicht, die über **abas EDP (`jedp.jar`, `de.abas.ceks.jedp.*`)** Infosysteme aufruft und deren Ausgabefelder anzeigt. Code, Kommentare und UI sind auf Deutsch.

## Build & Ausführung

- Java 21, Jakarta Servlet 6.0 (`jst.web` 6.0), Ziel-Runtime **Apache Tomcat 10.1**, Packaging `war`, Context-Root `/kleinbdels`.
- Entwickelt und gestartet wird in **Eclipse (WTP + m2e)**: Projekt auf dem Tomcat-10.1-Server in Eclipse deployen. Einstiegsseite: `http://localhost:8080/kleinbdels/lsbdelserfass_login.jsp`.
- **`mvn package` funktioniert so nicht ohne Weiteres**: `pom.xml` deklariert keine Dependencies. Die Servlet-API kommt nur über den Eclipse-Tomcat-Runtime-Container, `jedp.jar` über `.classpath` (`C:/kleinweb/jars/jedp.jar`) bzw. `src/main/webapp/WEB-INF/lib/jedp.jar`. Für einen reinen Maven-Build müssten `jakarta.servlet-api` (provided) und `jedp.jar` (system/lokales Repo) ergänzt werden. Außerdem importieren `EDPService` und `EdpDashboarSevice` ungenutzt `org.eclipse.jdt.internal.compiler.ast.PrefixExpression` – das kompiliert außerhalb von Eclipse nicht.
- Es gibt keine Tests, kein Linting und kein `web.xml` (Servlets per `@WebServlet`).
- Laufzeitabhängigkeiten: abas-Server `abas01:6550` (Mandant `demo`) und die Netzwerkfreigabe `\\abas01\demo\kleinimport\Cmrsignaturen\` (Signatur-PNGs). Zugangsdaten sind in den drei `Edp*Service`-Klassen hartkodiert (je identischer `beginSession`-Aufruf).

## Architektur

```
JSP (Formular POST) → Controller (Servlet) → Edp*Service.callAbas(model) → abas-Infosystem
                     ← forward/redirect JSP ← Model + HttpSession-Attribute ←
```

### Gemeinsames EDP-Muster (alle `service/Edp*Service`)
Jeder Request öffnet eine **neue** EDP-Session (`EDPFactory.createEDPSession(3.13)`), sucht das Infosystem per Query `65:1` mit `such=<NAME>`, öffnet es mit `EDIT_GET`, setzt Eingabefelder (`setFieldVal(0, ...)`), löst `bstart` aus, liest Ausgabefelder (`getFieldVal`) in das Model und beendet Editor + Session. Fehler werden nur per `System.out.println` geloggt (Tomcat-Konsole), nie an den Client weitergegeben. Feldnamen im Java-Code müssen exakt den Feldnamen im abas-Infosystem entsprechen.

| Service | Infosystem | Model |
|---|---|---|
| `EDPService` | `KLSERFASS` | `BdeSession` |
| `EdpFrachtbriefService` | `CMRFRACHTBRIEF` | `FrachtbriefSession` |
| `EdpDashboarSevice` | `KDASH` | (noch unfertig, Ergebnisse werden verworfen) |

### Flow 1: Login & Scan-Dialog (abas-gesteuert)
- `lsbdelserfass_login.jsp` invalidiert die Session und postet `txtScannerEingabe` an `/loginCheck` (`LoginController`), der `"LG"` voranstellt und `KLSERFASS` aufruft. Liefert abas einen `mitarbeiter`, geht es zu `lsbdelserfass_auswahl.jsp` (Menü), sonst zur von abas gelieferten Seite.
- `lsbdelserfass_scanneBarCode.jsp` postet an `/scanCheck` (`ScanController`). **abas steuert den Dialog vollständig**: Es liefert `prefix` (Zustand/Schritt, wird der nächsten Eingabe vorangestellt), `naechsteseite` (JSP-Pfad, auf den geforwardet wird), `hinweisma`, `messageOverlayText` sowie bis zu 5 dynamische Buttons (`txtbuN`/`idbuN`). Ein Button-Klick schreibt seine `idBu` ins Scannerfeld und submittet.
- `versionneu` ist die abas-Sitzungs-/Vorgangs-ID, die zwischen Requests mitgeführt wird. `SessionUtil.setOnce` setzt `warenEmpfNum`/`versionneu` nur beim ersten nicht-leeren Wert.
- Das Overlay erkennt Fehler anhand von Schlüsselwörtern im Text („fehler“, „ungültig“, „nicht gefunden“ …) und spielt dann `sounds/klingel.mp3`.

### Flow 2: CMR-Frachtbrief
- `frachtbrief.jsp` postet an `/frachtbrief` (`FrachbriefController` – Klassenname ohne „t“). Model `FrachtbriefSession` liegt in der Session unter dem Key **`bdeLs`** und wird in der JSP per EL (`${bdeLs.kuname}`, `${bdeLs.canvas}` …) gelesen.
- Unterschrift wird in einem `<canvas>` gezeichnet, als Base64-PNG im Feld `signatur` gesendet und als `SIG<bdeLs>.png` auf die abas-Freigabe geschrieben. `webdruck=true` löst in abas den Druck/PDF aus; danach wird das Session-Model entfernt. Kennzeichen (`kennkfz`, `kennanh`) werden zusätzlich als Session-Attribute gehalten.
- Das abas-Feld `canvas` liefert Tabellendaten als String: Zeilen getrennt durch `#`, Spalten durch `@` (in der JSP clientseitig geparst).
- Nach dem POST: Redirect (PRG) zurück auf `frachtbrief.jsp`.

### Sonstiges
- `watchEvent.jsp`/`readEvent.jsp`: eigenständiger Event-Monitor, pollt alle 500 ms die Datei `C:/scripts/inotify_event.txt` und zeigt bei `CREATE` ein Alarm-Overlay.
- `frachtbrief_20261122.jsp` ist eine datierte Sicherungskopie von `frachtbrief.jsp` (Konvention: Backups als `<name>_YYYYMMDD.jsp`); Änderungen gehören in `frachtbrief.jsp`.
- `pdf/CMR64571.PDF` ist eine statische Beispiel-PDF für den PDF-iframe.

## Bekannte Stolperfallen
- `BdeSession.setVersioNeu` (Tippfehler) ist der Setter zu `getVersionNeu` – beim Umbenennen alle Aufrufer anpassen.
- `EdpFrachtbriefService` schreibt den gelesenen `kennanh`-Wert per `setKennKfz` (überschreibt das KFZ-Kennzeichen).
- `FrachbriefController` prüft bei `kennanh` versehentlich `kennkfz.trim()` (NPE möglich, wenn `kennkfz` null ist).
- `frachtbrief.jsp` enthält die Hidden-Felder `kennkfz`/`kennanh` doppelt im Formular.
- `lsbdelserfass_auswahl.jsp` verlinkt auf `logout.jsp`, die nicht existiert.
- Services halten keinen Zustand über Requests; jede Aktion ist ein kompletter abas-Session-Roundtrip.
