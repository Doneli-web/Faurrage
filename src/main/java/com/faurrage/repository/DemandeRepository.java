package com.faurrage.repository;

import com.faurrage.model.Demande;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class DemandeRepository {

    @PersistenceContext
    private EntityManager em;

    public void save(Demande d) {
        if (d.getId() == 0)
            em.persist(d);
        else
            em.merge(d);
    }

    public Demande findById(int id) {
        return em.find(Demande.class, id);
    }

    public List<Demande> findAll() {
        return em.createQuery("SELECT d FROM Demande d", Demande.class)
                .getResultList();
    }

    public void delete(int id) {
        Demande d = em.find(Demande.class, id);
        if (d != null)
            em.remove(d);
    }
}