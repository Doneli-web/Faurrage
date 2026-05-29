package com.faurrage.service;

import com.faurrage.model.*;
import com.faurrage.repository.DevisDetailRepository;
import com.faurrage.repository.DevisRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class DevisService {

    @Autowired
    private DevisRepository repository;
    @Autowired
    private DevisDetailRepository DetailRepository;

    public void save(Devis d){
        repository.save(d);
    }

    public List<Devis> getAll(){
        return repository.findAll();
    }

    public Devis getByDemandeId(Demande demande, Type type){
        return repository.findByDemandeId(demande, type);
    }

    public List<ListDevis> getAllByDemande(Demande demande){
        List<Devis> devis = repository.findByAllDemande(demande);
        List<ListDevis> listDevis = new ArrayList<>();
        for(int i = 0 ; i < devis.size(); i++){
            ListDevis listDevis1 = new ListDevis();
            listDevis1.setDevis(devis.get(i));
            listDevis1.setDevisDetail(DetailRepository.findAllByDevis(devis.get(i)));
            listDevis.add(listDevis1);
        }

        return listDevis;
    }
}
