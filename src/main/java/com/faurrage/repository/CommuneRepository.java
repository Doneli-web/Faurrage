package com.faurrage.repository;

import com.faurrage.model.Commune;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@Transactional
public class CommuneRepository {

    @PersistenceContext
    private EntityManager em;

    public List<Commune> findAll(){
        return em.createQuery("SELECT c FROM Commune c", Commune.class).getResultList();
    }

}
