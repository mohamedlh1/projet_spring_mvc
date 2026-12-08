package tn.essat.restaurant.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.essat.restaurant.dao.MenuRepository;
import tn.essat.restaurant.dao.PlatRepository;
import tn.essat.restaurant.model.Menu;
import tn.essat.restaurant.model.Plat;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;

@Service
@Transactional(readOnly = true)
public class MenuService {

    private final MenuRepository menuRepository;
    private final PlatRepository platRepository;

    public MenuService(MenuRepository menuRepository, PlatRepository platRepository) {
        this.menuRepository = menuRepository;
        this.platRepository = platRepository;
    }

    public List<Menu> listerTous() {
        return menuRepository.findAllByOrderByIdDesc();
    }

    public List<Menu> listerActifs() {
        return menuRepository.findByActifTrueOrderByNomAsc();
    }

    public Menu trouverParId(Long id) {
        return menuRepository.findWithPlatsById(id)
                .orElseThrow(() -> new IllegalArgumentException("Menu introuvable avec l'id : " + id));
    }

    public long compterTous() {
        return menuRepository.count();
    }

    public long compterActifs() {
        return menuRepository.countByActifTrue();
    }

    @Transactional
    public Menu enregistrer(Menu formMenu, List<Long> platIds) {
        if (formMenu.getNom() == null || formMenu.getNom().trim().isEmpty()) {
            throw new IllegalArgumentException("Le nom du menu est obligatoire.");
        }
        if (formMenu.getPrix() != null && formMenu.getPrix() < 0) {
            throw new IllegalArgumentException("Le prix du menu ne peut pas être négatif.");
        }
        if (platIds == null || platIds.isEmpty()) {
            throw new IllegalArgumentException("Veuillez sélectionner au moins un plat pour ce menu.");
        }

        List<Long> idsUniques = new ArrayList<>(new LinkedHashSet<>(platIds));
        List<Plat> platsSelectionnes = platRepository.findAllById(idsUniques);
        if (platsSelectionnes.isEmpty()) {
            throw new IllegalArgumentException("Aucun plat valide n'a été trouvé.");
        }

        Menu menu;
        if (formMenu.getId() != null) {
            menu = trouverParId(formMenu.getId());
        } else {
            menu = new Menu();
        }

        menu.setNom(formMenu.getNom().trim());
        menu.setDescription(formMenu.getDescription() != null ? formMenu.getDescription().trim() : null);
        menu.setPrix(formMenu.getPrix());
        menu.setActif(formMenu.isActif());
        menu.setPlats(new ArrayList<>(platsSelectionnes));

        return menuRepository.save(menu);
    }

    @Transactional
    public Menu basculerActif(Long id) {
        Menu menu = trouverParId(id);
        menu.setActif(!menu.isActif());
        return menuRepository.save(menu);
    }

    @Transactional
    public void supprimer(Long id) {
        Menu menu = trouverParId(id);
        menu.getPlats().clear();
        menuRepository.delete(menu);
    }
}