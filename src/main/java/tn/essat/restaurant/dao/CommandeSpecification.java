package tn.essat.restaurant.dao;

import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Predicate;
import org.springframework.data.jpa.domain.Specification;
import tn.essat.restaurant.model.Commande;
import tn.essat.restaurant.model.StatutCommande;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;


public class CommandeSpecification {

    private CommandeSpecification() {}

    public static Specification<Commande> filtrer(
            String searchClient,
            LocalDate dateDebut,
            LocalDate dateFin,
            StatutCommande statut) {

        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (query != null && Long.class != query.getResultType() && long.class != query.getResultType()) {
                root.fetch("client", JoinType.INNER);
            }
            if (searchClient != null && !searchClient.trim().isEmpty()) {
                String pattern = "%" + searchClient.trim().toLowerCase() + "%";
                predicates.add(cb.or(
                        cb.like(cb.lower(root.get("client").get("nom")), pattern),
                        cb.like(cb.lower(root.get("client").get("prenom")), pattern),
                        cb.like(cb.lower(cb.concat(cb.concat(root.get("client").get("nom"), " "), root.get("client").get("prenom"))), pattern),
                        cb.like(cb.lower(cb.concat(cb.concat(root.get("client").get("prenom"), " "), root.get("client").get("nom"))), pattern)
                ));
            }

            // 2. Filtre date de début (à partir de 00:00:00)
            if (dateDebut != null) {
                predicates.add(cb.greaterThanOrEqualTo(
                        root.get("dateCommande"),
                        dateDebut.atStartOfDay()
                ));
            }

            // 3. Filtre date de fin (jusqu'à 23:59:59.999999999)
            if (dateFin != null) {
                predicates.add(cb.lessThanOrEqualTo(
                        root.get("dateCommande"),
                        dateFin.atTime(LocalTime.MAX)
                ));
            }

            // 4. Filtre par statut
            if (statut != null) {
                predicates.add(cb.equal(root.get("statut"), statut));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };
    }
}
