package servlet;

import database.ConnexionBdd;
import database.DaoGrade;
import database.DaoPompier;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.ArrayList;
import model.Grade;
import model.Pompier;

public class ServletProfil extends HttpServlet {

    Connection cnx;

    @Override
    public void init() {
        cnx = (Connection) getServletContext().getAttribute("connection");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("utilisateurConnecte");
        if (email != null) {
            Pompier pompier = DaoPompier.getPompierByEmail(cnx, email);
            ArrayList<Grade> lesGrades = DaoGrade.getLesGrades(cnx);
            request.setAttribute("lePompier", pompier);
            request.setAttribute("lesGrades", lesGrades);
        }
        getServletContext().getRequestDispatcher("/vues/profil.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("utilisateurConnecte");
        String action = request.getParameter("action");

        if ("profil".equals(action)) {
            // Modifier nom, prénom, grade, téléphone, email
            String nom        = request.getParameter("nom");
            String prenom     = request.getParameter("prenom");
            String telephone  = request.getParameter("telephone");
            int gradeId       = Integer.parseInt(request.getParameter("grade_id"));
            String newEmail   = request.getParameter("email");

            Pompier p = DaoPompier.getPompierByEmail(cnx, email);
            if (p != null) {
                DaoPompier.modifierProfilPompier(cnx, p.getId(), nom, prenom, gradeId, telephone);
            }
            if (newEmail != null && !newEmail.isEmpty() && !newEmail.equals(email)) {
                DaoPompier.modifierEmailCompte(cnx, email, newEmail);
                session.setAttribute("utilisateurConnecte", newEmail);
            }
            // Rafraîchir session
            session.setAttribute("nomPrenomPompier", nom + " " + prenom);
            // Récupérer le nouveau libellé de grade pour la session
            for (Grade g : DaoGrade.getLesGrades(cnx)) {
                if (g.getId() == gradeId) {
                    session.setAttribute("gradePompier", g.getLibelle());
                    break;
                }
            }
            response.sendRedirect(request.getContextPath() + "/profil?success=profil");

        } else {
            // Modifier le mot de passe
            String currentPassword = request.getParameter("current_password");
            String newPassword     = request.getParameter("new_password");
            String confirmPassword = request.getParameter("confirm_password");

            if (!newPassword.equals(confirmPassword)) {
                response.sendRedirect(request.getContextPath() + "/profil?error=password_mismatch");
                return;
            }
            boolean valid = ConnexionBdd.verifierAuthentification(email, currentPassword);
            if (!valid) {
                response.sendRedirect(request.getContextPath() + "/profil?error=wrong_password");
                return;
            }
            try (PreparedStatement stmt = cnx.prepareStatement(
                    "UPDATE compte SET password = ? WHERE email = ?")) {
                stmt.setString(1, newPassword);
                stmt.setString(2, email);
                stmt.executeUpdate();
            } catch (SQLException e) { e.printStackTrace(); }
            response.sendRedirect(request.getContextPath() + "/profil?success=password");
        }
    }
}
