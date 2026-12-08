package tn.essat.restaurant.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import tn.essat.restaurant.model.Plat;
import tn.essat.restaurant.service.PlatService;

@Controller
@RequestMapping("/plats")
public class PlatController {

    private final PlatService platService;

    public PlatController(PlatService platService) {
        this.platService = platService;
    }

    @ModelAttribute("active")
    String active() {
        return "plats";
    }

    @GetMapping
    public String liste(Model m) {
        m.addAttribute("plats", platService.listerTous());
        return "plats/list";
    }

    @GetMapping("/nouveau")
    public String nouveau(Model m) {
        m.addAttribute("plat", new Plat());
        return "plats/form";
    }

    @GetMapping("/modifier/{id}")
    public String modifier(@PathVariable Long id, Model m, RedirectAttributes ra) {
        try {
            m.addAttribute("plat", platService.trouverParId(id));
            return "plats/form";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return "redirect:/plats";
        }
    }

    @PostMapping("/enregistrer")
    public String enregistrer(@ModelAttribute Plat plat, RedirectAttributes ra) {
        try {
            platService.enregistrer(plat);
            ra.addFlashAttribute("succes", "Plat enregistré avec succès.");
            return "redirect:/plats";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return plat.getId() != null
                    ? "redirect:/plats/modifier/" + plat.getId()
                    : "redirect:/plats/nouveau";
        }
    }

    @PostMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes ra) {
        try {
            platService.supprimer(id);
            ra.addFlashAttribute("succes", "Plat supprimé.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
        }
        return "redirect:/plats";
    }
}