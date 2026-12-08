package tn.essat.restaurant.service;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.essat.restaurant.dao.MenuRepository;
import tn.essat.restaurant.dao.PlatRepository;
import tn.essat.restaurant.model.Plat;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class PlatService {

    private final PlatRepository platRepository;
    private final MenuRepository menuRepository;

    public PlatService(PlatRepository platRepository, MenuRepository menuRepository) {
        this.platRepository = platRepository;
        this.menuRepository = menuRepository;
    }

    public List<Plat> listerTous() {
        return platRepository.findAll();
    }

    public List<Plat> listerDisponibles() {
        return platRepository.findByDisponibleTrue();
    }

    public Plat trouverParId(Long id) {
        return platRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Plat introuvable avec l'id : " + id));
    }

    public long compterTous() {
        return platRepository.count();
    }

    @Transactional
    public Plat enregistrer(Plat plat) {
        if (plat.getNom() == null || plat.getNom().trim().isEmpty()) {
            throw new IllegalArgumentException("Le nom du plat est obligatoire.");
        }
        if (plat.getPrix() < 0) {
            throw new IllegalArgumentException("Le prix du plat doit être positif.");
        }
        plat.setNom(plat.getNom().trim());
        return platRepository.save(plat);
    }

    @Transactional
    public void supprimer(Long id) {
        if (!platRepository.existsById(id)) {
            throw new IllegalArgumentException("Plat introuvable.");
        }
        if (menuRepository.existsByPlatsId(id)) {
            throw new IllegalStateException("Impossible : ce plat appartient encore à un ou plusieurs menus.");
        }
        try {
            platRepository.deleteById(id);
            platRepository.flush();
        } catch (DataIntegrityViolationException e) {
            throw new IllegalStateException("Impossible : ce plat figure dans des commandes.");
        }
    }
}