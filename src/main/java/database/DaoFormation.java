package database;

import java.sql.*;
import java.util.ArrayList;
import model.Formation;
import model.Pompier;
import model.Caserne;
import model.Grade;

public class DaoFormation {

    public static ArrayList<Formation> getLesFormations(Connection cnx) {
        ArrayList<Formation> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT f.id, f.libelle, f.date_obtention, f.date_expiration, f.organisme, " +
            "p.id AS p_id, p.nom, p.prenom, c.nom AS c_nom, g.libelle AS g_lib " +
            "FROM formation f " +
            "JOIN pompier p ON f.pompier_id = p.id " +
            "JOIN caserne c ON p.caserne_id = c.id " +
            "JOIN grade g ON p.grade_id = g.id " +
            "ORDER BY f.date_expiration ASC")) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Formation f = map(rs);
                list.add(f);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static ArrayList<Formation> getFormationsByPompier(Connection cnx, int pompierIdP) {
        ArrayList<Formation> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT f.id, f.libelle, f.date_obtention, f.date_expiration, f.organisme, " +
            "p.id AS p_id, p.nom, p.prenom, c.nom AS c_nom, g.libelle AS g_lib " +
            "FROM formation f JOIN pompier p ON f.pompier_id = p.id " +
            "JOIN caserne c ON p.caserne_id = c.id JOIN grade g ON p.grade_id = g.id " +
            "WHERE f.pompier_id = ? ORDER BY f.date_expiration ASC")) {
            stmt.setInt(1, pompierIdP);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static void ajouterFormation(Connection cnx, int pompierIdP, String libelle,
            String dateObtention, String dateExpiration, String organisme) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "INSERT INTO formation (pompier_id, libelle, date_obtention, date_expiration, organisme) VALUES (?,?,?,?,?)")) {
            stmt.setInt(1, pompierIdP);
            stmt.setString(2, libelle);
            stmt.setDate(3, Date.valueOf(dateObtention));
            stmt.setDate(4, (dateExpiration != null && !dateExpiration.isEmpty()) ? Date.valueOf(dateExpiration) : null);
            stmt.setString(5, organisme);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void supprimerFormation(Connection cnx, int id) {
        try (PreparedStatement stmt = cnx.prepareStatement("DELETE FROM formation WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static Formation getFormationById(Connection cnx, int id) {
        Formation f = null;
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT f.id, f.libelle, f.date_obtention, f.date_expiration, f.organisme, f.pompier_id " +
            "FROM formation f WHERE f.id = ?")) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                f = new Formation();
                f.setId(rs.getInt("id"));
                f.setLibelle(rs.getString("libelle"));
                java.sql.Date dObt = rs.getDate("date_obtention");
                if (dObt != null) f.setDateObtention(dObt.toLocalDate());
                java.sql.Date dExp = rs.getDate("date_expiration");
                if (dExp != null) f.setDateExpiration(dExp.toLocalDate());
                f.setOrganisme(rs.getString("organisme"));
                Pompier p = new Pompier(); p.setId(rs.getInt("pompier_id"));
                f.setUnPompier(p);
            }
        } catch (java.sql.SQLException e) { e.printStackTrace(); }
        return f;
    }

    public static void modifierFormation(Connection cnx, int id, int pompierIdP, String libelle,
            String dateObtention, String dateExpiration, String organisme) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "UPDATE formation SET pompier_id=?, libelle=?, date_obtention=?, date_expiration=?, organisme=? WHERE id=?")) {
            stmt.setInt(1, pompierIdP);
            stmt.setString(2, libelle);
            stmt.setDate(3, java.sql.Date.valueOf(dateObtention));
            stmt.setDate(4, dateExpiration != null && !dateExpiration.isEmpty() ? java.sql.Date.valueOf(dateExpiration) : null);
            stmt.setString(5, organisme);
            stmt.setInt(6, id);
            stmt.executeUpdate();
        } catch (java.sql.SQLException e) { e.printStackTrace(); }
    }

    private static Formation map(ResultSet rs) throws SQLException {
        Formation f = new Formation();
        f.setId(rs.getInt("id"));
        f.setLibelle(rs.getString("libelle"));
        Date dObt = rs.getDate("date_obtention");
        if (dObt != null) f.setDateObtention(dObt.toLocalDate());
        Date dExp = rs.getDate("date_expiration");
        if (dExp != null) f.setDateExpiration(dExp.toLocalDate());
        f.setOrganisme(rs.getString("organisme"));
        Pompier p = new Pompier();
        p.setId(rs.getInt("p_id"));
        p.setNom(rs.getString("nom"));
        p.setPrenom(rs.getString("prenom"));
        Caserne c = new Caserne(); c.setNom(rs.getString("c_nom")); p.setUneCaserne(c);
        Grade g = new Grade(); g.setLibelle(rs.getString("g_lib")); p.setUnGrade(g);
        f.setUnPompier(p);
        return f;
    }
}
