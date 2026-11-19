package kleinbdels.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import kleinbdels.model.BdeSession;
import kleinbdels.service.EDPService;
import kleinbdels.util.SessionUtil;
// Hier wird das Servlet benannt auf welches sich die form action bezieht,
@WebServlet("/scanCheck")
public class ScanController extends HttpServlet {
// Diese Methode überschreibt Verhalten aus der Elternklasse.
    @Override
 // Überschreibt Methode doPost & legt die Objekte Request & Response an.
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        // Session-Bean holen oder neu anlegen
        BdeSession bde = (BdeSession) session.getAttribute("bde");
        if (bde == null) {
            bde = new BdeSession();
            session.setAttribute("bde", bde);
            bde.setPrefix("LG"); // Default-Prefix beim Login
        }
                
        
     // 1. Eingabe holen
        String eingabe = req.getParameter("txtScannerEingabe");

        // 2. Erste Eingabe immer LG + Eingabe
        bde.setScannerEingabe(bde.getPrefix() + eingabe);

     // 4. Prefix holen (nie null, Default = LG)
        String prefix = bde.getPrefix();
      //  System.out.println("Controller Prefix: " + prefix);

        // ID aus verstecktem Feld 
        //String idBu = req.getParameter("idBu"); // <-- HIER kommt die Button-ID an    
        //session.setAttribute("idBu", idBu);
        //System.out.println("===============> Id des Buttons aus Conroller ====================>" + idBu );

        // 3. abas aufrufen → setzt prefix, buttons, hinweis, next
        EDPService service = new EDPService();
        service.callAbas(bde);

        
        // 5. Prefix in Session legen
        session.setAttribute("prefix", prefix);

        // 6. Eingabe mit Prefix aktualisieren
        bde.setScannerEingabe(prefix + eingabe);
             
	   
        // Warenempfänge aus Session holen in Servlet & SessionUtil schreiben
        String warenEmpfNum = bde.getWarenEmpfNum();
        SessionUtil.setOnce(session, "warenEmpfNum", warenEmpfNum);
        
        
        String versionneu = bde.getVersionNeu();
        SessionUtil.setOnce(session, "versionneu", versionneu);
        
        // Hinweis aus der BdeSession holen &  in  Servlet legen 
        String hinweisma = bde.getHinweisma(); 
        session.setAttribute("hinweisma", hinweisma);
        
        // Werte für Button1 holen und in Session speichern
        String txtbu1 = bde.getTxtbu1();
        session.setAttribute("txtbu1", txtbu1);
        
        String idBu1 = bde.getIdBu1();
        session.setAttribute("idBu1", idBu1);
        // Werte für Button2 holen und in Session speichern      
        String txtbu2 = bde.getTxtbu2();
        session.setAttribute("txtbu2", txtbu2);
        String idBu2 = bde.getIdBu2();
        session.setAttribute("idBu2", idBu2);
        // Werte für Button3 holen und in Session speichern
        String txtbu3 = bde.getTxtbu3();
        session.setAttribute("txtbu3", txtbu3);
        String idBu3 = bde.getIdBu3();
        session.setAttribute("idBu3", idBu3);
        // Werte für Button4 holen und in Session speichern               
        String txtbu4 = bde.getTxtbu4();
        session.setAttribute("txtbu4", txtbu4);
        String idBu4 = bde.getIdBu4();
        session.setAttribute("idBu4", idBu4);
      
        //  Werte für Button5 holen und in Session speichern  
        String txtbu5 = bde.getTxtbu5();
        session.setAttribute("txtbu5", txtbu5);
        String idBu5 = bde.getIdBu5();
        session.setAttribute("idBu5", idBu5);
        
        // Werte für messageOverlayText
        String messageOverlayText = bde.getMessageOverlayText();
        session.setAttribute("messageOverlayText", messageOverlayText);  
        System.out.println(" Controller: messageOverlayText: " +  messageOverlayText);
        
        // abas liefert die nächste Seite
        String next = bde.getNaechsteSeite();
        System.out.println("Nächste Seite ------->" + next);
        // Weiterleiten auf die nächste JSP
        //req.getRequestDispatcher(next + ".jsp").forward(req, resp);
        req.getRequestDispatcher(next).forward(req, resp);
    }
}
