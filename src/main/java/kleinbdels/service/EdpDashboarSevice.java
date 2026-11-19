package kleinbdels.service;
import org.eclipse.jdt.internal.compiler.ast.PrefixExpression;

import de.abas.ceks.jedp.CantBeginEditException;
import de.abas.ceks.jedp.CantBeginSessionException;
import de.abas.ceks.jedp.CantChangeFieldValException;
import de.abas.ceks.jedp.EDPEditor;
import de.abas.ceks.jedp.EDPFactory;
import de.abas.ceks.jedp.EDPQuery;
import de.abas.ceks.jedp.EDPSession;
import kleinbdels.model.BdeSession;
public class EdpDashboarSevice {
	
	private String kunde;
    private String bdels;

    public EdpDashboarSevice() {
    }

    public String getKunde() {
        return kunde;
    }

    public void setKunde(String kunde) {
        this.kunde = kunde;
    }

    public String getBdels() {
        return bdels;
    }

    public void setBdels(String bdels) {
        this.bdels = bdels;
    }
	
	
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
	            edpQ1.startQuery("65:1", "", "such=KDASH", "such");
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
	       	        try {edpE1.setFieldVal(0, "bstart", "");
				} catch (CantChangeFieldValException e2) {System.out.println("Fehler Startbutton: " + e2.getMessage());}	

	        // 6. Antwortfelder lesen
	        try {
	        	 
       
	            // Button5 Werte aus abas IS holen und in BdeSession speichern
	            String kunde = edpE1.getFieldVal("kunde");
	            //bde.setTxtbu5(txtbu5);
	            String bdels = edpE1.getFieldVal("bdels");
	            //bde.setIdBu5(idbu5);
	            
	            // info messageOverlayText 
	            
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
