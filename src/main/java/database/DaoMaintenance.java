package database;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import model.Maintenance;
import model.Vehicule;
import model.TypeVehicule;

public class DaoMaintenance {

    public static ArrayList<Maintenance> getLesMaintenances(Connection cnx) {
        ArrayList<Maintenance> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT m.id, m.date_maintenance, m.type_maintenance, m.description, m.kilometrage, " +
            "m.cout, m.garage, m.prochain_entretien, v.id AS v_id, v.immat, t.nom AS t_nom " +
            "FROM maintenance m JOIN vehicule v ON m.vehicule_id = v.id " +
            "JOIN type_vehicule t ON v.type_vehicule_id = t.id " +
            "ORDER BY m.date_maintenance DESC")) {
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static ArrayList<Maintenance> getMaintenancesByVehicule(Connection cnx, int vehiculeId) {
        ArrayList<Maintenance> list = new ArrayList<>();
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT m.id, m.date_maintenance, m.type_maintenance, m.description, m.kilometrage, " +
            "m.cout, m.garage, m.prochain_entretien, v.id AS v_id, v.immat, t.nom AS t_nom " +
            "FROM maintenance m JOIN vehicule v ON m.vehicule_id = v.id " +
            "JOIN type_vehicule t ON v.type_vehicule_id = t.id " +
            "WHERE m.vehicule_id = ? ORDER BY m.date_maintenance DESC")) {
            stmt.setInt(1, vehiculeId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public static void ajouterMaintenance(Connection cnx, int vehiculeId, String date,
            String type, String description, String km, String cout, String garage, String prochainEntretien) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "INSERT INTO maintenance (vehicule_id, date_maintenance, type_maintenance, description, kilometrage, cout, garage, prochain_entretien) VALUES (?,?,?,?,?,?,?,?)")) {
            stmt.setInt(1, vehiculeId);
            stmt.setDate(2, Date.valueOf(date));
            stmt.setString(3, type);
            stmt.setString(4, description != null && !description.isEmpty() ? description : null);
            stmt.setObject(5, km != null && !km.isEmpty() ? Integer.parseInt(km) : null);
            stmt.setObject(6, cout != null && !cout.isEmpty() ? new BigDecimal(cout) : null);
            stmt.setString(7, garage != null && !garage.isEmpty() ? garage : null);
            stmt.setDate(8, prochainEntretien != null && !prochainEntretien.isEmpty() ? Date.valueOf(prochainEntretien) : null);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static void supprimerMaintenance(Connection cnx, int id) {
        try (PreparedStatement stmt = cnx.prepareStatement("DELETE FROM maintenance WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public static Maintenance getMaintenanceById(Connection cnx, int id) {
        Maintenance m = null;
        try (PreparedStatement stmt = cnx.prepareStatement(
            "SELECT m.id, m.date_maintenance, m.type_maintenance, m.description, m.kilometrage, " +
            "m.cout, m.garage, m.prochain_entretien, m.vehicule_id " +
            "FROM maintenance m WHERE m.id = ?")) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                m = new Maintenance();
                m.setId(rs.getInt("id"));
                Date dm = rs.getDate("date_maintenance"); if (dm != null) m.setDateMaintenance(dm.toLocalDate());
                m.setTypeMaintenance(rs.getString("type_maintenance"));
                m.setDescription(rs.getString("description"));
                int km = rs.getInt("kilometrage"); if (!rs.wasNull()) m.setKilometrage(km);
                BigDecimal cout = rs.getBigDecimal("cout"); if (cout != null) m.setCout(cout);
                m.setGarage(rs.getString("garage"));
                Date pe = rs.getDate("prochain_entretien"); if (pe != null) m.setProchainEntretien(pe.toLocalDate());
                Vehicule v = new Vehicule(); v.setId(rs.getInt("vehicule_id"));
                m.setUnVehicule(v);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return m;
    }

    public static void modifierMaintenance(Connection cnx, int id, int vehiculeId, String date,
            String type, String description, String km, String cout, String garage, String prochainEntretien) {
        try (PreparedStatement stmt = cnx.prepareStatement(
            "UPDATE maintenance SET vehicule_id=?, date_maintenance=?, type_maintenance=?, description=?, " +
            "kilometrage=?, cout=?, garage=?, prochain_entretien=? WHERE id=?")) {
            stmt.setInt(1, vehiculeId);
            stmt.setDate(2, Date.valueOf(date));
            stmt.setString(3, type);
            stmt.setString(4, description != null && !description.isEmpty() ? description : null);
            stmt.setObject(5, km != null && !km.isEmpty() ? Integer.parseInt(km) : null);
            stmt.setObject(6, cout != null && !cout.isEmpty() ? new BigDecimal(cout) : null);
            stmt.setString(7, garage != null && !garage.isEmpty() ? garage : null);
            stmt.setDate(8, prochainEntretien != null && !prochainEntretien.isEmpty() ? Date.valueOf(prochainEntretien) : null);
            stmt.setInt(9, id);
            stmt.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    private static Maintenance map(ResultSet rs) throws SQLException {
        Maintenance m = new Maintenance();
        m.setId(rs.getInt("id"));
        Date dm = rs.getDate("date_maintenance"); if (dm != null) m.setDateMaintenance(dm.toLocalDate());
        m.setTypeMaintenance(rs.getString("type_maintenance"));
        m.setDescription(rs.getString("description"));
        int km = rs.getInt("kilometrage"); if (!rs.wasNull()) m.setKilometrage(km);
        BigDecimal cout = rs.getBigDecimal("cout"); if (cout != null) m.setCout(cout);
        m.setGarage(rs.getString("garage"));
        Date pe = rs.getDate("prochain_entretien"); if (pe != null) m.setProchainEntretien(pe.toLocalDate());
        Vehicule v = new Vehicule(); v.setId(rs.getInt("v_id")); v.setImmat(rs.getString("immat"));
        TypeVehicule t = new TypeVehicule(); t.setNom(rs.getString("t_nom")); v.setTypeVehicule(t);
        m.setUnVehicule(v);
        return m;
    }
}
