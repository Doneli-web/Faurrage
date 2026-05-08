## CAHIER DE CHARGE : 
### 1) Creation d'une demande

### Identification des Entity et de ces caracteristiques

*il faut toujours transformer un many to many en 2 one to many en creant un table de relation entre elle (ex: status_demand)*

- Demande : reference, client, commune, lieu, status
- Status : libelle, demandes
- client : nom, adresse,  demandes
- region : libelle, districts
- district : libelle, region, communes
- commune : libelle, district


### 2) Creation de devis

*devis => (quantite, unite, prix unitaire, description ou designation, montant)*

**Etapes :**

- Detail ligne par ligne
- Interface d'insertion des details
- Sorti d'un devis
- Liste de devis
- Sortie pdf du devis