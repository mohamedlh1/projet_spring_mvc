package tn.essat.restaurant.model;

import jakarta.persistence.*;

@Entity
public class LigneCommande {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    @JoinColumn(name = "commande_id")
    private Commande commande;

    @ManyToOne(optional = true)
    @JoinColumn(name = "plat_id", nullable = true)
    private Plat plat;

    @ManyToOne(optional = true)
    @JoinColumn(name = "menu_id", nullable = true)
    private Menu menu;

    private int quantite;

    private double prixUnitaire;

    public LigneCommande() {}

    public LigneCommande(Plat plat, int quantite) {
        this.plat = plat;
        this.quantite = quantite;
        this.prixUnitaire = plat.getPrix();
    }

    public LigneCommande(Menu menu, int quantite) {
        this.menu = menu;
        this.quantite = quantite;
        this.prixUnitaire = menu.getPrixEffectif();
    }

    public boolean isTypeMenu() {
        return menu != null;
    }

    public String getLibelle() {
        if (menu != null) return menu.getNom();
        if (plat != null) return plat.getNom();
        return "";
    }

    public String getCategorieOuType() {
        if (menu != null) return "Menu composé";
        if (plat != null && plat.getCategorie() != null) return plat.getCategorie();
        return "Plat";
    }

    public double getSousTotal() {
        return prixUnitaire * quantite;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Commande getCommande() { return commande; }
    public void setCommande(Commande commande) { this.commande = commande; }

    public Plat getPlat() { return plat; }
    public void setPlat(Plat plat) { this.plat = plat; }

    public Menu getMenu() { return menu; }
    public void setMenu(Menu menu) { this.menu = menu; }

    public int getQuantite() { return quantite; }
    public void setQuantite(int quantite) { this.quantite = quantite; }

    public double getPrixUnitaire() { return prixUnitaire; }
    public void setPrixUnitaire(double prixUnitaire) { this.prixUnitaire = prixUnitaire; }
}