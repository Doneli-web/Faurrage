package com.faurrage.service;

import com.faurrage.model.Commune;
import com.faurrage.repository.CommuneRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CommuneService {

    @Autowired
    private CommuneRepository repository;

    public List<Commune> getAll(){
        return repository.findAll();
    }
}
