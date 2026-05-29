package com.faurrage.repository;

import com.faurrage.model.Client;
import com.faurrage.model.Demande;
import com.faurrage.model.Devis;
import com.faurrage.model.Type;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Root;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
@Transactional
public class DevisRepository {

    @PersistenceContext
    private EntityManager em;

    public void save(Devis d){
        if(d.getId() == 0){
            em.persist(d);
        } else {
            em.merge(d);
        }
    }

    public List<Devis> findAll(){
        return em.createQuery("SELECT d FROM Devis d", Devis.class).getResultList();
    }
    public Devis findByDemandeId(Demande demande, Type type){

        CriteriaBuilder cb = em.getCriteriaBuilder();

        CriteriaQuery<Devis> query =
                cb.createQuery(Devis.class);

        Root<Devis> devis = query.from(Devis.class);

        query.select(devis)
                .where(cb.equal(devis.get("demande"), demande))
                .where(cb.equal(devis.get("type"), type));

        List<Devis> result =
                em.createQuery(query).getResultList();

        if(result.isEmpty()){
            return null;
        }

        return result.get(0);
    }
    public List<Devis> findByAllDemande(Demande demande){

        CriteriaBuilder cb = em.getCriteriaBuilder();

        CriteriaQuery<Devis> query =
                cb.createQuery(Devis.class);

        Root<Devis> devis = query.from(Devis.class);

        query.select(devis)
                .where(cb.equal(devis.get("demande"), demande));

        List<Devis> result =
                em.createQuery(query).getResultList();

        if(result.isEmpty()){
            return null;
        }

        return result;
    }
}
