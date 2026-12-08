package tn.essat.restaurant.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import tn.essat.restaurant.model.Client;
import tn.essat.restaurant.service.ClientService;

@Controller
@RequestMapping("/clients")
public class ClientController {

    private final ClientService clientService;

    public ClientController(ClientService clientService) {
        this.clientService = clientService;
    }

    @ModelAttribute("active")
    String active() {
        return "clients";
    }

    @GetMapping
    public String liste(Model m) {
        m.addAttribute("clients", clientService.listerTous());
        return "clients/list";
    }

    @GetMapping("/nouveau")
    public String nouveau(Model m) {
        m.addAttribute("client", new Client());
        return "clients/form";
    }

    @GetMapping("/modifier/{id}")
    public String modifier(@PathVariable Long id, Model m, RedirectAttributes ra) {
        try {
            m.addAttribute("client", clientService.trouverParId(id));
            return "clients/form";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return "redirect:/clients";
        }
    }

    @PostMapping("/enregistrer")
    public String enregistrer(@ModelAttribute Client client, RedirectAttributes ra) {
        try {
            clientService.enregistrer(client);
            ra.addFlashAttribute("succes", "Client enregistré avec succès.");
            return "redirect:/clients";
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
            return client.getId() != null
                    ? "redirect:/clients/modifier/" + client.getId()
                    : "redirect:/clients/nouveau";
        }
    }

    @PostMapping("/supprimer/{id}")
    public String supprimer(@PathVariable Long id, RedirectAttributes ra) {
        try {
            clientService.supprimer(id);
            ra.addFlashAttribute("succes", "Client supprimé.");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("erreur", e.getMessage());
        }
        return "redirect:/clients";
    }
}