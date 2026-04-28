package database;

import java.sql.*;
import java.util.ArrayList;
import model.Garde;
import model.Pompier;
import model.Caserne;
import model.Grade;

public class DaoGarde {

    public static ArrayList<Garde> getLesGardes(Connection cnx) {
        ArrayList<Garde> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT gd.id, gd.date_debut, gd.date_fin, gd.type_garde, gd.note, " +
            "p.id AS p_id, p.nom, p.prenom, c.nom AS c_nom, g.libelle AS g_lib " +
            "FROM garde gd JOIN pompier p ON gd.pompier_id = p.id " +
            "JOIN caserne c ON p.caserne_id = c.id JOIN grade g ON p.grade_id = g.id " +
            "ORDER BY gd.date_debut ASC")) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static ArrayList<Garde> getGardesASemaine(Connection cnx) {
        ArrayList<Garde> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT gd.id, gd.date_debut, gd.date_fin, gd.type_garde, gd.note, " +
            "p.id AS p_id, p.nom, p.prenom, c.nom AS c_nom, g.libelle AS g_lib " +
            "FROM garde gd JOIN pompier p ON gd.pompier_id = p.id " +
            "JOIN caserne c ON p.caserne_id = c.id JOIN grade g ON p.grade_id = g.id " +
            "WHERE gd.date_debut >= CURDATE() AND gd.date_debut < DATE_ADD(CURDATE(), INTERVAL 7 DAY) " +
            "ORDER BY gd.date_debut ASC")) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static void ajouterGarde(Connection cnx, int pompierIdP, String dateDebut,
            String dateFin, String type, String note) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "INSERT INTO garde (pompier_id, date_debut, date_fin, type_garde, note) VALUES (?,?,?,?,?)")) {
            stmt.setInt(1, pompierIdP);
            stmt.setTimestamp(2, Timestamp.valueOf(dateDebut.replace("T", " ") + ":00"));
            stmt.setTimestamp(3, Timestamp.valueOf(dateFin.replace("T", " ") + ":00"));
            stmt.setString(4, type);
            stmt.setString(5, note != null && !note.isEmpty() ? note : null);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void supprimerGarde(Connection cnx, int id) {
        try (PreparedStatement stmt = cnx.prepareStatement("DELETE FROM garde WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static Garde getGardeById(Connection cnx, int id) {
        Garde gd = null;
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT gd.id, gd.date_debut, gd.date_fin, gd.type_garde, gd.note, gd.pompier_id " +
            "FROM garde gd WHERE gd.id = ?")) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                gd = new Garde();
                gd.setId(rs.getInt("id"));
                Timestamp dd = rs.getTimestamp("date_debut"); if (dd != null) gd.setDateDebut(dd.toLocalDateTime());
                Timestamp df = rs.getTimestamp("date_fin");   if (df != null) gd.setDateFin(df.toLocalDateTime());
                gd.setTypeGarde(rs.getString("type_garde"));
                gd.setNote(rs.getString("note"));
                Pompier p = new Pompier(); p.setId(rs.getInt("pompier_id"));
                gd.setUnPompier(p);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return gd;
    }

    public static void modifierGarde(Connection cnx, int id, int pompierIdP, String dateDebut,
            String dateFin, String type, String note) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "UPDATE garde SET pompier_id=?, date_debut=?, date_fin=?, type_garde=?, note=? WHERE id=?")) {
            stmt.setInt(1, pompierIdP);
            stmt.setTimestamp(2, Timestamp.valueOf(dateDebut.replace("T", " ") + ":00"));
            stmt.setTimestamp(3, Timestamp.valueOf(dateFin.replace("T", " ") + ":00"));
            stmt.setString(4, type);
            stmt.setString(5, note != null && !note.isEmpty() ? note : null);
            stmt.setInt(6, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    private static Garde map(ResultSet rs) throws SQLException {
        Garde gd = new Garde();
        gd.setId(rs.getInt("id"));
        Timestamp dd = rs.getTimestamp("date_debut"); if (dd != null) gd.setDateDebut(dd.toLocalDateTime());
        Timestamp df = rs.getTimestamp("date_fin");   if (df != null) gd.setDateFin(df.toLocalDateTime());
        gd.setTypeGarde(rs.getString("type_garde"));
        gd.setNote(rs.getString("note"));
        Pompier p = new Pompier();
        p.setId(rs.getInt("p_id")); p.setNom(rs.getString("nom")); p.setPrenom(rs.getString("prenom"));
        Caserne c = new Caserne(); c.setNom(rs.getString("c_nom")); p.setUneCaserne(c);
        Grade g = new Grade(); g.setLibelle(rs.getString("g_lib")); p.setUnGrade(g);
        gd.setUnPompier(p);
        return gd;
    }
}
