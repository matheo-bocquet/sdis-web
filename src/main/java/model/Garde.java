package model;
import java.time.LocalDateTime;

public class Garde {
    private int id;
    private Pompier unPompier;
    private LocalDateTime dateDebut;
    private LocalDateTime dateFin;
    private String typeGarde;
    private String note;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Pompier getUnPompier() { return unPompier; }
    public void setUnPompier(Pompier p) { this.unPompier = p; }
    public LocalDateTime getDateDebut() { return dateDebut; }
    public void setDateDebut(LocalDateTime d) { this.dateDebut = d; }
    public LocalDateTime getDateFin() { return dateFin; }
    public void setDateFin(LocalDateTime d) { this.dateFin = d; }
    public String getTypeGarde() { return typeGarde; }
    public void setTypeGarde(String t) { this.typeGarde = t; }
    public String getNote() { return note; }
    public void setNote(String n) { this.note = n; }
}
