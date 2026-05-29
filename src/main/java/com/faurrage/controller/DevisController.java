package com.faurrage.controller;

import com.faurrage.mapper.Mapping;
import com.faurrage.model.*;
import com.faurrage.service.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/devis")
public class DevisController {

    @Autowired
    private DevisService devisService;

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private TypeService typeService;

    @Autowired
    private DevisDetailService devisDetailService;

    @Autowired
    private StatusService statusService;

    @Autowired
    private DemandeStatusService demandeStatusService;

    @Autowired
    private Mapping mapping;

    @GetMapping("/add-multi")
    public ModelAndView addMultiForm() {

        ModelAndView mv = new ModelAndView("devis-multi-form");

        mv.addObject("form", new DevisForm());

        mv.addObject("types", typeService.getAll());

        return mv;
    }

    @PostMapping( value = "/reference/client", produces = "application/json" )
    @ResponseBody
    public Client getClient(@RequestParam("reference") String reference){
        Demande demande = demandeService.getByReference(reference);
        if(demande == null){ return null; }
        return demande.getClient();
    }

    @GetMapping("/search")
    public ModelAndView searchPage(){

        return new ModelAndView("devis-search");
    }

    @GetMapping("/liste")

    public ModelAndView listeDevis(
            @RequestParam("reference") String reference) {

        Demande demande =
                demandeService.getByReference(reference);

        List<ListDevis> listDevis =
                devisService.getAllByDemande(demande);

        ModelAndView mv =
                new ModelAndView("devis-liste");

        mv.addObject("listDevis", listDevis);

        mv.addObject("reference", reference);

        return mv;
    }

    @PostMapping("/save-multiple")
    public String saveMultiple(@ModelAttribute DevisForm form) {

        Demande demande =
                demandeService.getByReference(form.getReference());

        if (demande == null) {
            throw new RuntimeException(
                    "Demande introuvable : "
                            + form.getReference()
            );
        }

        Devis devis = form.getDevis();

        if (devis == null || devis.getType() == null) {
            throw new RuntimeException("Devis ou type invalide");
        }

        devis.setDemande(demande);

        Devis devisPresent =
                devisService.getByDemandeId(
                        demande,
                        devis.getType()
                );

        Type type = typeService.getById(devis.getType().getId());
        String libelle = type.getLibelle();

        Integer cigleKey =
                mapping.getType().get(libelle);

        if (cigleKey == null) {
            throw new RuntimeException(
                    "Aucun mapping trouvé pour le type : "
                            + libelle
            );
        }

        String cigle =
                mapping.getCigle().get(cigleKey);

        if (cigle == null) {
            throw new RuntimeException(
                    "Aucun cigle trouvé pour la clé : "
                            + cigleKey
            );
        }

        Integer statusId =
                mapping.getCigleStatus().get(cigle);

        if (statusId == null) {
            throw new RuntimeException(
                    "Aucun status trouvé pour le cigle : "
                            + cigle
            );
        }

        Status status = statusService.findById(statusId);

        if (status == null) {
            throw new RuntimeException(
                    "Status introuvable : "
                            + statusId
            );
        }

        Devis devisToUse;

        if (devisPresent == null) {

            List<DemandeStatus> lastStatus = demandeStatusService.getByDemande(demande);

            devisService.save(devis);
            DemandeStatus ds = new DemandeStatus(demande, status, LocalDateTime.now(), null, demandeStatusService.calculateWorkingMinutes(lastStatus.get(lastStatus.size()-1).getDate(), LocalDateTime.now()));

            demandeStatusService.save(ds);

            devisToUse = devis;

        } else {

            devisToUse = devisPresent;
        }

        if (form.getDevisDetails() != null) {

            for (DevisDetail detail : form.getDevisDetails()) {

                detail.setDevis(devisToUse);

                devisDetailService.save(detail);
            }
        }

        return "redirect:/devis/add-multi";
    }
}
