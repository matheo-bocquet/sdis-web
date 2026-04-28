package model;
import java.time.LocalDate;

public class Materiel {
    private int id;
    private Caserne uneCaserne;
    private String libelle;
    private String categorie;
    private int quantite;
    private int quantiteMin;
    private LocalDate dateVerification;
    private LocalDate datePeremption;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Caserne getUneCaserne() { return uneCaserne; }
    public void setUneCaserne(Caserne c) { this.uneCaserne = c; }
    public String getLibelle() { return libelle; }
    public void setLibelle(String l) { this.libelle = l; }
    public String getCategorie() { return categorie; }
    public void setCategorie(String c) { this.categorie = c; }
    public int getQuantite() { return quantite; }
    public void setQuantite(int q) { this.quantite = q; }
    public int getQuantiteMin() { return quantiteMin; }
    public void setQuantiteMin(int q) { this.quantiteMin = q; }
    public LocalDate getDateVerification() { return dateVerification; }
    public void setDateVerification(LocalDate d) { this.dateVerification = d; }
    public LocalDate getDatePeremption() { return datePeremption; }
    public void setDatePeremption(LocalDate d) { this.datePeremption = d; }

    public boolean isStockBas() { return quantite < quantiteMin; }

    public String getAlertePeremption() {
        if (datePeremption == null) return null;
        LocalDate now = LocalDate.now();
        if (datePeremption.isBefore(now)) return "Périmé";
        if (datePeremption.isBefore(now.plusMonths(3))) return "Expire bientôt";
        return null;
    }
}
