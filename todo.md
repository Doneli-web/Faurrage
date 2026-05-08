# TODO LIST :

1) Creation d'une demande
    - [ ] base : 
      - [ ] demande(id, id_client, id_commune, lieu, reference)
      - [ ] client(id, nom, adresse)
      - [ ] region(id, libelle)
      - [ ] district(id, id_region, libelle)
      - [ ] commune(id, id_district, libelle)
      - [ ] status(id, libelle)
      - [ ] status_demande(id, id_status, id_demande, date)
    - [ ] model :
      - [ ] Demande.java(attribute, constructeur, getters&setters)
      - [ ] Commune.java(attribute, constructeur, getters&setters)
      - [ ] Client.java(attribute, constructeur, getters&setters)
    - [ ] repository ;
      - [ ] DemandeRepository.java(CRUD)
      - [ ] CommuneRepository.java(INSERT)
      - [ ] ClientRepository.java(INSERT)
    - [ ] Service :
      - [ ] DemandeService.java(addDemande(demande), getAllDemande(demande(avec filtre)))
      - [ ] CommuneService.java(getAllCommune())