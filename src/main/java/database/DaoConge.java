package database;

import java.sql.*;
import java.util.ArrayList;
import model.Conge;
import model.Pompier;
import model.Caserne;
import model.Grade;

public class DaoConge {

    public static ArrayList<Conge> getLesConges(Connection cnx) {
        ArrayList<Conge> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT cg.id, cg.date_debut, cg.date_fin, cg.type_conge, cg.statut, cg.motif, " +
            "p.id AS p_id, p.nom, p.prenom, c.nom AS c_nom, g.libelle AS g_lib " +
            "FROM conge cg JOIN pompier p ON cg.pompier_id = p.id " +
            "JOIN caserne c ON p.caserne_id = c.id JOIN grade g ON p.grade_id = g.id " +
            "ORDER BY cg.date_debut DESC")) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static void ajouterConge(Connection cnx, int pompierIdP, String dateDebut,
            String dateFin, String type, String statut, String motif) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "INSERT INTO conge (pompier_id, date_debut, date_fin, type_conge, statut, motif) VALUES (?,?,?,?,?,?)")) {
            stmt.setInt(1, pompierIdP);
            stmt.setDate(2, Date.valueOf(dateDebut));
            stmt.setDate(3, Date.valueOf(dateFin));
            stmt.setString(4, type);
            stmt.setString(5, statut);
            stmt.setString(6, motif != null && !motif.isEmpty() ? motif : null);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void supprimerConge(Connection cnx, int id) {
        try (PreparedStatement stmt = cnx.prepareStatement("DELETE FROM conge WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void changerStatut(Connection cnx, int id, String statut) {
        try (PreparedStatement stmt = cnx.prepareStatement("UPDATE conge SET statut = ? WHERE id = ?")) {
            stmt.setString(1, statut);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static Conge getCongeById(Connection cnx, int id) {
        Conge cg = null;
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT cg.id, cg.date_debut, cg.date_fin, cg.type_conge, cg.statut, cg.motif, cg.pompier_id " +
            "FROM conge cg WHERE cg.id = ?")) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                cg = new Conge();
                cg.setId(rs.getInt("id"));
                Date dd = rs.getDate("date_debut"); if (dd != null) cg.setDateDebut(dd.toLocalDate());
                Date df = rs.getDate("date_fin"); if (df != null) cg.setDateFin(df.toLocalDate());
                cg.setTypeConge(rs.getString("type_conge"));
                cg.setStatut(rs.getString("statut"));
                cg.setMotif(rs.getString("motif"));
                Pompier p = new Pompier(); p.setId(rs.getInt("pompier_id"));
                cg.setUnPompier(p);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return cg;
    }

    public static void modifierConge(Connection cnx, int id, int pompierIdP, String dateDebut,
            String dateFin, String type, String statut, String motif) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "UPDATE conge SET pompier_id=?, date_debut=?, date_fin=?, type_conge=?, statut=?, motif=? WHERE id=?")) {
            stmt.setInt(1, pompierIdP);
            stmt.setDate(2, Date.valueOf(dateDebut));
            stmt.setDate(3, Date.valueOf(dateFin));
            stmt.setString(4, type);
            stmt.setString(5, statut);
            stmt.setString(6, motif != null && !motif.isEmpty() ? motif : null);
            stmt.setInt(7, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    private static Conge map(ResultSet rs) throws SQLException {
        Conge cg = new Conge();
        cg.setId(rs.getInt("id"));
        Date dd = rs.getDate("date_debut"); if (dd != null) cg.setDateDebut(dd.toLocalDate());
        Date df = rs.getDate("date_fin");   if (df != null) cg.setDateFin(df.toLocalDate());
        cg.setTypeConge(rs.getString("type_conge"));
        cg.setStatut(rs.getString("statut"));
        cg.setMotif(rs.getString("motif"));
        Pompier p = new Pompier();
        p.setId(rs.getInt("p_id")); p.setNom(rs.getString("nom")); p.setPrenom(rs.getString("prenom"));
        Caserne c = new Caserne(); c.setNom(rs.getString("c_nom")); p.setUneCaserne(c);
        Grade g = new Grade(); g.setLibelle(rs.getString("g_lib")); p.setUnGrade(g);
        cg.setUnPompier(p);
        return cg;
    }
}
