package kleinbdels.model;

public class FrachtbriefSession {
	 String bdeLs;
	 String kuname;
	 private String kunort;
	 private String kustr;
	 private String gesgew;
	 private String gespack;
	 private String ausdat;
	 private String signaturDatei;
	 private String versionneu;
	 private String kennkfz;
	 private String kennanh;
	 private String canvas;
	 
	  public String getBdeLs() {return  bdeLs;}
	  
	  public void setBdeLs(String bdeLs) {
		    if (bdeLs != null && !bdeLs.trim().isEmpty()) {
		    	this.bdeLs = bdeLs.trim();
		    }
		}
	  
	  
	    public String getKuname() {
	        return kuname;
	    }

	    public void setKuname(String kuname) {
	        this.kuname = kuname;
	    }
	    
	    public String getKunort() {
	        return kunort;
	    }

	    public void setKunort(String kunort) {
	        this.kunort = kunort;
	    }

	    public String getKustr() {
	        return kustr;
	    }

	    public void setKustr(String kustr) {
	        this.kustr = kustr;
	    }

	    public String getGesgew() {
	        return gesgew;
	    }

	    public void setGesgew(String gesgew) {
	        this.gesgew = gesgew;
	    }

	    public String getGespack() {
	        return gespack;
	    }

	    public void setGespack(String gespack) {
	        this.gespack = gespack;
	    }
// setAusdat
	    
	    public String getAusdat() {
	        return ausdat;
	    }

	    public void setAusdat(String ausdat) {
	        this.ausdat = ausdat;
	    }
	    
	    public String getVersionNeu() {
	        return versionneu;
	    }

	    public void setVersionNeu(String versionneu) {
	        this.versionneu = versionneu;
	    }
	    
	    
	    
	    public String getSignaturDatei() {
	        return signaturDatei;
	    }

	    public void setSignaturDatei(String signaturDatei) {
	        this.signaturDatei = signaturDatei;
	    }
	      
	    
	    public String getKennKfz() {
	    	System.out.println("Sesssion get kfz" + kennkfz );
	 	        return kennkfz;
	    }

	    public void setKennKfz(String kennkfz) {
	    	System.out.println("Sesssion set  kfz: " + kennkfz );
	        this.kennkfz = kennkfz;
	    }
	    
	    public String getKennAnh() {
	    	System.out.println("Sesssion get kennanh: " + kennanh );
	        return kennanh;
	    }

	    public void setKennAnh(String kennanh) {
	    	System.out.println("Sesssion set kennanh: " + kennanh );
	        this.kennanh = kennanh;
	    }
	    
	  // canvas
	    
	    public String getCanvas() {
	        return canvas;
	    }

	    public void setCanvas(String canvas) {
	        this.canvas = canvas;
	        
	    }
}
