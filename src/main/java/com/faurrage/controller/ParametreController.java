package com.faurrage.controller;

import com.faurrage.model.Demande;
import com.faurrage.model.DemandeStatus;
import com.faurrage.model.Parametre;
import com.faurrage.service.DemandeService;
import com.faurrage.service.DemandeStatusService;
import com.faurrage.service.ParametreService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/parametre")
public class ParametreController {

    @Autowired
    private ParametreService parametreService;

    @Autowired
    private DemandeService demandeService;

    @Autowired
    private DemandeStatusService demandeStatusService;

    @GetMapping("/alertes/{reference}")
    public ResponseEntity<Map<String, Object>> getAlertes(
            @PathVariable("reference") String reference) {
        Demande demande = demandeService.getByReference(reference);

        if (demande == null) {

            Map<String, Object> err = new HashMap<>();

            err.put("error",
                    "Demande introuvable : " + reference);

            return ResponseEntity
                    .status(HttpStatus.NOT_FOUND)
                    .body(err);
        }

        List<DemandeStatus> demandeStatuses =
                demandeStatusService.getByDemande(demande);
        List<Parametre> parametres =
                parametreService.getAllByReference(reference);

        /* ─────────────────────────────────────────────
           4) Construction des alertes
        ───────────────────────────────────────────── */
        List<Map<String, Object>> alertes =
                new ArrayList<>();

        for (Parametre p : parametres) {

            DemandeStatus ds1 =
                    demandeStatusService.getByDemandeAndStatus(
                            demande,
                            p.getStatus1()
                    );

            DemandeStatus ds2 =
                    demandeStatusService.getByDemandeAndStatus(
                            demande,
                            p.getStatus2()
                    );

            if (ds1 == null || ds2 == null) {
                continue;
            }

            long dureeReelle =
                    demandeStatusService.calculateWorkingMinutes(
                            ds1.getDate(),
                            ds2.getDate()
                    );

            Map<String, Object> alerte =
                    new HashMap<>();

            alerte.put("parametreId",
                    p.getId());

            alerte.put("status1",
                    p.getStatus1().getLibelle());

            alerte.put("status2",
                    p.getStatus2().getLibelle());

            alerte.put("dureeAutorisee",
                    p.getDuree());

            alerte.put("dureeReelle",
                    dureeReelle);

            alerte.put("depassement",
                    dureeReelle - p.getDuree());

            alerte.put("messageAlerte",
                    p.getAlerte());

            alertes.add(alerte);
        }
        Map<String, Object> infosDemande =
                new HashMap<>();

        infosDemande.put("id",
                demande.getId());

        infosDemande.put("reference",
                demande.getReference());

        infosDemande.put("lieu",
                demande.getLieu());

        if (demande.getCommune() != null) {

            infosDemande.put(
                    "commune",
                    demande.getCommune().getLibelle()
            );
        }

        if (demande.getClient() != null) {

            infosDemande.put(
                    "clientNom",
                    demande.getClient().getNom()
            );

            infosDemande.put(
                    "clientPrenom",
                    demande.getClient().getPrenom()
            );
        }
        List<Map<String, Object>> historiqueStatuts =
                new ArrayList<>();

        for (DemandeStatus ds : demandeStatuses) {
            Map<String, Object> ligne = new HashMap<>();
            ligne.put("statut", ds.getStatus() != null ? ds.getStatus().getLibelle() : "—");

            ligne.put("date", ds.getDate() != null ? ds.getDate().toString() : null);
            ligne.put("duree", ds.getDuree());
            ligne.put("observation", ds.getObservation());

            historiqueStatuts.add(ligne);
        }

        Map<String, Object> response = new HashMap<>();

        response.put("demande", infosDemande);
        response.put("historiqueStatuts", historiqueStatuts);
        response.put("alertes", alertes);
        response.put("nbAlertes", alertes.size());

        return ResponseEntity.ok(response);
    }
}