package tn.essat.restaurant.controller;

import org.springframework.data.domain.Page;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import tn.essat.restaurant.model.Commande;
import tn.essat.restaurant.model.StatutCommande;
import tn.essat.restaurant.service.CommandeService;

import java.time.LocalDate;
import java.util.List;

@Controller
@RequestMapping("/commandes")
public class CommandeController {

    private final CommandeService commandeService;

    public CommandeController(CommandeService commandeService) {
        this.commandeService = commandeService;
    }

    @ModelAttribute("active")
    String active() {
        return "commandes";
    }

    @GetMapping
    public String liste(
            @RequestParam(required = false) String search,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dateDebut,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dateFin,
            @RequestParam(required = false) StatutCommande statut,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            Model m) {

        try {
            Page<Commande> commandesPage = commandeService.rechercherCommandes(
                    search, dateDebut, dateFin, statut, page, size
            );
            m.addAttribute("commandesPage", commandesPage);
            m.addAttribute("commandes", commandesPage.getContent());
        } catch (IllegalArgumentException e) {
            m.addAttribute("erreur", e.getMessage());
            m.addAttribute("commandesPage", Page.empty());
            m.addAttribute("commandes", List.of());
        }

        m.addAttribute("statuts", StatutCommande.values());
        m.addAttribute("search", search);
        m.addAttribute("dateDebut", dateDebut);
        m.addAttribute("dateFin", dateFin);
        m.addAttribute("filtre", statut);
        m.addAttribute("size", size);
        return "commandes/list";
    }

    @GetMapping("/nouvelle")
    public String nouvelle(@RequestParam(required = false) Long platId,
                           @RequestParam(required = false) Long menuId,
                           Model m) {
        m.addAttribute("clients", commandeService.listerClients());
        m.addAttribute("plats", commandeService.listerPlatsDisponibles());
        m.addAttribute("menus", commandeService.listerMenusActifs());
        m.addAttribute("platId", platId);
        m.addAttribute("menuId", menuId);
        return "commandes/form";
    }

    @PostMapping("/enregistrer")
    public String enregistrer(
            @RequestParam Long clientId,
            @RequestParam("itemTypes") List<String> itemTypes,
            @RequestParam("itemIds") List<Long> itemIds,
            @RequestParam("quantites") List<Integer> quantites,
            RedirectAttributes ra) {
        try {
            commandeService.passerCommande(clientId, itemTypes, itemIds, quantites);
            ra.addFlashAttribute("succes", "Commande passée avec succès.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return "redirect:/commandes/nouvelle";
        }
        return "redirect:/commandes";
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model m, RedirectAttributes ra) {
        try {
            m.addAttribute("commande", commandeService.trouverParId(id));
            m.addAttribute("statuts", StatutCommande.values());
            return "commandes/detail";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return "redirect:/commandes";
        }
    }

    @PostMapping("/{id}/statut")
    public String statut(@PathVariable Long id, @RequestParam StatutCommande statut, RedirectAttributes ra) {
        try {
            commandeService.changerStatut(id, statut);
            ra.addFlashAttribute("succes", "Statut mis à jour : " + statut.getLabel());
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
        }
        return "redirect:/commandes/" + id;
    }

    @PostMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes ra) {
        try {
            commandeService.supprimerCommande(id);
            ra.addFlashAttribute("succes", "Commande supprimée.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
        }
        return "redirect:/commandes";
    }
}