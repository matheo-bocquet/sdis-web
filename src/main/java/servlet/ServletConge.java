package servlet;

import database.DaoConge;
import database.DaoPompier;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.util.ArrayList;
import model.Conge;
import model.Pompier;

public class ServletConge extends HttpServlet {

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
            getServletContext().getRequestDispatcher("/vues/rh/ajouterConge.jsp").forward(request, response);
        } else if ("supprimer".equals(action)) {
            DaoConge.supprimerConge(cnx, Integer.parseInt(request.getParameter("id")));
            response.sendRedirect(request.getContextPath() + "/ServletConge/lister?success=deleted");
        } else if ("statut".equals(action)) {
            DaoConge.changerStatut(cnx, Integer.parseInt(request.getParameter("id")), request.getParameter("statut"));
            response.sendRedirect(request.getContextPath() + "/ServletConge/lister");
        } else if ("modifier".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Conge cg = DaoConge.getCongeById(cnx, id);
            request.setAttribute("leConge", cg);
            request.setAttribute("lesPompiers", DaoPompier.getLesPompiers(cnx));
            getServletContext().getRequestDispatcher("/vues/rh/modifierConge.jsp").forward(request, response);
        } else {
            ArrayList<Conge> list = DaoConge.getLesConges(cnx);
            request.setAttribute("lesConges", list);
            getServletContext().getRequestDispatcher("/vues/rh/listerConges.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idCongeParam = request.getParameter("idConge");
        if (idCongeParam != null && !idCongeParam.isEmpty()) {
            DaoConge.modifierConge(cnx, Integer.parseInt(idCongeParam),
                Integer.parseInt(request.getParameter("pompier_id")),
                request.getParameter("date_debut"),
                request.getParameter("date_fin"),
                request.getParameter("type_conge"),
                request.getParameter("statut"),
                request.getParameter("motif"));
            response.sendRedirect(request.getContextPath() + "/ServletConge/lister?success=updated");
            return;
        }
        DaoConge.ajouterConge(cnx,
            Integer.parseInt(request.getParameter("pompier_id")),
            request.getParameter("date_debut"),
            request.getParameter("date_fin"),
            request.getParameter("type_conge"),
            "En attente",
            request.getParameter("motif"));
        response.sendRedirect(request.getContextPath() + "/ServletConge/lister?success=added");
    }
}
