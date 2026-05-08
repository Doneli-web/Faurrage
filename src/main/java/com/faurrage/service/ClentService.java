package com.faurrage.service;

import com.faurrage.model.Client;
import com.faurrage.repository.ClientRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ClentService {

    @Autowired
    private ClientRepository repository;

    public void save(Client c){
        repository.save(c);
    }
}
