package com.faurrage.model;

import java.util.List;

public class DevisForm {

    private Devis devis;

    private List<DevisDetail> devisDetails;

    private String reference;

    public DevisForm() {
    }

    public Devis getDevis() {
        return devis;
    }

    public void setDevis(Devis devis) {
        this.devis = devis;
    }

    public List<DevisDetail> getDevisDetails() {
        return devisDetails;
    }

    public void setDevisDetails(List<DevisDetail> devisDetails) {
        this.devisDetails = devisDetails;
    }

    public String getReference() {
        return reference;
    }

    public void setReference(String reference) {
        this.reference = reference;
    }
}
