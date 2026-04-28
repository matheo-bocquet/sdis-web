/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import database.DaoTypeVehicule;
import database.DaoVehicule;
import form.FormVehicule;
import form.FormVehicule;
import jakarta.servlet.ServletContext;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.util.ArrayList;
import model.Intervention;
import model.TypeVehicule;
import model.Vehicule;

/**
 *
 * @author zakina
 */
public class ServletVehicule extends HttpServlet {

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
            out.println("<title>Servlet ServletVehicule</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ServletVehicule at " + request.getContextPath() + "</h1>");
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
            ArrayList<Vehicule> lesVehicules = DaoVehicule.getLesVehicules(cnx);
            request.setAttribute("vLesVehicules", lesVehicules);
           
            ArrayList<TypeVehicule> lesTypesVehicules = DaoTypeVehicule.getLesTypeVehicules(cnx);
            request.setAttribute("lesTypesVehicules", lesTypesVehicules);


       //System.out.println("lister eleves - nombres d'élèves récupérés" + lesEleves.size() );
            getServletContext().getRequestDispatcher("/vues/vehicule/listerVehicule.jsp").forward(request, response);
        }
        
        
        else if (args[2].equals("consulter")) {
            int idVehicule = Integer.parseInt((String) request.getParameter("idVehicule"));
            Vehicule vehicule = DaoVehicule.getVehiculeById(cnx, idVehicule);
            ArrayList<Intervention> listeDesInterventions = DaoVehicule.getLesInterventionsByVehicule(cnx, idVehicule);
            Vehicule nomVehicule = DaoVehicule.getNomVehiculeById(cnx, idVehicule);
            request.setAttribute("vVehicule", vehicule);
            request.setAttribute("lesInterventions", listeDesInterventions);
            request.setAttribute("vNom", nomVehicule);
            getServletContext().getRequestDispatcher("/vues/vehicule/consulterVehicule.jsp").forward(request, response);

          
           
        }
        
        else if(args[2].equals("ajouter")) {
            ArrayList<Vehicule> lesVehicules = DaoVehicule.getLesVehicules(cnx);
            request.setAttribute("vLesVehicules", lesVehicules);

            ArrayList<TypeVehicule> lesTypesVehicules = DaoTypeVehicule.getLesTypeVehicules(cnx);
            request.setAttribute("vLesTypeVehicules", lesTypesVehicules);

            this.getServletContext().getRequestDispatcher("/vues/vehicule/ajouterVehicule.jsp").forward(request, response);
        }

        else if(args[2].equals("supprimer")) {
            int idVehicule = Integer.parseInt(request.getParameter("idVehicule"));
            DaoVehicule.supprimerVehicule(cnx, idVehicule);
            response.sendRedirect(request.getContextPath() + "/ServletVehicule/lister?success=deleted");
        }
        else if(args[2].equals("modifier")) {
            int idVehicule = Integer.parseInt(request.getParameter("idVehicule"));
            Vehicule v = DaoVehicule.getVehiculeById(cnx, idVehicule);
            request.setAttribute("vVehicule", v);
            request.setAttribute("vLesTypeVehicules", DaoTypeVehicule.getLesTypeVehicules(cnx));
            getServletContext().getRequestDispatcher("/vues/vehicule/modifierVehicule.jsp").forward(request, response);
        }

        
        
        
        
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idVehiculeParam = request.getParameter("idVehicule");
        if (idVehiculeParam != null && !idVehiculeParam.isEmpty()) {
            DaoVehicule.modifierVehicule(cnx, Integer.parseInt(idVehiculeParam),
                request.getParameter("immat"),
                request.getParameter("dateOrigine"),
                request.getParameter("dateRevision"),
                Integer.parseInt(request.getParameter("idVehiculeType")));
            response.sendRedirect(request.getContextPath() + "/ServletVehicule/consulter?idVehicule=" + idVehiculeParam);
            return;
        }

        FormVehicule form = new FormVehicule();

        /* Appel au traitement et à la validation de la requête, et récupération du bean en résultant */
        Vehicule v = form.ajouterVehicule(request);
        
        /* Stockage du formulaire et de l'objet dans l'objet request */
        request.setAttribute( "form", form );
        request.setAttribute( "vVehicule", v );
		
        if (form.getErreurs().isEmpty()){
            Vehicule vehiculeInsere =  DaoVehicule.addVehicule(cnx, v);
            if (vehiculeInsere != null ){
                request.setAttribute( "vVehicule", vehiculeInsere );
                this.getServletContext().getRequestDispatcher("/vues/vehicule/consulterVehicule.jsp" ).forward( request, response );
            }
            else 
            {
                // Cas oùl'insertion en bdd a échoué
                //renvoyer vers une page d'erreur 
            }
           
        }
        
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
