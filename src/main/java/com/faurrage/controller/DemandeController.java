package com.faurrage.controller;

import com.faurrage.model.Demande;
import com.faurrage.service.CommuneService;
import com.faurrage.service.DemandeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

@Controller
@RequestMapping("/demande")
public class DemandeController {

    @Autowired
    private DemandeService service;
    @Autowired
    private CommuneService commService;

    @GetMapping("/list")
    public String list(Model model) {
        model.addAttribute("demandes", service.getAll());
        return "demande-list";
    }

    @GetMapping("/add")
    public ModelAndView addForm() {
        ModelAndView mv = new ModelAndView("demande-form");
        mv.addObject("demande", new Demande());
        mv.addObject("communes", commService.getAll());
        return mv;
    }

    @PostMapping("/save")
    public String save(@ModelAttribute("demande") Demande demande) {
        service.save(demande);
        return "redirect:/demande/add";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable int id) {
        service.delete(id);
        return "redirect:/demande/list";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable int id, Model model) {
        model.addAttribute("demande", service.getById(id));
        return "demande-form";
    }
}