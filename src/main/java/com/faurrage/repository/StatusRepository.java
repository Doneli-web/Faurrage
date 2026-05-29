package com.faurrage.repository;

import com.faurrage.model.Status;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
@Transactional
public class StatusRepository {

    @PersistenceContext
    private EntityManager em;

    public Status findById(int id){
        return em.find(Status.class, id);
    }

    public List<Status> findAll(){
        return em.createQuery("SELECT s FROM Status s", Status.class).getResultList();
    }
}
