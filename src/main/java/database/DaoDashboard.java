package database;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.LinkedHashMap;
import java.util.Map;

public class DaoDashboard {

    public static int compterPompiers(Connection cnx) {
        return compter(cnx, "SELECT COUNT(*) FROM pompier");
    }

    public static int compterCasernes(Connection cnx) {
        return compter(cnx, "SELECT COUNT(*) FROM caserne");
    }

    public static int compterInterventions(Connection cnx) {
        return compter(cnx, "SELECT COUNT(*) FROM intervention");
    }

    public static int compterVehicules(Connection cnx) {
        return compter(cnx, "SELECT COUNT(*) FROM vehicule");
    }

    public static int compterInterventionsDuMois(Connection cnx) {
        try (PreparedStatement stmt = cnx.prepareStatement(
                "SELECT COUNT(*) FROM intervention WHERE MONTH(date) = MONTH(CURDATE()) AND YEAR(date) = YEAR(CURDATE())")) {
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public static Map<String, Integer> interventionsParMois(Connection cnx) {
        Map<String, Integer> result = new LinkedHashMap<>();
        String[] mois = {"Jan","Fév","Mar","Avr","Mai","Juin","Juil","Aoû","Sep","Oct","Nov","Déc"};
        try (PreparedStatement stmt = cnx.prepareStatement(
                "SELECT MONTH(date) AS m, COUNT(*) AS nb FROM intervention " +
                "WHERE date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH) " +
                "GROUP BY MONTH(date) ORDER BY MONTH(date)")) {
            ResultSet rs = stmt.executeQuery();
            // init à 0
            for (String m : mois) result.put(m, 0);
            while (rs.next()) {
                int idx = rs.getInt("m") - 1;
                result.put(mois[idx], rs.getInt("nb"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    private static int compter(Connection cnx, String sql) {
        try (PreparedStatement stmt = cnx.prepareStatement(sql)) {
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
