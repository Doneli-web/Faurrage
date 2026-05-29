package com.faurrage.repository;

import com.faurrage.model.Type;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Repository;

import java.net.Proxy;
import java.util.List;

@Repository
@Transactional
public class TypeRepository {

    @PersistenceContext
    private EntityManager em;

    public List<Type> findAll(){
        return em.createQuery("SELECT t FROM Type t", Type.class).getResultList();
    }

    public Type findById(int id){
        return em.find(Type.class, id);
    }
}
