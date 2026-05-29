package com.faurrage.controller;

import com.faurrage.model.Client;
import com.faurrage.model.Demande;
import com.faurrage.model.DemandeStatus;
import com.faurrage.model.Status;
import com.faurrage.repository.DemandeRepository;
import com.faurrage.repository.DemandeStatusRepository;
import com.faurrage.repository.StatusRepository;
import com.faurrage.service.DemandeService;
import com.faurrage.service.DemandeStatusService;
import com.faurrage.service.StatusService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.util.ArrayList;

@Controller
@RequestMapping("demande-status")
public class DemandeStatusController {

    @Autowired
    private DemandeStatusService service;
    @Autowired
    private DemandeService demandeService;
    @Autowired
    private StatusService statusService;

    @GetMapping("/form")
    public ModelAndView addDemandeStatus(){
        ModelAndView mv = new ModelAndView("demande-status-form");
        mv.addObject("demandeStatus", new DemandeStatus());
        mv.addObject("status", statusService.getAll());

        return mv;
    }

    @PostMapping( value = "/status/demande", produces = "application/json" )
    @ResponseBody
    public List<Status> getAllStatus(@RequestParam("reference") String reference){
        return service.findAllSatusByReference(reference);
    }

    @GetMapping("/form-update")
    public ModelAndView updateDemandeStatus(){
        ModelAndView mv = new ModelAndView("demande-status-update");
        mv.addObject("demandeStatus", new DemandeStatus());

        return mv;
    }

    @PostMapping("/save")
    public String save(@ModelAttribute DemandeStatus demandeStatus, @RequestParam("reference") String reference){
        Demande demande = demandeService.getByReference(reference);
        Status status = statusService.findById(demandeStatus.getStatus().getId()-1);
        DemandeStatus lastStatus = service.getByDemandeAndStatus(demande, status);
        demandeStatus.setDemande(demande);
        demandeStatus.setDuree(service.calculateWorkingMinutes(lastStatus.getDate(), demandeStatus.getDate()));
        service.save(demandeStatus);

        return "redirect:/demande-status/form";
    }

    @PostMapping("/update")
    public String update(@ModelAttribute DemandeStatus demandeStatus, @RequestParam("reference") String reference){
        Demande demande = demandeService.getByReference(reference);
        Status status = statusService.findById(demandeStatus.getStatus().getId()-1);
        DemandeStatus lastStatus = service.getByDemandeAndStatus(demande, status);
        DemandeStatus demandeStatus1 = service.getByDemandeAndStatus(demande, demandeStatus.getStatus());
        demandeStatus.setDemande(demande);
        demandeStatus.setId(demandeStatus1.getId());
        demandeStatus.setDuree(service.calculateWorkingMinutes(lastStatus.getDate(), demandeStatus.getDate()));
        service.save(demandeStatus);

        return "redirect:/demande-status/form-update";
    }
}
