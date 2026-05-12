# TODO LIST :

1) Creation d'une demande
    - [x] base : 
      - [x] demande(id, id_client, id_commune, lieu, reference)
      - [x] client(id, nom, prenom, adresse)
      - [x] region(id, libelle)
      - [x] district(id, id_region, libelle)
      - [x] commune(id, id_district, libelle)
      - [x] status(id, libelle)
      - [x] status_demande(id, id_status, id_demande, date)
    - [x] model :
      - [x] Demande.java(attribute, constructeur, getters&setters)
      - [x] Commune.java(attribute, constructeur, getters&setters)
      - [x] Client.java(attribute, constructeur, getters&setters)
      - [x] Demande.java(attribute, constructeur, getters&setters)
      - [x] District.java(attribute, constructeur, getters&setters)
      - [x] Region.java(attribute, constructeur, getters&setters)
      - [x] Status.java(attribute, constructeur, getters&setters)
    - [x] repository ;
      - [x] DemandeRepository.java(CRUD)
      - [x] CommuneRepository.java(INSERT)
      - [x] ClientRepository.java(INSERT)
    - [x] Service :
      - [x] DemandeService.java(addDemande(demande), getAllDemande(demande(avec filtre)))
      - [x] CommuneService.java(getAllCommune())
      - [x] ClientService.java(save(client))
    - [x] View :
      - [x] demande-form.jsp

2) Creation d'un devis
    - [ ] base :
      - [ ] devis(id, demande_id, description, quantite, unite, prix_unitaire, montant)
    - [ ] model :
      - [ ] devis.java(attribut, getters&setters)
    - [ ] repository :
      - [ ] devisRepository.java(CRUD)
    - [ ] service :
      - [ ] devisService.java(CRUD)
    - [ ] view :
      - [ ] devis-form.jsp
      - [ ] devis-list.jsp(filtre et pagination, exporter en format pdf)
