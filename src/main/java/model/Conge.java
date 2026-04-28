package model;
import java.time.LocalDate;

public class Conge {
    private int id;
    private Pompier unPompier;
    private LocalDate dateDebut;
    private LocalDate dateFin;
    private String typeConge;
    private String statut;
    private String motif;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Pompier getUnPompier() { return unPompier; }
    public void setUnPompier(Pompier p) { this.unPompier = p; }
    public LocalDate getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDate d) { this.dateDebut = d; }
    public LocalDate getDateFin() { return dateFin; }
    public void setDateFin(LocalDate d) { this.dateFin = d; }
    public String getTypeConge() { return typeConge; }
    public void setTypeConge(String t) { this.typeConge = t; }
    public String getStatut() { return statut; }
    public void setStatut(String s) { this.statut = s; }
    public String getMotif() { return motif; }
    public void setMotif(String m) { this.motif = m; }

    public long getDureeJours() {
        if (dateDebut == null || dateFin == null) return 0;
        return dateDebut.until(dateFin, java.time.temporal.ChronoUnit.DAYS) + 1;
    }
}
