package tn.essat.restaurant.dao;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import tn.essat.restaurant.model.Menu;

import java.util.List;
import java.util.Optional;

public interface MenuRepository extends JpaRepository<Menu, Long> {

    @EntityGraph(attributePaths = {"plats"})
    List<Menu> findAllByOrderByIdDesc();

    @EntityGraph(attributePaths = {"plats"})
    List<Menu> findByActifTrueOrderByNomAsc();

    @EntityGraph(attributePaths = {"plats"})
    Optional<Menu> findWithPlatsById(Long id);

    long countByActifTrue();

    boolean existsByPlatsId(Long platId);
}