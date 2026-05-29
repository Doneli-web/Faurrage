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

- Insertion du demande qu'on a a creer un devis
- Affichage des information du demande (Client, Date, Lieu)
- Type de devis(Etude, forage)
- Detail ligne par ligne
- Interface d'insertion des details
- Sorti d'un devis
- Liste de devis
- Sortie pdf du devis

### 3) Gestion des status demandes

#### 3) 1- Ajout d'une demande status (pour dire qu'une demande a ete refuser ou accepter)
- Input de la reference de demande -> appel ajax et sort les information
- Date avec heure et minute
- Observation
- Liste deroulante des status qui existe

#### 3) 2- Modification d'une demande de satus
- demande
- Date avec heure et minute
- observation
- Les Status que cette demande possede

### 4) Durree de travail
---> Afficher la liste des demandes
Durree de travail ---> en minute, qui ne prend pas en compte le weekend, l'heure de travail et fixer de 8h a 16h, qui represente la duree entre 2 DemandeStatus
- Ajouter une colonne Duree de travaille dans la table DemandeStatus
- Mise a jour de cette duree de travail lors des modification de status

### 5) Parametre
---> imposer des alertes pour les durree entre 2 status d'une demande
- Nouvelle table parametre(idStatus1, idStatus2, duree, alerte)
#### a) API et PHP :
- Creer une affichage php qui recoit une reference d'une demande et qui affiche toute les alertes correspondant a cette demande
En appelons un API vers le springMVC