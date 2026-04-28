package database;

import java.sql.*;
import java.util.ArrayList;
import model.Materiel;
import model.Caserne;

public class DaoMateriel {

    public static ArrayList<Materiel> getLesMateriel(Connection cnx) {
        ArrayList<Materiel> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT m.id, m.libelle, m.categorie, m.quantite, m.quantite_min, " +
            "m.date_verification, m.date_peremption, c.id AS c_id, c.nom AS c_nom " +
            "FROM materiel m LEFT JOIN caserne c ON m.caserne_id = c.id " +
            "ORDER BY m.categorie, m.libelle")) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static void ajouterMateriel(Connection cnx, String caserneId, String libelle,
            String categorie, String quantite, String quantiteMin,
            String dateVerification, String datePeremption) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "INSERT INTO materiel (caserne_id, libelle, categorie, quantite, quantite_min, date_verification, date_peremption) VALUES (?,?,?,?,?,?,?)")) {
            stmt.setObject(1, caserneId != null && !caserneId.isEmpty() ? Integer.parseInt(caserneId) : null);
            stmt.setString(2, libelle);
            stmt.setString(3, categorie);
            stmt.setInt(4, Integer.parseInt(quantite));
            stmt.setInt(5, Integer.parseInt(quantiteMin));
            stmt.setDate(6, dateVerification != null && !dateVerification.isEmpty() ? Date.valueOf(dateVerification) : null);
            stmt.setDate(7, datePeremption  != null && !datePeremption.isEmpty()  ? Date.valueOf(datePeremption)  : null);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void supprimerMateriel(Connection cnx, int id) {
        try (PreparedStatement stmt = cnx.prepareStatement("DELETE FROM materiel WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void updateQuantite(Connection cnx, int id, int quantite) {
        try (PreparedStatement stmt = cnx.prepareStatement("UPDATE materiel SET quantite = ? WHERE id = ?")) {
            stmt.setInt(1, quantite);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static Materiel getMaterielById(Connection cnx, int id) {
        Materiel m = null;
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT m.id, m.libelle, m.categorie, m.quantite, m.quantite_min, " +
            "m.date_verification, m.date_peremption, m.caserne_id " +
            "FROM materiel m WHERE m.id = ?")) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                m = new Materiel();
                m.setId(rs.getInt("id"));
                m.setLibelle(rs.getString("libelle"));
                m.setCategorie(rs.getString("categorie"));
                m.setQuantite(rs.getInt("quantite"));
                m.setQuantiteMin(rs.getInt("quantite_min"));
                Date dv = rs.getDate("date_verification"); if (dv != null) m.setDateVerification(dv.toLocalDate());
                Date dp = rs.getDate("date_peremption");   if (dp != null) m.setDatePeremption(dp.toLocalDate());
                int cId = rs.getInt("caserne_id");
                if (!rs.wasNull()) { Caserne c = new Caserne(); c.setId(cId); m.setUneCaserne(c); }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return m;
    }

    public static void modifierMateriel(Connection cnx, int id, String caserneId, String libelle,
            String categorie, String quantite, String quantiteMin,
            String dateVerification, String datePeremption) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "UPDATE materiel SET caserne_id=?, libelle=?, categorie=?, quantite=?, quantite_min=?, " +
            "date_verification=?, date_peremption=? WHERE id=?")) {
            stmt.setObject(1, caserneId != null && !caserneId.isEmpty() ? Integer.parseInt(caserneId) : null);
            stmt.setString(2, libelle);
            stmt.setString(3, categorie);
            stmt.setInt(4, Integer.parseInt(quantite));
            stmt.setInt(5, Integer.parseInt(quantiteMin));
            stmt.setDate(6, dateVerification != null && !dateVerification.isEmpty() ? Date.valueOf(dateVerification) : null);
            stmt.setDate(7, datePeremption   != null && !datePeremption.isEmpty()   ? Date.valueOf(datePeremption)   : null);
            stmt.setInt(8, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    private static Materiel map(ResultSet rs) throws SQLException {
        Materiel m = new Materiel();
        m.setId(rs.getInt("id"));
        m.setLibelle(rs.getString("libelle"));
        m.setCategorie(rs.getString("categorie"));
        m.setQuantite(rs.getInt("quantite"));
        m.setQuantiteMin(rs.getInt("quantite_min"));
        Date dv = rs.getDate("date_verification"); if (dv != null) m.setDateVerification(dv.toLocalDate());
        Date dp = rs.getDate("date_peremption");   if (dp != null) m.setDatePeremption(dp.toLocalDate());
        int cId = rs.getInt("c_id");
        if (!rs.wasNull()) {
            Caserne c = new Caserne(); c.setId(cId); c.setNom(rs.getString("c_nom"));
            m.setUneCaserne(c);
        }
        return m;
    }
}
