package com.faurrage.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

import java.util.List;

@Entity
@Table(name = "status")
public class Status {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String libelle;

    @OneToMany(mappedBy = "status")
    @JsonIgnore
    private List<DemandeStatus> demandeStatuses;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getLibelle() {
        return libelle;
    }

    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

    public List<DemandeStatus> getDemandeStatuses() {
        return demandeStatuses;
    }

    public void setDemandeStatuses(List<DemandeStatus> demandeStatuses) {
        this.demandeStatuses = demandeStatuses;
    }
}
