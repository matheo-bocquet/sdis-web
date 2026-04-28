package servlet;

import database.DaoGarde;
import database.DaoPompier;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import model.Garde;
import model.Pompier;

public class ServletPlanning extends HttpServlet {

    Connection cnx;

    @Override
    public void init() {
        cnx = (Connection) getServletContext().getAttribute("connection");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String[] args = request.getRequestURI().toLowerCase().split("/");
        String action = args.length > 2 ? args[2] : "lister";

        if ("ajouter".equals(action)) {
            request.setAttribute("lesPompiers", DaoPompier.getLesPompiers(cnx));
            getServletContext().getRequestDispatcher("/vues/rh/ajouterGarde.jsp").forward(request, response);
        } else if ("supprimer".equals(action)) {
            DaoGarde.supprimerGarde(cnx, Integer.parseInt(request.getParameter("id")));
            response.sendRedirect(request.getContextPath() + "/ServletPlanning/lister?success=deleted");
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Garde gd = DaoGarde.getGardeById(cnx, id);
            request.setAttribute("laGarde", gd);
            request.setAttribute("lesPompiers", DaoPompier.getLesPompiers(cnx));
            getServletContext().getRequestDispatcher("/vues/rh/modifierGarde.jsp").forward(request, response);
        } else {
            ArrayList<Garde> list = DaoGarde.getLesGardes(cnx);
            ArrayList<Garde> semaine = DaoGarde.getGardesASemaine(cnx);
            request.setAttribute("lesGardes", list);
            request.setAttribute("gardesSemaine", semaine);
            getServletContext().getRequestDispatcher("/vues/rh/listerGardes.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idGardeParam = request.getParameter("idGarde");
        if (idGardeParam != null && !idGardeParam.isEmpty()) {
            DaoGarde.modifierGarde(cnx, Integer.parseInt(idGardeParam),
                Integer.parseInt(request.getParameter("pompier_id")),
                request.getParameter("date_debut"),
                request.getParameter("date_fin"),
                request.getParameter("type_garde"),
                request.getParameter("note"));
            response.sendRedirect(request.getContextPath() + "/ServletPlanning/lister?success=updated");
            return;
        }
        DaoGarde.ajouterGarde(cnx,
            Integer.parseInt(request.getParameter("pompier_id")),
            request.getParameter("date_debut"),
            request.getParameter("date_fin"),
            request.getParameter("type_garde"),
            request.getParameter("note"));
        response.sendRedirect(request.getContextPath() + "/ServletPlanning/lister?success=added");
    }
}
