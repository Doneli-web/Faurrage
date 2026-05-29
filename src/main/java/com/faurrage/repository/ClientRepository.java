package com.faurrage.repository;

import com.faurrage.model.Client;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

@Repository
public class ClientRepository {

    @PersistenceContext
    private EntityManager em;

    public void save(Client c){
        if(c.getId() == 0){
            em.persist(c);
        } else {
            em.merge(c);
        }
    }

    public Client findById(int id){
        return em.find(Client.class, id);
    }
}
