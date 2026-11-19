package kleinbdels.controller;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kleinbdels.model.FrachtbriefSession;
import kleinbdels.service.EdpFrachtbriefService;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Base64;
import java.util.Arrays;

@WebServlet("/frachtbrief")

public class FrachbriefController extends HttpServlet {
	 public FrachbriefController() {
	        System.out.println(">>> FrachbriefController geladen");
	    }
	
	@Override
    protected void doPost(HttpServletRequest req,
    		HttpServletResponse resp)
    				throws ServletException, IOException {
		         //  resp.getWriter().println("FrachtbriefController ist aktiv");
    				HttpSession session = req.getSession();
    				FrachtbriefSession frachtbrief = (FrachtbriefSession) session.getAttribute("bdeLs");
    				if (frachtbrief == null) {
    					frachtbrief = new FrachtbriefSession();
    					session.setAttribute("bdeLs", frachtbrief);
    				}
    				
    				req.getParameterMap().forEach((k, v) ->
    			    System.out.println(k + "========" + Arrays.toString(v))
    			);
    				
    				String bdeLsNummer = req.getParameter("bdeLs");
    				frachtbrief.setBdeLs(bdeLsNummer);
    				EdpFrachtbriefService service = new EdpFrachtbriefService();
    				
    				
       				// 12.11.2026 System.out.println("in controller  ====>" + service.getKennkfz());
    				
    				String webdruck = req.getParameter("webdruck");
    				System.out.println("Webdruck = " + webdruck);
    				
    				service.setWebdruck(webdruck);
    				
    				
    				
    				String bdeLsNummer1 = req.getParameter("bdeLs");
    				System.out.println("Parameter / Controller = " + bdeLsNummer1);
    				
    				// 11.11.2026
    				String versionneu = req.getParameter("versionneu");
    				frachtbrief.setVersionNeu(versionneu);
    				System.out.println("Controller VersionNeu = " + versionneu);
    				    				
    				String kennkfz = req.getParameter("kennkfz");
    				System.out.println("Controller get kennkfz = " + kennkfz);
					if (kennkfz != null && !kennkfz.trim().isEmpty()) {
    				    session.setAttribute("kennkfz", kennkfz);
    				// 12.11.2026
    				    frachtbrief.setKennKfz(kennkfz);
    				}
					
					String kennanh = req.getParameter("kennanh");
					System.out.println("Controller get kennanh = " + kennanh);
					if (kennanh != null && !kennkfz.trim().isEmpty()) {
    				    session.setAttribute("kennanh", kennanh);
    				    frachtbrief.setKennAnh(kennanh);
    				}

    			//	if (kennanh != null && !kennanh.trim().isEmpty()) {
    			//	    session.setAttribute("kennanh", kennanh);
    			//	}
    				
    				
    				String signatur = req.getParameter("signatur");
    				System.out.println("Signatur empfangen: "
    				        + (signatur != null));
    				
    				System.out.println("Controller BDELS = " + frachtbrief.getBdeLs());
    				
    				if (signatur != null && !signatur.isEmpty()) {

    				    String base64 = signatur.replace(
    				            "data:image/png;base64,", "");

    				    byte[] imageBytes =
    				            Base64.getDecoder().decode(base64);

    				    String dateiPfad =
    				            "\\\\abas01\\demo\\kleinimport\\Cmrsignaturen\\SIG"
    				            + frachtbrief.getBdeLs()
    				            + ".png";
    				    System.out.println("Dateipfad:  " + dateiPfad);	
    				    Files.write(
    				            Paths.get(dateiPfad),
    				            imageBytes);

    				    frachtbrief.setSignaturDatei(dateiPfad);

    				    System.out.println(
    				            "Signatur gespeichert: "
    				            + dateiPfad);
    				}
    				
    				
    				service.callAbas(frachtbrief);
    				// 11.11.2026
    				if ("true".equals(webdruck)) {
    				    session.removeAttribute("bdeLs");
    				}
    				resp.sendRedirect(req.getContextPath() + "/frachtbrief.jsp");
	
    }
}