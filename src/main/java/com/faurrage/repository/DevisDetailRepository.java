package com.faurrage.repository;

import com.faurrage.model.Devis;
import com.faurrage.model.DevisDetail;
import com.faurrage.model.ListDevis;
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
public class DevisDetailRepository {

    @PersistenceContext
    private EntityManager em;

    public void save(DevisDetail devisDetail){
        if(devisDetail.getId() == 0){
            em.persist(devisDetail);
        } else {
            em.merge(devisDetail);
        }
    }

    public List<DevisDetail> findAllByDevis(Devis devis){
        CriteriaBuilder cb = em.getCriteriaBuilder();

        CriteriaQuery<DevisDetail> query =
                cb.createQuery(DevisDetail.class);

        Root<DevisDetail> devisDetail = query.from(DevisDetail.class);

        query.select(devisDetail)
                .where(cb.equal(devisDetail.get("devis"), devis));

        List<DevisDetail> result =
                em.createQuery(query).getResultList();

        if(result.isEmpty()){
            return null;
        }

        return result;
    }
}