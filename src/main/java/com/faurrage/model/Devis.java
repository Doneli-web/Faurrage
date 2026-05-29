package com.faurrage.model;

import jakarta.persistence.*;

import java.util.List;

@Entity
@Table(name = "devis")
public class Devis {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne
    @JoinColumn(name = "demande_id")
    private Demande demande;

    @ManyToOne
    @JoinColumn(name = "type_id")
    private Type type;

    private String description;

    @OneToMany(mappedBy = "devis")
    private List<DevisDetail> devisDetail;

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

    public Type getType() {
        return type;
    }

    public void setType(Type type) {
        this.type = type;
    }

    public String getDescription() {
        return description;
    }


    public void setDescription(String description) {
        this.description = description;
    }

    public List<DevisDetail> getDevisDetail() {
        return devisDetail;
    }

    public void setDevisDetail(List<DevisDetail> devisDetail) {
        this.devisDetail = devisDetail;
    }
}
