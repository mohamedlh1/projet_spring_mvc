package tn.essat.restaurant.dao;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import tn.essat.restaurant.model.Commande;
import tn.essat.restaurant.model.StatutCommande;

import java.util.List;
import java.util.Optional;

public interface CommandeRepository extends JpaRepository<Commande, Long>, JpaSpecificationExecutor<Commande> {

    @EntityGraph(attributePaths = {"client", "lignes", "lignes.plat", "lignes.menu"})
    List<Commande> findAllByOrderByDateCommandeDesc();

    @EntityGraph(attributePaths = {"client", "lignes", "lignes.plat", "lignes.menu"})
    List<Commande> findTop5ByOrderByDateCommandeDesc();

    long countByStatut(StatutCommande statut);

    @EntityGraph(attributePaths = {"client", "lignes", "lignes.plat", "lignes.menu"})
    Optional<Commande> findWithDetailsById(Long id);
}