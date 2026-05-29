package com.faurrage.service;

import com.faurrage.model.Demande;
import com.faurrage.model.DemandeStatus;
import com.faurrage.model.Parametre;
import com.faurrage.model.Status;
import com.faurrage.repository.DemandeRepository;
import com.faurrage.repository.DemandeStatusRepository;
import com.faurrage.repository.ParametreRepository;
import com.faurrage.repository.StatusRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class ParametreService {
    @Autowired
    private ParametreRepository repository;
    @Autowired
    private DemandeRepository demandeRepository;
    @Autowired
    private DemandeStatusService demandeStatusService;
    @Autowired
    private StatusRepository statusRepository;
    @Autowired
    private DemandeStatusRepository demandeStatusRepository;

    public List<Parametre> getAllByReference(String reference){

        Demande demande = demandeRepository.findByReference(reference);

        List<Parametre> parametres = repository.findAll();

        List<Parametre> demandeParameter = new ArrayList<>();

        for(Parametre p : parametres){

            DemandeStatus ds1 =
                    demandeStatusRepository.findByDemandeAndStatus(
                            demande,
                            p.getStatus1()
                    );

            DemandeStatus ds2 =
                    demandeStatusRepository.findByDemandeAndStatus(
                            demande,
                            p.getStatus2()
                    );

            if(ds1 == null || ds2 == null){
                continue;
            }

            long duree =
                    demandeStatusService.calculateWorkingMinutes(
                            ds1.getDate(),
                            ds2.getDate()
                    );

            if(duree > p.getDuree()){
                demandeParameter.add(p);
            }
        }

        return demandeParameter;
    }

    public List<Parametre> getAll(){
        return repository.findAll();
    }
}
