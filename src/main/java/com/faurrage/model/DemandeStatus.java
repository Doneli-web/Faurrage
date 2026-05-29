package com.faurrage.model;

import jakarta.persistence.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "status_demande")
public class DemandeStatus {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne
    @JoinColumn(name = "demande_id")
    private Demande demande;

    @ManyToOne
    @JoinColumn(name = "status_id")
    private Status status;

    private LocalDateTime date;

    private String observation;

    private long duree;

    public DemandeStatus() {
    }

    public DemandeStatus(Demande demande, Status status, LocalDateTime date, String observation, long duree) {
        this.demande = demande;
        this.status = status;
        this.date = date;
        this.observation = observation;
        this.duree = duree;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Demande getDemande() {
        return demande;
    }

    public void setDemande(Demande demande) {
        this.demande = demande;
    }

    public Status getStatus() {
        return status;
    }

    public void setStatus(Status status) {
        this.status = status;
    }

    public LocalDateTime getDate() {
        return date;
    }

    public void setDate(LocalDateTime date) {
        this.date = date;
    }

    public String getObservation() {
        return observation;
    }

    public void setObservation(String observation) {
        this.observation = observation;
    }

    public long getDuree() {
        return duree;
    }

    public void setDuree(long duree) {
        this.duree = duree;
    }
}