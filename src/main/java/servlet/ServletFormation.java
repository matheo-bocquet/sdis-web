package servlet;

import database.DaoCaserne;
import database.DaoFormation;
import database.DaoPompier;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import model.Formation;
import model.Pompier;

public class ServletFormation extends HttpServlet {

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
            ArrayList<Pompier> lesPompiers = DaoPompier.getLesPompiers(cnx);
            request.setAttribute("lesPompiers", lesPompiers);
            getServletContext().getRequestDispatcher("/vues/rh/ajouterFormation.jsp").forward(request, response);
        } else if ("supprimer".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            DaoFormation.supprimerFormation(cnx, id);
            response.sendRedirect(request.getContextPath() + "/ServletFormation/lister?success=deleted");
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Formation f = DaoFormation.getFormationById(cnx, id);
            request.setAttribute("laFormation", f);
            request.setAttribute("lesPompiers", DaoPompier.getLesPompiers(cnx));
            getServletContext().getRequestDispatcher("/vues/rh/modifierFormation.jsp").forward(request, response);
        } else {
            ArrayList<Formation> list = DaoFormation.getLesFormations(cnx);
            request.setAttribute("lesFormations", list);
            getServletContext().getRequestDispatcher("/vues/rh/listerFormations.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idFormationParam = request.getParameter("idFormation");
        if (idFormationParam != null && !idFormationParam.isEmpty()) {
            DaoFormation.modifierFormation(cnx, Integer.parseInt(idFormationParam),
                Integer.parseInt(request.getParameter("pompier_id")),
                request.getParameter("libelle"),
                request.getParameter("date_obtention"),
                request.getParameter("date_expiration"),
                request.getParameter("organisme"));
            response.sendRedirect(request.getContextPath() + "/ServletFormation/lister?success=updated");
            return;
        }
        DaoFormation.ajouterFormation(cnx,
            Integer.parseInt(request.getParameter("pompier_id")),
            request.getParameter("libelle"),
            request.getParameter("date_obtention"),
            request.getParameter("date_expiration"),
            request.getParameter("organisme"));
        response.sendRedirect(request.getContextPath() + "/ServletFormation/lister?success=added");
    }
}
