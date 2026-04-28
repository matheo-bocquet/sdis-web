package model;
import java.math.BigDecimal;
import java.time.LocalDate;

public class Maintenance {
    private int id;
    private Vehicule unVehicule;
    private LocalDate dateMaintenance;
    private String typeMaintenance;
    private String description;
    private Integer kilometrage;
    private BigDecimal cout;
    private String garage;
    private LocalDate prochainEntretien;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Vehicule getUnVehicule() { return unVehicule; }
    public void setUnVehicule(Vehicule v) { this.unVehicule = v; }
    public LocalDate getDateMaintenance() { return dateMaintenance; }
    public void setDateMaintenance(LocalDate d) { this.dateMaintenance = d; }
    public String getTypeMaintenance() { return typeMaintenance; }
    public void setTypeMaintenance(String t) { this.typeMaintenance = t; }
    public String getDescription() { return description; }
    public void setDescription(String d) { this.description = d; }
    public Integer getKilometrage() { return kilometrage; }
    public void setKilometrage(Integer k) { this.kilometrage = k; }
    public BigDecimal getCout() { return cout; }
    public void setCout(BigDecimal c) { this.cout = c; }
    public String getGarage() { return garage; }
    public void setGarage(String g) { this.garage = g; }
    public LocalDate getProchainEntretien() { return prochainEntretien; }
    public void setProchainEntretien(LocalDate d) { this.prochainEntretien = d; }

    public String getAlerte() {
        if (prochainEntretien == null) return null;
        LocalDate now = LocalDate.now();
        if (prochainEntretien.isBefore(now)) return "Dépassé";
        if (prochainEntretien.isBefore(now.plusMonths(1))) return "Urgent";
        if (prochainEntretien.isBefore(now.plusMonths(3))) return "Bientôt";
        return null;
    }
}
