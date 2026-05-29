package com.faurrage.repository;

import com.faurrage.model.Demande;
import com.faurrage.model.Devis;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Root;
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

    public Demande findByReference(String reference){
        CriteriaBuilder cb = em.getCriteriaBuilder();
        CriteriaQuery<Demande> query = cb.createQuery(Demande.class);
        Root<Demande> demande = query.from(Demande.class);
        query.select(demande).where(cb.equal(demande.get("reference"), reference));

        return em.createQuery(query).getSingleResult();
    }
}