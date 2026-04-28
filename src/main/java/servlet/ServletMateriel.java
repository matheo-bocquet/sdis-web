package servlet;

import database.DaoCaserne;
import database.DaoMateriel;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import model.Materiel;

public class ServletMateriel extends HttpServlet {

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
            request.setAttribute("lesCasernes", DaoCaserne.getLesCasernes(cnx));
            getServletContext().getRequestDispatcher("/vues/logistique/ajouterMateriel.jsp").forward(request, response);
        } else if ("supprimer".equals(action)) {
            DaoMateriel.supprimerMateriel(cnx, Integer.parseInt(request.getParameter("id")));
            response.sendRedirect(request.getContextPath() + "/ServletMateriel/lister?success=deleted");
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Materiel mat = DaoMateriel.getMaterielById(cnx, id);
            request.setAttribute("leMateriel", mat);
            request.setAttribute("lesCasernes", DaoCaserne.getLesCasernes(cnx));
            getServletContext().getRequestDispatcher("/vues/logistique/modifierMateriel.jsp").forward(request, response);
        } else {
            ArrayList<Materiel> list = DaoMateriel.getLesMateriel(cnx);
            request.setAttribute("lesMateriel", list);
            getServletContext().getRequestDispatcher("/vues/logistique/listerMateriel.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idMaterielParam = request.getParameter("idMateriel");
        if (idMaterielParam != null && !idMaterielParam.isEmpty()) {
            DaoMateriel.modifierMateriel(cnx, Integer.parseInt(idMaterielParam),
                request.getParameter("caserne_id"),
                request.getParameter("libelle"),
                request.getParameter("categorie"),
                request.getParameter("quantite"),
                request.getParameter("quantite_min"),
                request.getParameter("date_verification"),
                request.getParameter("date_peremption"));
            response.sendRedirect(request.getContextPath() + "/ServletMateriel/lister?success=updated");
            return;
        }
        DaoMateriel.ajouterMateriel(cnx,
            request.getParameter("caserne_id"),
            request.getParameter("libelle"),
            request.getParameter("categorie"),
            request.getParameter("quantite"),
            request.getParameter("quantite_min"),
            request.getParameter("date_verification"),
            request.getParameter("date_peremption"));
        response.sendRedirect(request.getContextPath() + "/ServletMateriel/lister?success=added");
    }
}
