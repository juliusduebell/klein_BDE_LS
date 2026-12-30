/*
 * Erstellt: Julius Dübell 17.02.2026
 * - Hinzufügen von Feldern
 * */
package kleinbdels.service;

import org.eclipse.jdt.internal.compiler.ast.PrefixExpression;

import de.abas.ceks.jedp.*;
import kleinbdels.model.BdeSession;

public class EDPService {
	
    public void callAbas(BdeSession bde) {
        String ref = "";
        EDPSession session = EDPFactory.createEDPSession(3.13);

        // 1. Session starten
        try {
            session.beginSession("abas01", 6550, "demo", "Xbde2021%", "Pzeinput.java");
        } catch (CantBeginSessionException cbse) {
            System.out.println("Fehler: Begin session: " + cbse.getMessage());
            return; // WICHTIG: abbrechen!
        }

        // 2. Infosystem suchen
        try {
            EDPQuery edpQ1 = session.createQuery();
            edpQ1.startQuery("65:1", "", "such=KLSERFASS", "such");
            edpQ1.getNextRecord();
            ref = edpQ1.getField(1);
        } catch (Exception e) {
            System.out.println("Fehler: Infosystem-Aufruf: " + e.getMessage());
        }

        // 3. Editor öffnen
        EDPEditor edpE1 = session.createEditor();
        try {
            edpE1.beginEdit(
                    EDPEditor.EDIT_GET,
                    "Infosystem",
                    "",
                    EDPEditor.REFTYPE_REF,
                    ref
            );
                  } catch (CantBeginEditException e) {
            System.out.println("Fehler: CantBeginEditException begin Edit: " + e.getMessage());
            return;
        }
        	
        // 4. Eingabefeld setzen
        try {edpE1.setFieldVal(0, "idBu", bde.getIdBu());
    	} catch (CantChangeFieldValException e) {System.out.println("EDPService - idBu  " + e.getMessage());}
        try {edpE1.setFieldVal(0, "versionneu", bde.getVersionNeu());
    	} catch (CantChangeFieldValException e) {System.out.println("EDP Service - versionneu  " + e.getMessage());}
        // txtscannereingabe wird vom ScanControler aus:  prefix +  txtscannereingabe zusammengebastelt. 
        try { System.out.println("EDP Service setze txtscannereingabe " + bde.getScannerEingabe());
        	edpE1.setFieldVal(0, "txtscannereingabe", bde.getScannerEingabe());
        	System.out.println("Scannereigabe " + bde.getScannerEingabe());
        	//System.out.println("EDPServ. txtscannereingabe " + bde.getScannerEingabe());
        	} catch (CantChangeFieldValException e) {System.out.println("Fehler txtscannereingabe  " + e.getMessage());}
        // Prefix setzen, damit das IS weiss was zu tun ist 
        try { edpE1.setFieldVal(0, "prefix", bde.getPrefix());
        	} catch (CantChangeFieldValException e) {System.out.println("Fehler setze Prefix  " + e.getMessage());}
        // Warenempfänger immer mitgeben, sobald er bekannt ist (nicht leer)
        String warenEmpfNumEingabe = bde.getWarenEmpfNum();
        if (warenEmpfNumEingabe != null && !warenEmpfNumEingabe.trim().isEmpty()) {
            try {edpE1.setFieldVal(0, "warenempfnum", warenEmpfNumEingabe);
        	System.out.println("------> warenEmpfNum" + warenEmpfNumEingabe);
            } catch (CantChangeFieldValException e) {System.out.println("Fehler setze warenempfnum  " + e.getMessage());}
        }
        // initeil immer mitgeben, sobald es bekannt ist (nicht leer)
        String initeilEingabe = bde.getIniteil();
        if (initeilEingabe != null && !initeilEingabe.trim().isEmpty()) {
            try {edpE1.setFieldVal(0, "initeil", initeilEingabe);
            } catch (CantChangeFieldValException e) {System.out.println("Fehler setze initeil  " + e.getMessage());}
        }
        // Ausführen des Infosystems immer mit bstart 
        try {edpE1.setFieldVal(0, "bstart", "");
			} catch (CantChangeFieldValException e2) {System.out.println("Fehler Startbutton: " + e2.getMessage());}	

        // 6. Antwortfelder lesen
        try {
        	 
        	// Versioneu - abas Ts  abas Id
        	String versionneu = edpE1.getFieldVal("versionneu");
        	bde.setVersionNeu(versionneu);
        	//System.out.println("Version Neu: =======> " + versionneu);
        	
        	// Prefix : steuert das Verhalten des Infosystems KLSERFASS
            String prefix = edpE1.getFieldVal("prefix");
            System.out.println("EdpServicegetPrefix "+ prefix);
            bde.setPrefix(prefix);
             
            // Name des Mitarbeiters  
        	String mitarbeiter = edpE1.getFieldVal("mitarbeiter");  // Mitarbeiterkürzel
        	   bde.setMitarbeiter(mitarbeiter);
        	// Warenempfänger   
        	   String warenempfnum = edpE1.getFieldVal("warenempfnum"); 
        	// Leere Antwort überschreibt den gemerkten Warenempfänger nicht
        	if (warenempfnum != null && !warenempfnum.trim().isEmpty()) {
        	    bde.setWarenEmpfNum(warenempfnum);
        	}
            // Hinweis für den Mitarbeiter was zu tun ist
            String hinweisma     = edpE1.getFieldVal("hinweisma");  
            	bde.setHinweisma(hinweisma);   
            	//System.out.println( "EDPService hinweisMa: " + hinweisma);
            // nachste Seite die angezeigt werden soll; Werte aus abas IS holen und in BdeSession speichern
            String naechsteSeite = edpE1.getFieldVal("naechsteseite");
            	bde.setNaechsteSeite(naechsteSeite); 
            // Button1 Werte aus abas IS holen und in BdeSession speichern
            String txtbu1 = edpE1.getFieldVal("txtbu1");
            bde.setTxtbu1(txtbu1);
            String idbu1 = edpE1.getFieldVal("idbu1");
            bde.setIdBu1(idbu1);
            // Button2 Werte aus abas IS holen und in BdeSession speichern
            String txtbu2 = edpE1.getFieldVal("txtbu2");
            bde.setTxtbu2(txtbu2);
            System.out.println("Text button 1 " + txtbu1 );
            String idbu2 = edpE1.getFieldVal("idbu2");
            bde.setIdBu2(idbu2);
            // Button3 Werte aus abas IS holen und in BdeSession speichern            
            String txtbu3 = edpE1.getFieldVal("txtbu3");
            bde.setTxtbu3(txtbu3);
            String idbu3 = edpE1.getFieldVal("idbu3");
            bde.setIdBu3(idbu3);
            // Button4 Werte aus abas IS holen und in BdeSession speichern            
            String txtbu4 = edpE1.getFieldVal("txtbu4");
            bde.setTxtbu4(txtbu4);
            String idbu4 = edpE1.getFieldVal("idbu4");
            bde.setIdBu4(idbu4);
       
            // Button5 Werte aus abas IS holen und in BdeSession speichern
            String txtbu5 = edpE1.getFieldVal("txtbu5");
            bde.setTxtbu5(txtbu5);
            String idbu5 = edpE1.getFieldVal("idbu5");
            bde.setIdBu5(idbu5);
            
            // info messageOverlayText 
            String messageOverlayText = edpE1.getFieldVal("messageOverlayText");
            //System.out.println(messageOverlayText);
            bde.setMessageOverlayText(messageOverlayText);
            System.out.println(" messageOverlayText: " +  messageOverlayText);
            // initeil als letztes Feld lesen; leere Antwort überschreibt den gemerkten Wert nicht
            String initeil = edpE1.getFieldVal("initeil");
            if (initeil != null && !initeil.trim().isEmpty()) {
                bde.setIniteil(initeil);
            }
            
        } catch (Exception e) {
            System.out.println("Fehler beim Lesen der Antwortfelder: " + e.getMessage());
        }
        // 5. Editor beenden
        try {
            edpE1.endEditSave();
        } catch (Exception e) {
            //System.out.println("Fehler beim Ausführen des Editors: " + e.getMessage());
        }
        // 7. Session beenden
        try {
            session.endSession();
        } catch (Exception e) {
            //System.out.println("Fehler beim Beenden der Session: " + e.getMessage());
        }
    }
}