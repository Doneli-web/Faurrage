package com.faurrage.service;

import com.faurrage.model.DevisDetail;
import com.faurrage.repository.DevisDetailRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DevisDetailService {

    @Autowired
    private DevisDetailRepository repository;

    public void save(DevisDetail devisDetail){
        repository.save(devisDetail);
    }
}
