package tn.essat.restaurant.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.essat.restaurant.dao.*;
import tn.essat.restaurant.model.*;

import java.time.LocalDate;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
@Transactional(readOnly = true)
public class CommandeService {

    private final CommandeRepository commandeRepository;
    private final ClientRepository clientRepository;
    private final PlatRepository platRepository;
    private final MenuRepository menuRepository;

    public CommandeService(CommandeRepository commandeRepository,
                           ClientRepository clientRepository,
                           PlatRepository platRepository,
                           MenuRepository menuRepository) {
        this.commandeRepository = commandeRepository;
        this.clientRepository = clientRepository;
        this.platRepository = platRepository;
        this.menuRepository = menuRepository;
    }

    public Page<Commande> rechercherCommandes(String searchClient,
                                              LocalDate dateDebut,
                                              LocalDate dateFin,
                                              StatutCommande statut,
                                              int page,
                                              int size) {
        if (dateDebut != null && dateFin != null && dateDebut.isAfter(dateFin)) {
            throw new IllegalArgumentException("La date de début doit être antérieure ou égale à la date de fin.");
        }

        int safePage = Math.max(page, 0);
        int safeSize = Math.min(Math.max(size, 1), 50);

        Pageable pageable = PageRequest.of(safePage, safeSize, Sort.by(Sort.Direction.DESC, "dateCommande"));
        Specification<Commande> spec = CommandeSpecification.filtrer(searchClient, dateDebut, dateFin, statut);

        Page<Commande> result = commandeRepository.findAll(spec, pageable);

        result.getContent().forEach(c -> c.getLignes().size());

        return result;
    }

    public Commande trouverParId(Long id) {
        return commandeRepository.findWithDetailsById(id)
                .orElseThrow(() -> new IllegalArgumentException("Commande introuvable avec l'id : " + id));
    }

    public List<Client> listerClients() {
        return clientRepository.findAll();
    }

    public List<Plat> listerPlatsDisponibles() {
        return platRepository.findByDisponibleTrue();
    }

    public List<Menu> listerMenusActifs() {
        return menuRepository.findByActifTrueOrderByNomAsc();
    }

    public long compterParStatut(StatutCommande statut) {
        return commandeRepository.countByStatut(statut);
    }

    public List<Commande> listerDernieresCommandes() {
        return commandeRepository.findTop5ByOrderByDateCommandeDesc();
    }

    @Transactional
    public Commande passerCommande(Long clientId,
                                   List<String> itemTypes,
                                   List<Long> itemIds,
                                   List<Integer> quantites) {
        if (itemTypes == null || itemIds == null || quantites == null
                || itemIds.isEmpty()
                || itemTypes.size() != itemIds.size()
                || itemIds.size() != quantites.size()) {
            throw new IllegalArgumentException("Veuillez sélectionner au moins un plat ou un menu avec une quantité valide.");
        }

        Client client = clientRepository.findById(clientId)
                .orElseThrow(() -> new IllegalArgumentException("Client introuvable."));

        Map<String, Integer> quantitesParArticle = new LinkedHashMap<>();
        for (int i = 0; i < itemIds.size(); i++) {
            String type = itemTypes.get(i) != null ? itemTypes.get(i).trim().toUpperCase() : "";
            Long id = itemIds.get(i);
            Integer qte = quantites.get(i);

            if ((!"PLAT".equals(type) && !"MENU".equals(type)) || id == null || qte == null || qte <= 0) {
                throw new IllegalArgumentException("Chaque ligne doit contenir un plat ou un menu valide avec une quantité > 0.");
            }
            quantitesParArticle.merge(type + ":" + id, qte, Integer::sum);
        }

        Commande commande = new Commande();
        commande.setClient(client);

        for (Map.Entry<String, Integer> entry : quantitesParArticle.entrySet()) {
            String[] parts = entry.getKey().split(":");
            String type = parts[0];
            Long articleId = Long.parseLong(parts[1]);
            int quantite = entry.getValue();

            if ("MENU".equals(type)) {
                Menu menu = menuRepository.findWithPlatsById(articleId)
                        .orElseThrow(() -> new IllegalArgumentException("Menu introuvable : " + articleId));
                if (!menu.isActif()) {
                    throw new IllegalStateException("Le menu '" + menu.getNom() + "' n'est plus actif.");
                }
                commande.ajouterLigne(new LigneCommande(menu, quantite));
            } else {
                Plat plat = platRepository.findById(articleId)
                        .orElseThrow(() -> new IllegalArgumentException("Plat introuvable : " + articleId));
                if (!plat.isDisponible()) {
                    throw new IllegalStateException("Le plat '" + plat.getNom() + "' n'est plus disponible.");
                }
                commande.ajouterLigne(new LigneCommande(plat, quantite));
            }
        }

        return commandeRepository.save(commande);
    }
    @Transactional
    public void changerStatut(Long id, StatutCommande nouveauStatut) {
        Commande commande = commandeRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Commande introuvable."));
        commande.setStatut(nouveauStatut);
        commandeRepository.save(commande);
    }

    @Transactional
    public void supprimerCommande(Long id) {
        if (!commandeRepository.existsById(id)) {
            throw new IllegalArgumentException("Commande introuvable.");
        }
        commandeRepository.deleteById(id);
    }
}