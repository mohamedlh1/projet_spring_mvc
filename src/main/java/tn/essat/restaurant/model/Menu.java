package tn.essat.restaurant.model;

import jakarta.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
public class Menu {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String nom;

    @Column(length = 500)
    private String description;

    private Double prix;

    private boolean actif = true;

    @ManyToMany
    @JoinTable(
            name = "menu_plat",
            joinColumns = @JoinColumn(name = "menu_id"),
            inverseJoinColumns = @JoinColumn(name = "plat_id")
    )
    @OrderBy("categorie ASC, nom ASC")
    private List<Plat> plats = new ArrayList<>();

    public double getPrixTotalPlats() {
        return plats.stream()
                .mapToDouble(Plat::getPrix)
                .sum();
    }

    public double getPrixEffectif() {
        return (prix != null && prix > 0) ? prix : getPrixTotalPlats();
    }

    public double getEconomie() {
        double totalPlats = getPrixTotalPlats();
        return (prix != null && prix > 0 && prix < totalPlats) ? (totalPlats - prix) : 0.0;
    }

    public int getNombrePlats() {
        return plats != null ? plats.size() : 0;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Double getPrix() { return prix; }
    public void setPrix(Double prix) { this.prix = prix; }

    public boolean isActif() { return actif; }
    public void setActif(boolean actif) { this.actif = actif; }

    public List<Plat> getPlats() { return plats; }
    public void setPlats(List<Plat> plats) { this.plats = plats; }
}