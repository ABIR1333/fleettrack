#!/usr/bin/env bash
# Crée les étiquettes et les 35 issues F-xx du backlog FleetTrack (D-05).
# Prérequis : GitHub CLI installé et connecté (gh auth login),
#             script lancé depuis la racine du dépôt cloné.
# Assignation : définir E1_USER..E4_USER avec les noms d'utilisateur GitHub.
# Exemple :
#   E1_USER=alice E2_USER=bob E3_USER=carol E4_USER=dave bash scripts/create-issues.sh
set -euo pipefail

E1_USER="${E1_USER:-}"
E2_USER="${E2_USER:-}"
E3_USER="${E3_USER:-}"
E4_USER="${E4_USER:-}"

gh label create feature --color 1d76db --description "Fonctionnalité du cahier des charges" --force
gh label create E1 --color 0e8a16 --description "Cœur métier Jakarta EE" --force
gh label create E2 --color fbca04 --description "Couche web et temps réel" --force
gh label create E3 --color d93f0b --description "Microservices et intégration" --force
gh label create E4 --color 5319e7 --description "Sécurité et DevOps" --force

create_issue() {
  local code="$1" title="$2" owner_label="$3" assignee="$4"
  local args=(issue create --title "[$code] $title" --label "feature,$owner_label"
              --body "Fonctionnalité $code du cahier des charges FleetTrack. Responsable : $owner_label. Voir docs/taches-completes-4-personnes.md pour le détail et les règles métier liées.")
  if [ -n "$assignee" ]; then
    args+=(--assignee "$assignee")
  fi
  gh "${args[@]}"
}

# E1 — Véhicules, chauffeurs, missions (F-01 à F-14)
create_issue F-01 "Créer, modifier, archiver un véhicule" E1 "$E1_USER"
create_issue F-02 "Fiche chauffeur (permis, habilitations, visite médicale)" E1 "$E1_USER"
create_issue F-03 "Historique chronologique par véhicule" E1 "$E1_USER"
create_issue F-04 "Documents PDF/JPG/PNG (10 Mo max, contrôle MIME, hors base)" E1 "$E1_USER"
create_issue F-05 "Recherche multicritère paginée des véhicules" E1 "$E1_USER"
create_issue F-06 "Calendrier de disponibilité véhicules et chauffeurs" E1 "$E1_USER"
create_issue F-07 "Création de mission en plusieurs étapes (EJB Stateful)" E1 "$E1_USER"
create_issue F-08 "Détection des conflits d'affectation" E1 "$E1_USER"
create_issue F-09 "Liste d'attente chauffeurs et réaffectation automatique (RM-01)" E1 "$E1_USER"
create_issue F-10 "Rappels automatiques J-1 chauffeur et client" E1 "$E1_USER"
create_issue F-11 "Feuille de route et preuve de livraison" E1 "$E1_USER"
create_issue F-12 "Contrôle de compatibilité chauffeur/véhicule/marchandise (RM-02)" E1 "$E1_USER"
create_issue F-13 "Déclaration d'incident pendant la mission" E1 "$E1_USER"
create_issue F-14 "Bon de livraison en PDF" E1 "$E1_USER"

# E3 — Microservices (F-15 à F-27)
create_issue F-15 "Maintenance : plans par type de véhicule et pièces en stock" E3 "$E3_USER"
create_issue F-16 "Maintenance : ordres de travail et immobilisation" E3 "$E3_USER"
create_issue F-17 "Maintenance : alertes planifiées et échéances documents (RM-04)" E3 "$E3_USER"
create_issue F-18 "Maintenance : historique des interventions et coûts" E3 "$E3_USER"
create_issue F-19 "Tracking : réception asynchrone des positions GPS simulées" E3 "$E3_USER"
create_issue F-20 "Tracking : cycle de vie de la mission" E3 "$E3_USER"
create_issue F-21 "Tracking : pleins, consommation et anomalies (RM-05)" E3 "$E3_USER"
create_issue F-22 "Facturation : facture automatique à la clôture" E3 "$E3_USER"
create_issue F-23 "Sinistres : indemnisation via SOAP Assurance (RM-03)" E3 "$E3_USER"
create_issue F-24 "Facturation : PDF, paiement et suivi des impayés" E3 "$E3_USER"
create_issue F-25 "Notifications : consommation des événements métier" E3 "$E3_USER"
create_issue F-26 "Notifications : email MailHog, SMS simulé, temps réel" E3 "$E3_USER"
create_issue F-27 "Notifications : historique lu/non lu par utilisateur" E3 "$E3_USER"

# E2 — Temps réel et reporting (F-28 à F-32)
create_issue F-28 "Carte des missions en cours en temps réel" E2 "$E2_USER"
create_issue F-29 "Chat temps réel chauffeur/planificateur/client" E2 "$E2_USER"
create_issue F-30 "Tableau de bord : indicateurs" E2 "$E2_USER"
create_issue F-31 "Reporting : filtres et graphiques" E2 "$E2_USER"
create_issue F-32 "Reporting : export Excel et PDF" E2 "$E2_USER"

# E4 — Administration et audit (F-33 à F-35)
create_issue F-33 "Administration : utilisateurs, rôles, agences, types de véhicules" E4 "$E4_USER"
create_issue F-34 "Journal d'audit consultable et exportable (RM-08)" E4 "$E4_USER"
create_issue F-35 "Délégation temporaire de gestion d'agence" E4 "$E4_USER"

echo "Terminé : 35 issues créées. Pensez à les ajouter au tableau Kanban (Projects)."
