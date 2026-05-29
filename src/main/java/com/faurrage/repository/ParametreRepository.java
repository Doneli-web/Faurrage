package com.faurrage.repository;

import com.faurrage.model.Parametre;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ParametreRepository {

    @PersistenceContext
    private EntityManager em;

    public List<Parametre> findAll(){
        return em.createQuery("SELECT p FROM Parametre p", Parametre.class).getResultList();
    }
}
