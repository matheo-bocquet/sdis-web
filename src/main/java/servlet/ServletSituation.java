
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import database.DaoCaserne;
import database.DaoSituation;
import jakarta.servlet.ServletContext;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.util.ArrayList;
import model.Caserne;
import model.Intervention;
import model.Situation;

/**
 *
 * @author ts1sio
 */
public class ServletSituation extends HttpServlet {

     Connection cnx ;
            
    @Override
    public void init()
    {     
        ServletContext servletContext=getServletContext();
        cnx = (Connection)servletContext.getAttribute("connection");     
    }

    
    
    
    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ServletCaserne</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ServletCaserne at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    
        String url = request.getRequestURI().toLowerCase(); 
     
        String[] args = url.split("/");
       
        // Récup et affichage les eleves 
        if(args[2].equals("lister"))
        {              
            ArrayList<Situation> lesSituations = DaoSituation.getLesSituations(cnx);
            request.setAttribute("pLesSituations", lesSituations);
            //System.out.println("lister eleves - nombres d'élèves récupérés" + lesEleves.size() );
           getServletContext().getRequestDispatcher("/vues/situation/listerSituation.jsp").forward(request, response);
        }
        else if(args[2].equals("consulter"))
        {
            int idSituation = Integer.parseInt((String)request.getParameter("idSituation"));
            Situation s= DaoSituation.getSituationById(cnx, idSituation);
            request.setAttribute("sSituation", s);
            ArrayList<Intervention> lesInterventions = DaoSituation.getInterventionsBySituationId(cnx, idSituation);
            request.setAttribute("lesInterventions", lesInterventions);
            Situation n = DaoSituation.getNomSituationById(cnx, idSituation);
            request.setAttribute("sNom", n);
            getServletContext().getRequestDispatcher("/vues/situation/consulterSituation.jsp").forward(request, response);
        }
        else if(args[2].equals("ajouter"))
        {
            getServletContext().getRequestDispatcher("/vues/situation/ajouterSituation.jsp").forward(request, response);
        }
        else if(args[2].equals("supprimer"))
        {
            DaoSituation.supprimerSituation(cnx, Integer.parseInt(request.getParameter("id")));
            response.sendRedirect(request.getContextPath() + "/ServletSituation/lister?success=deleted");
        }
        else if(args[2].equals("modifier"))
        {
            int idSituation = Integer.parseInt(request.getParameter("idSituation"));
            Situation s = DaoSituation.getSituationById(cnx, idSituation);
            request.setAttribute("sSituation", s);
            getServletContext().getRequestDispatcher("/vues/situation/modifierSituation.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idSituationParam = request.getParameter("idSituation");
        if (idSituationParam != null && !idSituationParam.isEmpty()) {
            DaoSituation.modifierSituation(cnx, Integer.parseInt(idSituationParam),
                request.getParameter("libelle"),
                request.getParameter("description"));
            response.sendRedirect(request.getContextPath() + "/ServletSituation/lister?success=updated");
            return;
        }
        DaoSituation.ajouterSituation(cnx,
            request.getParameter("libelle"),
            request.getParameter("description"));
        response.sendRedirect(request.getContextPath() + "/ServletSituation/lister?success=added");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}