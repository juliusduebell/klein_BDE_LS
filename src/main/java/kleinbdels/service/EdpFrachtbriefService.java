package kleinbdels.service;

import de.abas.ceks.jedp.CantBeginEditException;
import de.abas.ceks.jedp.CantBeginSessionException;
import de.abas.ceks.jedp.CantChangeFieldValException;
import de.abas.ceks.jedp.EDPEditor;
import de.abas.ceks.jedp.EDPFactory;
import de.abas.ceks.jedp.EDPQuery;
import de.abas.ceks.jedp.EDPSession;
import kleinbdels.model.FrachtbriefSession;

public class EdpFrachtbriefService {
	private String bdeLs;
	private String webdruck;
	private String kennkfz;
	private String kennanh;

	public String isWebdruck() {
		 System.out.println("getWebDruck" + webdruck);
        return webdruck;
    }

    public void setWebdruck(String webdruck) {
    	System.out.println("setWebDruck" + webdruck);
        this.webdruck = webdruck;
    }
    
    public String getKennkfz() {
        return kennkfz;
    }

    public void setKennkfz(String kennkfz) {
        this.kennkfz = kennkfz;
    } 
    
    
    
    public void callAbas(FrachtbriefSession bde) {
		 
	 	 
    		 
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
	            edpQ1.startQuery("65:1", "", "such=CMRFRACHTBRIEF", "such");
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
	        // Drucken
	        System.out.println("set fields EDP");
	        
	        
	        try { edpE1.setFieldVal(0, "webdruck",webdruck);
	        System.out.println("Setze in abas webdruck :  " + webdruck);
	        	} catch (CantChangeFieldValException e) {System.out.println("set webDruck  " + e.getMessage());}
	       
	        
	        String versionNeu = bde.getVersionNeu();
	        if (versionNeu != null && !versionNeu.trim().isEmpty()) {
	            try {
	                edpE1.setFieldVal(0, "versneu", versionNeu);
	                System.out.println("Setze nach prüfung Versionneu: " + versionNeu);
	            } catch (Exception e) {
	                e.printStackTrace();
	            }
	        }       
	        kennkfz = bde.getKennKfz(); 
	        try { edpE1.setFieldVal(0, "kennkfz",kennkfz);
	        System.out.println("Setze in abas kennkfz :  " + kennkfz);
	        	} catch (CantChangeFieldValException e) {System.out.println("set kennkfz  " + e.getMessage());}
	        
	        kennanh = bde.getKennAnh();
	        try { edpE1.setFieldVal(0, "kennanh",kennanh);
	        System.out.println("Setze in abas kennanh :  " + kennanh);
	        	} catch (CantChangeFieldValException e) {System.out.println("set kennanh  " + e.getMessage());}
	        
		        
	       System.out.println("Vorgang aus Maske:  " + bde.getBdeLs());
	        try { edpE1.setFieldVal(0, "bdels", bde.getBdeLs());
	        System.out.println("in CMR gesetzt :  "+bde.getBdeLs() );
	        	} catch (CantChangeFieldValException e) {System.out.println("set bdels  " + e.getMessage());}
	      
        
	        // 6. Antwortfelder lesen
	        try {
	            String bdeLs = edpE1.getFieldVal("bdels");
	            System.out.println("aus BDE LS gelesen:  "+ bdeLs);
	            bde.setBdeLs(bdeLs);
	            
	            String kuname = edpE1.getFieldVal("kuname");
	            System.out.println("Kunde  " + kuname);
	            bde.setKuname(kuname);
	            
	            String kunort = edpE1.getFieldVal("kunort");
	            System.out.println("Ort      " + kunort);
	            bde.setKunort(kunort);

	            String kustr = edpE1.getFieldVal("kustr");
	            System.out.println("Strasse  " + kustr);
	            bde.setKustr(kustr);

	            String gesgew = edpE1.getFieldVal("gesgew");
	            System.out.println("Gewicht  " + gesgew);
	            bde.setGesgew(gesgew);

	            String gespack = edpE1.getFieldVal("gespack");
	            System.out.println("Packst.  " + gespack);
	            bde.setGespack(gespack);
        		// ausdat
	            String ausdat = edpE1.getFieldVal("ausdat");
	            System.out.println("Datum.  " + ausdat);
	            bde.setAusdat(ausdat);
	            
	            String versionneu = edpE1.getFieldVal("versneu");
	            System.out.println("Versionneu aus abas:  " + versionneu);
	            bde.setVersionNeu(versionneu);
	            
	            kennkfz = edpE1.getFieldVal("kennkfz");
	            System.out.println("kennkfz aus abas:  " + kennkfz);
	            bde.setKennKfz(kennkfz);
	            
	            // kennanh
	            
	            kennanh = edpE1.getFieldVal("kennanh");
	            System.out.println("kennanh aus abas:  " + kennanh);
	            bde.setKennKfz(kennanh);
	            
	            // canvas
	            
	            String canvas = edpE1.getFieldVal("canvas");
	            System.out.println("canvas aus abas:  " + canvas);
	            bde.setCanvas(canvas);
	                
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
