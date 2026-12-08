package tn.essat.restaurant.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import tn.essat.restaurant.model.StatutCommande;
import tn.essat.restaurant.service.ClientService;
import tn.essat.restaurant.service.CommandeService;
import tn.essat.restaurant.service.MenuService;
import tn.essat.restaurant.service.PlatService;

@Controller
public class HomeController {

    private final ClientService clientService;
    private final PlatService platService;
    private final CommandeService commandeService;
    private final MenuService menuService;

    public HomeController(ClientService clientService,
                          PlatService platService,
                          CommandeService commandeService,
                          MenuService menuService) {
        this.clientService = clientService;
        this.platService = platService;
        this.commandeService = commandeService;
        this.menuService = menuService;
    }

    @ModelAttribute("active")
    String active() {
        return "home";
    }

    @GetMapping("/")
    public String dashboard(Model m) {
        m.addAttribute("nbClients", clientService.compterTous());
        m.addAttribute("nbPlats", platService.compterTous());
        m.addAttribute("nbMenus", menuService.compterActifs());
        m.addAttribute("nbAttente", commandeService.compterParStatut(StatutCommande.EN_ATTENTE));
        m.addAttribute("nbPrep", commandeService.compterParStatut(StatutCommande.EN_PREPARATION));
        m.addAttribute("nbLivrees", commandeService.compterParStatut(StatutCommande.LIVREE));
        m.addAttribute("nbAnnulees", commandeService.compterParStatut(StatutCommande.ANNULEE));
        m.addAttribute("recentes", commandeService.listerDernieresCommandes());
        return "dashboard";
    }

    @GetMapping("/menu")
    public String menu(Model m) {
        m.addAttribute("active", "menu");
        m.addAttribute("menus", menuService.listerActifs());
        m.addAttribute("plats", platService.listerDisponibles());
        return "menu";
    }
}