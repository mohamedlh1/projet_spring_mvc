package tn.essat.restaurant.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import tn.essat.restaurant.model.Menu;
import tn.essat.restaurant.model.Plat;
import tn.essat.restaurant.service.MenuService;
import tn.essat.restaurant.service.PlatService;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/menus")
public class MenuController {

    private final MenuService menuService;
    private final PlatService platService;

    public MenuController(MenuService menuService, PlatService platService) {
        this.menuService = menuService;
        this.platService = platService;
    }

    @ModelAttribute("active")
    String active() {
        return "menus";
    }

    @GetMapping
    public String liste(Model m) {
        m.addAttribute("menus", menuService.listerTous());
        return "menus/list";
    }

    @GetMapping("/nouveau")
    public String nouveau(Model m) {
        m.addAttribute("menu", new Menu());
        m.addAttribute("plats", platService.listerTous());
        m.addAttribute("selectedPlatIds", Set.of());
        return "menus/form";
    }

    @GetMapping("/modifier/{id}")
    public String modifier(@PathVariable Long id, Model m, RedirectAttributes ra) {
        try {
            Menu menu = menuService.trouverParId(id);
            Set<Long> selectedPlatIds = menu.getPlats().stream()
                    .map(Plat::getId)
                    .collect(Collectors.toSet());

            m.addAttribute("menu", menu);
            m.addAttribute("plats", platService.listerTous());
            m.addAttribute("selectedPlatIds", selectedPlatIds);
            return "menus/form";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return "redirect:/menus";
        }
    }

    @GetMapping("/{id}")
    public String detail(@PathVariable Long id, Model m, RedirectAttributes ra) {
        try {
            m.addAttribute("menu", menuService.trouverParId(id));
            return "menus/detail";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return "redirect:/menus";
        }
    }

    @PostMapping("/enregistrer")
    public String enregistrer(
            @ModelAttribute Menu menu,
            @RequestParam(value = "platIds", required = false) List<Long> platIds,
            RedirectAttributes ra) {
        try {
            menuService.enregistrer(menu, platIds);
            ra.addFlashAttribute("succes", "Menu enregistré avec succès.");
            return "redirect:/menus";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return menu.getId() != null
                    ? "redirect:/menus/modifier/" + menu.getId()
                    : "redirect:/menus/nouveau";
        }
    }

    @PostMapping("/{id}/statut")
    public String basculerStatut(@PathVariable Long id, RedirectAttributes ra) {
        try {
            Menu menu = menuService.basculerActif(id);
            ra.addFlashAttribute("succes", "Menu " + (menu.isActif() ? "activé." : "désactivé."));
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
        }
        return "redirect:/menus";
    }

    @PostMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes ra) {
        try {
            menuService.supprimer(id);
            ra.addFlashAttribute("succes", "Menu supprimé avec succès.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
        }
        return "redirect:/menus";
    }
}
