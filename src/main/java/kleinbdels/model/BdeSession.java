package kleinbdels.model;

public class BdeSession {
	
    // Eingabe vom Scanner (mit VN-Prefix)
    private String scannerEingabe;

    // Mitarbeiterdaten aus abas
    private String mitarbeiterNummer;
    private String mitarbeiterName;

    // Steuerung der Navigation
    private String naechsteSeite;

    // Erweiterbar für spätere Schritte
    private String auftragNummer;
    private String kundeNummer;
    private String artikelNummer;
    private String hinweisma;
    private String mitarbeiter;
    private String prefix;
    private String txtbu1;
    private String txtbu2;
    private String txtbu3;
    private String txtbu4;
    private String txtbu5;
    private String idBu1;
    private String idBu2;
    private String idBu3;
    private String idBu4;
    private String idBu;
    private String idBu5;
    private String messageOverlayText;
    
    private String versionneu;
    private String warenEmpfNum;
    private String initeil;

  //HiddenField aus Formnular
    public String getIdBu() { 
    	return idBu;} 
	public void	setIdBu(String idBu) {
		this.idBu = idBu;
	}    
	
   
    
//versionneu = abas Session ID
    public String getVersionNeu() { return versionneu;} 
	public void	setVersionNeu(String versionneu) {this.versionneu = versionneu;}    
// Warenempfänge
	public String getWarenEmpfNum() { return warenEmpfNum;} 
	public void	setWarenEmpfNum(String warenEmpfNum) {this.warenEmpfNum = warenEmpfNum;}
// initeil: Wert aus abas, wird nur gemerkt und an abas zurückgegeben
	public String getIniteil() { return initeil;}
	public void	setIniteil(String initeil) {this.initeil = initeil;}

	//mitarbeiter Name
    public String getMitarbeiter() {return mitarbeiter;} 
	public void	setMitarbeiter(String mitarbeiter) {
	    this.mitarbeiter = mitarbeiter; 
		}
// Hinweis für den Mitarbeiter	
	public String getHinweisma() {return hinweisma;} 
	public void	setHinweisma(String hinweisma) {this.hinweisma = hinweisma;}
// Eingabe Scannerfeld
    public String getScannerEingabe() {return scannerEingabe;}
    public void setScannerEingabe(String scannerEingabe) {this.scannerEingabe = scannerEingabe;}

    // Mitarbeiter Nummer
    public String getMitarbeiterNummer() {return mitarbeiterNummer;}
    public void setMitarbeiterNummer(String mitarbeiterNummer) {this.mitarbeiterNummer = mitarbeiterNummer;}


    // Mitarbeiter Nummer
    public String getMitarbeiterName() {return mitarbeiterName;}
    public void setMitarbeiterName(String mitarbeiterName) {this.mitarbeiterName = mitarbeiterName;}
// Naechste Seite
    public String getNaechsteSeite() {return naechsteSeite;}
    public void setNaechsteSeite(String naechsteSeite) { this.naechsteSeite = naechsteSeite;}
// obsolet  oder 
    public String getAuftragNummer() {return auftragNummer;}
    public void setAuftragNummer(String auftragNummer) {this.auftragNummer = auftragNummer;}
// Kundennummer    
    public String getKundeNummer() {return kundeNummer;}
    public void setKundeNummer(String kundeNummer) {this.kundeNummer = kundeNummer;}
 // Artikelnummer
    public String getArtikelNummer() {return artikelNummer;}
    public void setArtikelNummer(String artikelNummer) {this.artikelNummer = artikelNummer;}
// Prefix
    public String getPrefix() {return prefix;}
    public void setPrefix(String prefix) {
       // System.out.println("Prefix Session: "+prefix);
    	this.prefix = prefix;}

    
// Buttons 1 -5 
    // setTxtbu1 & getTxtbu1
    public void setTxtbu1(String txtbu1) {this.txtbu1 = txtbu1;}
    public String getTxtbu1() {return txtbu1;}
    // setTxtbu2 & getTxtbu2
    public void setTxtbu2(String txtbu2) {this.txtbu2 = txtbu2;}
    public String getTxtbu2() {return txtbu2;}
    // setTxtbu3 & getTxtbu3
    public void setTxtbu3(String txtbu3) {this.txtbu3 = txtbu3;}
    public String getTxtbu3() {return txtbu3;}
    // setTxtbu4 & getTxtbu4
    public void setTxtbu4(String txtbu4) { this.txtbu4 = txtbu4;}
    public String getTxtbu4() {return txtbu4;}
 // setTxtbu5 & getTxtbu5
    public void setTxtbu5(String txtbu5) { this.txtbu5 = txtbu5;}
    public String getTxtbu5() {return txtbu5;}
    //setIdbu1 & getIdBu1
    public void setIdBu1(String idBu1) {this.idBu1 = idBu1;}
    public String getIdBu1() { return idBu1;}
    //setIdbu2 & getIdBu2
    public void setIdBu2(String idBu2) {this.idBu2 = idBu2;}
    public String getIdBu2() { return idBu2;}
    //setIdbu3 & getIdBu3
    public void setIdBu3(String idBu3) {this.idBu3 = idBu3;}
    public String getIdBu3() { return idBu3;}
  //setIdbu4 & getIdBu4
    public void setIdBu4(String idBu4) {this.idBu4 = idBu4;}
    public String getIdBu4() { return idBu4;}
    // setIdBu5
    public void setIdBu5(String idBu5) {this.idBu5 = idBu5;}
    public String getIdBu5() { return idBu5;}
    // set & get messageOverlayText
    public void setMessageOverlayText(String messageOverlayText) {
    	System.out.println("Session:  messageOverlayText: " +  messageOverlayText);
    	this.messageOverlayText = messageOverlayText;}
    public String getMessageOverlayText() { return messageOverlayText;}
    
    
    
    
}
