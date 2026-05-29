package com.faurrage.service;

import com.faurrage.model.Type;
import com.faurrage.repository.TypeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TypeService {

    @Autowired
    private TypeRepository repository;

    public List<Type> getAll(){
        return repository.findAll();
    }

    public Type getById(int id){
        return repository.findById(id);
    }
}
