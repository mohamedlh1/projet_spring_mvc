package tn.essat.restaurant.service;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import tn.essat.restaurant.dao.ClientRepository;
import tn.essat.restaurant.model.Client;

import java.util.List;

@Service
@Transactional(readOnly = true)
public class ClientService {

    private final ClientRepository clientRepository;

    public ClientService(ClientRepository clientRepository) {
        this.clientRepository = clientRepository;
    }

    public List<Client> listerTous() {
        return clientRepository.findAll();
    }

    public Client trouverParId(Long id) {
        return clientRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Client introuvable avec l'id : " + id));
    }

    public long compterTous() {
        return clientRepository.count();
    }

    @Transactional
    public Client enregistrer(Client client) {
        if (client.getNom() == null || client.getNom().trim().isEmpty()
                || client.getPrenom() == null || client.getPrenom().trim().isEmpty()) {
            throw new IllegalArgumentException("Le nom et le prénom du client sont obligatoires.");
        }
        client.setNom(client.getNom().trim());
        client.setPrenom(client.getPrenom().trim());
        return clientRepository.save(client);
    }

    @Transactional
    public void supprimer(Long id) {
        if (!clientRepository.existsById(id)) {
            throw new IllegalArgumentException("Client introuvable.");
        }
        try {
            clientRepository.deleteById(id);
            clientRepository.flush();
        } catch (DataIntegrityViolationException e) {
            throw new IllegalStateException("Impossible : ce client a des commandes associées.");
        }
    }
}