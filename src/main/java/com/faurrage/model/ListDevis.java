package com.faurrage.model;

import java.util.List;

public class ListDevis {
    private Devis devis;
    private List<DevisDetail> devisDetail;

    public Devis getDevis() {
        return devis;
    }

    public void setDevis(Devis devis) {
        this.devis = devis;
    }

    public List<DevisDetail> getDevisDetail() {
        return devisDetail;
    }

    public void setDevisDetail(List<DevisDetail> devisDetail) {
        this.devisDetail = devisDetail;
    }
}
