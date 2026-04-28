/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package database;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.Intervention;
import model.Pompier;
import model.Vehicule;

/**
 *
 * @author zakina
 */
public class DaoIntervention {
    
    Connection cnx;
    static PreparedStatement requeteSql = null;
    static ResultSet resultatRequete = null;
    
    public static ArrayList<Intervention> getLesInterventions(Connection cnx){
        
        ArrayList<Intervention> lesInterventions = new ArrayList<Intervention>();
        try{
            requeteSql = cnx.prepareStatement("SELECT intervention.id AS i_id, intervention.lieu AS i_lieu, intervention.date AS i_date, intervention.heureAppel AS i_heureAppel, intervention.heureArrivee AS i_heureArrivee, intervention.duree AS i_duree "
                                            + "FROM intervention");
            resultatRequete = requeteSql.executeQuery();
            
            while (resultatRequete.next()){
                
                Intervention i = new Intervention();
                i.setId(resultatRequete.getInt("i_id"));
                i.setLieu(resultatRequete.getString("i_lieu"));
                 
                Date datee = resultatRequete.getDate("i_date");
                i.setDate(datee.toLocalDate());
                    
                i.setHeureAppel(resultatRequete.getString("i_heureAppel"));
                i.setHeureArrivee(resultatRequete.getString("i_heureArrivee"));
                i.setDuree(resultatRequete.getString("i_duree"));
                    
                
                lesInterventions.add(i);
            }
           
        }
        catch (SQLException e){
            e.printStackTrace();
            System.out.println("La requête de getLesInterventions a généré une erreur");
        }
        return lesInterventions;
    }
    
    public static Intervention getInterventionById(Connection cnx, int idIntervention){
        
        Intervention i = null ;
        try{
            requeteSql = cnx.prepareStatement("SELECT intervention.id AS i_id, intervention.lieu AS i_lieu, intervention.date AS i_date, intervention.heureAppel AS i_heureAppel, intervention.heureArrivee AS i_heureArrivee, intervention.duree AS i_duree, pompier.id AS p_id, pompier.nom AS p_nom, pompier.prenom AS p_prenom "
                                                + "FROM intervention "
                                                + "INNER JOIN pompier_intervention "
                                                + "ON intervention.id = pompier_intervention.intervention_id "
                                                + "INNER JOIN pompier "
                                                + "ON pompier.id = pompier_intervention.pompier_id "
                                                + "where intervention.id= ? ");
            requeteSql.setInt(1, idIntervention);
            resultatRequete = requeteSql.executeQuery();
            
            while (resultatRequete.next()){
                
                i = new Intervention();
                i.setId(resultatRequete.getInt("i_id"));
                i.setLieu(resultatRequete.getString("i_lieu"));
                 
                Date datee = resultatRequete.getDate("i_date");
                i.setDate(datee.toLocalDate());
                    
                i.setHeureAppel(resultatRequete.getString("i_heureAppel"));
                i.setHeureArrivee(resultatRequete.getString("i_heureArrivee"));
                i.setDuree(resultatRequete.getString("i_duree"));
                 
             
            }
           
        }
        catch (SQLException e){
            e.printStackTrace();
            System.out.println("La requête de getFonctionById  a généré une erreur");
        }
        return i ;
    }
    
    public static ArrayList<Pompier> getLesPompiersByIntervention(Connection cnx, int idIntervention){
        
        ArrayList<Pompier> lesPompiers = new ArrayList<Pompier>();
        Pompier p = null;
        
        try{
            requeteSql = cnx.prepareStatement ("SELECT pompier.id AS p_id, pompier.nom AS p_nom, pompier.prenom AS p_prenom FROM pompier INNER JOIN pompier_intervention ON pompier.id = pompier_intervention.pompier_id WHERE pompier_intervention.intervention_id = ?;");
            requeteSql.setInt(1, idIntervention);
            resultatRequete = requeteSql.executeQuery();
        
        while (resultatRequete.next()){
            
            p = new Pompier();
            p.setId(resultatRequete.getInt("p_id"));
            p.setNom(resultatRequete.getString("p_nom"));
            p.setPrenom(resultatRequete.getString("p_prenom"));
            
            lesPompiers.add(p);
            }
        }
        
        
        catch (SQLException e){
            e.printStackTrace();
            System.out.println("La requête de getFonctionById  a généré une erreur");
        }
        return lesPompiers;
    }
    
    public static ArrayList<Vehicule> getLesVehiculesByIntervention(Connection cnx, int idIntervention) {
    ArrayList<Vehicule> lesVehicules = new ArrayList<>();
    
    try {
        PreparedStatement requeteSql = cnx.prepareStatement("SELECT vehicule.id AS v_id, vehicule.immat AS v_immat "
                + "FROM vehicule "
                + "INNER JOIN intervention_vehicule ON vehicule.id = intervention_vehicule.vehicule_id "
                + "WHERE intervention_vehicule.intervention_id = ?");
        requeteSql.setInt(1, idIntervention);
        ResultSet resultatRequete = requeteSql.executeQuery();

        while (resultatRequete.next()) {
            Vehicule vehicule = new Vehicule();
            vehicule.setId(resultatRequete.getInt("v_id"));
            vehicule.setImmat(resultatRequete.getString("v_immat"));

            lesVehicules.add(vehicule);
        }
    } catch (SQLException e) {
        e.printStackTrace();
        System.out.println("La requête de getLesVehiculesByIntervention a généré une erreur");
    }

    return lesVehicules;
    }

    public static void modifierIntervention(java.sql.Connection cnx, int id, String lieu, String date,
            String heureAppel, String heureArrivee, String duree, String situationId) {
        try (java.sql.PreparedStatement stmt = cnx.prepareStatement(
            "UPDATE intervention SET lieu=?, date=?, heureAppel=?, heureArrivee=?, duree=?, situation_id=? WHERE id=?")) {
            stmt.setString(1, lieu);
            stmt.setDate(2, java.sql.Date.valueOf(date));
            stmt.setString(3, heureAppel);
            stmt.setString(4, heureArrivee);
            stmt.setString(5, duree);
            stmt.setObject(6, situationId != null && !situationId.isEmpty() ? Integer.parseInt(situationId) : null);
            stmt.setInt(7, id);
            stmt.executeUpdate();
        } catch (java.sql.SQLException e) { e.printStackTrace(); }
    }

    public static void ajouterIntervention(java.sql.Connection cnx, String lieu, String date,
            String heureAppel, String heureArrivee, String duree, String situationId) {
        try (java.sql.PreparedStatement stmt = cnx.prepareStatement(
            "INSERT INTO intervention (lieu, date, heureAppel, heureArrivee, duree, situation_id) VALUES (?,?,?,?,?,?)")) {
            stmt.setString(1, lieu);
            stmt.setDate(2, java.sql.Date.valueOf(date));
            stmt.setString(3, heureAppel);
            stmt.setString(4, heureArrivee);
            stmt.setString(5, duree);
            stmt.setObject(6, situationId != null && !situationId.isEmpty() ? Integer.parseInt(situationId) : null);
            stmt.executeUpdate();
        } catch (java.sql.SQLException e) { e.printStackTrace(); }
    }

    public static void supprimerIntervention(java.sql.Connection cnx, int id) {
        try (java.sql.PreparedStatement stmt = cnx.prepareStatement("DELETE FROM intervention WHERE id = ?")) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (java.sql.SQLException e) { e.printStackTrace(); }
    }
}
