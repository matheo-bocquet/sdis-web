package filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class FiltrePermission implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);

        String uri = request.getRequestURI();
        String ctx = request.getContextPath();

        // Pages publiques : login
        if (uri.equals(ctx + "/") || uri.equals(ctx + "/connexion") || uri.startsWith(ctx + "/vues/style.jsp")) {
            chain.doFilter(req, res);
            return;
        }

        // Si pas connecté → login
        if (session == null || session.getAttribute("utilisateurConnecte") == null) {
            response.sendRedirect(ctx + "/");
            return;
        }

        String role = (String) session.getAttribute("roleUtilisateur");
        boolean isAdmin = "admin".equals(role);

        // URLs réservées aux admins : ajouter, modifier, supprimer, statut (congé)
        if (!isAdmin) {
            if (uri.contains("/ajouter") || uri.contains("/modifier") || uri.contains("/supprimer") || uri.contains("/statut")) {
                // Rediriger vers le lister de l'entité concernée
                String listerUrl = uri.replaceAll("/(ajouter|modifier|supprimer|statut).*", "/lister");
                // Cas spéciaux : profil (modifier = form submit) → autoriser profil
                if (uri.contains("/profil")) {
                    chain.doFilter(req, res);
                    return;
                }
                response.sendRedirect(listerUrl + "?error=forbidden");
                return;
            }
        }

        chain.doFilter(req, res);
    }
}
