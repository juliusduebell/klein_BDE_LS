package kleinbdels.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import kleinbdels.model.BdeSession;
import kleinbdels.service.EDPService;
// kleinbde/src/main/webapp/lsbdelserfass_scanneBarCode.jsp
@WebServlet("/loginCheck")

public class LoginController extends HttpServlet {
// @ override: überswchreibt Methoden der Elternklasse	
    @Override 
// doPost -->  Methode     HttpServletRequest --> Instanz bzw. Objekt der Klasse HttpServlet   
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        		HttpSession session = req.getSession();


        // Session-Bean holen oder neu anlegen
        BdeSession bde = (BdeSession) session.getAttribute("bde");
        if (bde == null) {
            bde = new BdeSession();
            session.setAttribute("bde", bde);
        }
       // System.out.println("LOGIN Mitarbeiter: " + bde.getMitarbeiter());

        // Eingabe aus dem Formular holen
        String eingabe = req.getParameter("txtScannerEingabe");

        // LG als Präfix voran stellen 
       String abasEingabe = "LG" + eingabe;
        bde.setScannerEingabe(abasEingabe);
        // EDP-Service aufrufen
        EDPService service = new EDPService();	
        service.callAbas(bde);
        session.setAttribute("mitarbeiter", bde.getMitarbeiter());
         session.setAttribute("hinweisma", bde.getHinweisma());
        session.setAttribute("prefix", bde.getPrefix());
        
        if (bde.getMitarbeiter() != null
                && !bde.getMitarbeiter().isEmpty()) {

            req.getRequestDispatcher("/lsbdelserfass_auswahl.jsp")
               .forward(req, resp);

        } else {

            String next = bde.getNaechsteSeite();
            req.getRequestDispatcher(next).forward(req, resp);
        }
        
        /**
        String next = bde.getNaechsteSeite();
        req.getRequestDispatcher(next).forward(req, resp);
        **/

        
    }
}
