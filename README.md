# FleetTrack

Plateforme distribuée de gestion de flotte et de logistique : demande client, planification, affectation véhicule/chauffeur, suivi temps réel, maintenance, carburant, sinistres, facturation et notifications.

Projet J2EE / Jakarta EE — ENSAM Meknès, Université Privée de Fès. Pr. Tarik Hajji, 2026.

[![CI](https://github.com/ton-compte/fleettrack/actions/workflows/ci.yml/badge.svg)](https://github.com/ton-compte/fleettrack/actions/workflows/ci.yml)

## Répartition de l'équipe

| Étudiant | Nom | Bloc de responsabilité |
|---|---|---|
| E1 | _à compléter_ | Cœur métier Jakarta EE : JPA, EJB, F-01 à F-14, RM-01, RM-02, RM-06, RM-07 |
| E2 | _à compléter_ | Couche web et temps réel : Servlet, JSP/JSTL, i18n, WebSocket, F-28 à F-32 |
| E3 | _à compléter_ | Microservices et intégration : maintenance, GPS, facturation/sinistres, notifications, Gateway, JMS, SOAP, F-15 à F-27, RM-03 à RM-05 |
| E4 | _à compléter_ | Sécurité et DevOps : Keycloak, S-01 à S-18, audit RM-08, F-33 à F-35, D-01 à D-14 |

Chaque membre écrit les tests de son bloc et relit au moins 30 % des Pull Requests des autres.

## Architecture

_À compléter : schéma d'architecture (Gateway, cœur Jakarta EE, microservices, JMS, SOAP Assurance, Keycloak, bases de données)._

- Cœur Jakarta EE (WildFly) : véhicules, chauffeurs, missions, planification, exécution, temps réel
- Microservices (Spring Boot) : `maintenance-service`, `tracking-service`, `billing-service`, `notification-service`
- API Gateway + découverte de services, configuration centralisée
- Keycloak (OpenID Connect) pour l'authentification, JWT validé à chaque entrée
- JMS : queue positions GPS, topic événements métier
- Service SOAP « Assurance » (simulateur) appelé par `billing-service`
- Une base de données par microservice, aucune table partagée, DTO obligatoires

## Lancement

Prérequis : Docker et Docker Compose.

```bash
cp .env.example .env
docker compose up -d
```

_À compléter quand le Compose est prêt : vérifier que tout démarre sur une machine vierge avec ces deux commandes._

## URL des services

| Service | URL |
|---|---|
| Application (cœur) | _à compléter_ |
| API Gateway | _à compléter_ |
| Keycloak | _à compléter_ |
| MailHog | _à compléter_ |
| Grafana | _à compléter_ |
| Swagger / OpenAPI par service | _à compléter_ |

## Comptes de test (1 par rôle)

| Rôle | Identifiant | Mot de passe |
|---|---|---|
| ADMIN | _à compléter_ | _à compléter_ |
| PLANIFICATEUR | _à compléter_ | _à compléter_ |
| CHAUFFEUR | _à compléter_ | _à compléter_ |
| MECANICIEN | _à compléter_ | _à compléter_ |
| GESTIONNAIRE_SINISTRES | _à compléter_ | _à compléter_ |
| COMPTABLE | _à compléter_ | _à compléter_ |
| CLIENT | _à compléter_ | _à compléter_ |

## Documentation

- Répartition détaillée des tâches : `docs/taches-completes-4-personnes.md`
- Documentation d'API : OpenAPI/Swagger par service, WSDL du service SOAP, collection Postman (_à compléter_)
- Rapport technique : _à compléter_
- Vidéo de démonstration (≤ 5 min) : _à compléter_

## Organisation Git

- `main` protégée : fusion par Pull Request uniquement, 1 relecture approuvée, CI au vert
- `develop` : intégration
- `feature/F-xx-description`, `fix/description`
- Commits conventionnels référençant l'issue : `feat(missions): creation en etapes (#7)`
- Backlog : GitHub Issues (1 issue par fonctionnalité F-xx) + tableau Kanban GitHub Projects
- Versions : `v0.1.0`, `v0.2.0`, `v1.0.0`
