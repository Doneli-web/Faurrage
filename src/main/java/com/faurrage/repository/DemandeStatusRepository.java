package com.faurrage.repository;

import com.faurrage.model.Demande;
import com.faurrage.model.DemandeStatus;
import com.faurrage.model.Status;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.CriteriaQuery;
import jakarta.persistence.criteria.Root;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
@Transactional
public class DemandeStatusRepository {

    @PersistenceContext
    private EntityManager em;

    public void save(DemandeStatus ds){
        if(ds.getId()==0){
            em.persist(ds);
        } else {
            em.merge(ds);
        }
    }

    public DemandeStatus findByDemandeAndStatus(
            Demande demande,
            Status status){

        CriteriaBuilder cb = em.getCriteriaBuilder();

        CriteriaQuery<DemandeStatus> query =
                cb.createQuery(DemandeStatus.class);

        Root<DemandeStatus> demandeStatus =
                query.from(DemandeStatus.class);

        query.select(demandeStatus)
                .where(
                        cb.and(
                                cb.equal(
                                        demandeStatus.get("demande"),
                                        demande
                                ),

                                cb.equal(
                                        demandeStatus.get("status"),
                                        status
                                )
                        )
                );

        List<DemandeStatus> result =
                em.createQuery(query).getResultList();

        if(result.isEmpty()){
            return null;
        }

        return result.get(0);
    }

    public List<DemandeStatus> findByDemande(Demande demande){

        CriteriaBuilder cb = em.getCriteriaBuilder();

        CriteriaQuery<DemandeStatus> query =
                cb.createQuery(DemandeStatus.class);

        Root<DemandeStatus> root =
                query.from(DemandeStatus.class);

        query.select(root).where(
                cb.equal(root.get("demande"), demande)
        );

        return em.createQuery(query).getResultList();
    }
}
