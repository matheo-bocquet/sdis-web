package model;
import java.time.LocalDate;

public class Formation {
    private int id;
    private Pompier unPompier;
    private String libelle;
    private LocalDate dateObtention;
    private LocalDate dateExpiration;
    private String organisme;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Pompier getUnPompier() { return unPompier; }
    public void setUnPompier(Pompier p) { this.unPompier = p; }
    public String getLibelle() { return libelle; }
    public void setLibelle(String l) { this.libelle = l; }
    public LocalDate getDateObtention() { return dateObtention; }
    public void setDateObtention(LocalDate d) { this.dateObtention = d; }
    public LocalDate getDateExpiration() { return dateExpiration; }
    public void setDateExpiration(LocalDate d) { this.dateExpiration = d; }
    public String getOrganisme() { return organisme; }
    public void setOrganisme(String o) { this.organisme = o; }

    public String getStatut() {
        if (dateExpiration == null) return "Permanent";
        LocalDate now = LocalDate.now();
        if (dateExpiration.isBefore(now)) return "Expiré";
        if (dateExpiration.isBefore(now.plusMonths(3))) return "Expire bientôt";
        return "Valide";
    }
}
