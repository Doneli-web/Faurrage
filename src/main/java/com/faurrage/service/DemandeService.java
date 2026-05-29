package com.faurrage.service;

import com.faurrage.model.Demande;
import com.faurrage.repository.DemandeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DemandeService {

    @Autowired
    private DemandeRepository repository;

    public void save(Demande demande) {
        repository.save(demande);
    }

    public List<Demande> getAll() {
        return repository.findAll();
    }

    public Demande getById(int id) {
        return repository.findById(id);
    }

    public void delete(int id) {
        repository.delete(id);
    }

    public Demande getByReference(String reference){
        return repository.findByReference(reference);
    }
}