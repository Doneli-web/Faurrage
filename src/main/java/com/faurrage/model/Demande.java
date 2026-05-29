package com.faurrage.model;

import jakarta.persistence.*;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Entity
@Table(name = "demande")
public class Demande {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String lieu;
    private String reference;

    @ManyToOne
    @JoinColumn(name = "commune_id")
    private Commune commune;

    @ManyToOne(cascade = CascadeType.PERSIST)
    @JoinColumn(name = "client_id")
    private Client client;

    @OneToMany(mappedBy = "demande")
    private List<DemandeStatus> demandeStatuses;

    @OneToMany(mappedBy = "demande")
    private List<Devis> devis;

    public Demande() {}

    public Demande(String lieu, String reference){
        this.lieu = lieu;
        this.reference = reference;
    }

    public int getId(){
        return this.id;
    }

    public void setId(int id){
        this.id = id;
    }

    public String getLieu(){
        return this.lieu;
    }

    public void setLieu(String lieu){
        this.lieu = lieu;
    }

    public String getReference(){
        return this.reference;
    }

    public void setReference(String reference){
        this.reference = reference;
    }

    public Client getClient() {
        return client;
    }

    public void setClient(Client client) {
        this.client = client;
    }

    public List<DemandeStatus> getDemandeStatuses() {
        return demandeStatuses;
    }

    public void setDemandeStatuses(List<DemandeStatus> demandeStatuses) {
        this.demandeStatuses = demandeStatuses;
    }

    public Commune getCommune() {
        return commune;
    }

    public void setCommune(Commune commune) {
        this.commune = commune;
    }

    public List<Devis> getDevis() {
        return devis;
    }

    public void setDevis(List<Devis> devis) {
        this.devis = devis;
    }
}