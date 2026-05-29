package com.faurrage.service;

import com.faurrage.model.ListDevis;
import com.faurrage.model.Status;
import com.faurrage.repository.StatusRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class StatusService {
    @Autowired
    private StatusRepository repository;

    public Status findById(int id){
        return repository.findById(id);
    }

    public List<Status> getAll(){
        return repository.findAll();
    }
}
