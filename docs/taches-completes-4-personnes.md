# FleetTrack — Division complète des tâches pour 4 personnes

Objectif : réaliser **tout ce qui est demandé dans le cahier des charges**, sans rien retirer :

- 35 fonctionnalités : F-01 à F-35
- 8 règles métier : RM-01 à RM-08, chacune avec un test nommé `RMxxTest`
- 18 exigences de sécurité : S-01 à S-18
- 14 exigences DevOps : D-01 à D-14
- Toutes les exigences technologiques de la section 7 (Servlet, JSP/JSTL, JPA, EJB, JMS, JAX-RS, JAX-WS, WebSocket, microservices, tests)
- Tous les livrables de la section 11 (dépôt GitHub, README, documentation d'API, rapport 15–25 pages, vidéo ≤ 5 min, images GHCR)

Délai de l'équipe : 2 semaines. La répartition suit les 4 blocs de la section 10 du cahier des charges, car elle est vérifiée dans l'historique Git. Chaque tâche a **un seul responsable** (celui qui la livre et sait l'expliquer) et, quand c'est utile, un **appui** (celui qui aide). Remplacez E1–E4 par vos noms dans le README dès le jour 1.

---

## Difficulté par étudiant : qui prend les tâches les plus difficiles ?

Classement du bloc le plus difficile au moins difficile :

| Rang | Étudiant | Difficulté | Charge | Pourquoi |
|---|---|---|---|---|
| 1 | **E3 — Microservices et intégration** | 9,5/10 | 10/10 | 4 microservices + SOAP Assurance + Gateway + découverte + configuration centralisée + JMS (queue, topic, DLQ) + circuit breaker. C'est le bloc avec le plus de pièces qui doivent communiquer entre elles : la difficulté est l'intégration, pas seulement le code. |
| 2 | **E4 — Sécurité et DevOps** | 9/10 | 9/10 | 18 exigences de sécurité + 14 DevOps. Keycloak/JWT/RBAC sont testés en direct à la soutenance, et si `docker compose up` ne démarre pas, tout le groupe en paie le prix. Difficulté = largeur du périmètre et risque pour la note. |
| 3 | **E1 — Cœur métier Jakarta EE** | 8,5/10 | 8,5/10 | Les règles métier les plus piégeuses (RM-01 réaffectation avec Timer/JMS/JTA, RM-02 compatibilité, RM-06 limites horaires, RM-07 concurrence entre deux planificateurs) plus JPA/EJB/transactions. Difficulté = logique métier et concurrence. |
| 4 | **E2 — Web et temps réel** | 7/10 | 7,5/10 | Beaucoup de pages et de volume (JSP, i18n, carte, chat, tableau de bord, exports), mais des technologies plus connues. Attention : si E2 devait écrire toutes les pages des autres modules, ce serait le bloc le plus chargé — d'où la règle « chacun écrit les pages de son module, E2 fournit le gabarit et relit ». |

### Quel profil pour quel bloc ?

- **E3** : le développeur le plus fort et le plus autonome de l'équipe, idéalement déjà à l'aise avec Spring Boot / REST / Docker.
- **E4** : le plus rigoureux et organisé, à l'aise avec Git, Docker, Linux et les configurations ; pas forcément le meilleur codeur, mais celui qui ne laisse rien au hasard.
- **E1** : fort en Java, JPA et logique métier ; quelqu'un de méthodique sur les règles et les cas limites.
- **E2** : à l'aise avec HTML/CSS/JavaScript et les interfaces ; c'est aussi le bloc le plus adapté si un membre est un peu moins avancé en backend, avec l'appui des autres.

Ne mettez pas le membre le moins expérimenté sur E3 ou E4 : ce sont les deux blocs dont un échec bloque tout le groupe.

### Les tâches individuelles les plus difficiles du projet

1. **RM-01** (E1) : libération et réaffectation automatique d'une mission — Timer EJB + JMS + transaction JTA coordonnés.
2. **Intégration Gateway + Keycloak + JWT** (E3 + E4) : chaque requête authentifiée et routée correctement vers le cœur ou un microservice.
3. **RM-03** (E3) : indemnisation SOAP avec franchise, plafond, circuit breaker et recalcul différé si l'assureur est absent.
4. **`docker compose up` complet** (E4) : tous les conteneurs, healthchecks, données de démo, sur machine vierge.
5. **RM-07** (E1) : concurrence réelle entre deux planificateurs sur le même véhicule.
6. **Chaîne temps réel** (E3 + E2) : position GPS → queue JMS → WebSocket → carte mise à jour, et alerte RM-05 en moins d'une minute.
7. **RM-08** (E4) : journal d'audit complet et non modifiable, même par un ADMIN.
8. **CI complète** (E4) : tests, JaCoCo ≥ 60 %, SonarCloud, OWASP, Trivy, publication GHCR.

---

## E1 — Cœur métier Jakarta EE

### Fonctionnalités F-01 à F-14

- [ ] **F-01** Créer, modifier, archiver un véhicule (immatriculation, type, capacité, kilométrage, agence)
- [ ] **F-02** Fiche chauffeur (permis et catégories, habilitations matières dangereuses, visite médicale)
- [ ] **F-03** Historique chronologique par véhicule (missions, maintenance, pleins, sinistres)
- [ ] **F-04** Documents PDF/JPG/PNG, 10 Mo max, stockés hors base, contrôle du type MIME (appui E4 pour S-15)
- [ ] **F-05** Recherche multicritère paginée (immatriculation, type, agence, statut, échéance documents) avec Criteria API
- [ ] **F-06** Calendrier de disponibilité véhicules/chauffeurs (repos, congés, immobilisations)
- [ ] **F-07** Création de mission en plusieurs étapes (client/marchandise, itinéraire, véhicule, chauffeur, confirmation) avec EJB `@Stateful`
- [ ] **F-08** Détection des conflits d'affectation (chevauchement véhicule ou chauffeur)
- [ ] **F-09** Liste d'attente des chauffeurs et réaffectation automatique (avec RM-01)
- [ ] **F-10** Rappels automatiques J-1 au chauffeur et au client (`@Schedule`)
- [ ] **F-11** Feuille de route (départ, étapes, arrivée, preuve de livraison signature/photo)
- [ ] **F-12** Contrôle de compatibilité chauffeur/véhicule/marchandise (avec RM-02)
- [ ] **F-13** Déclaration d'incident pendant la mission
- [ ] **F-14** Génération du bon de livraison en PDF

### Règles métier

- [ ] **RM-01** Mission non confirmée 12 h avant le départ libérée, proposée au premier chauffeur en liste d'attente (1 h pour accepter, sinon suivant) — Timer EJB, JMS, transaction JTA
- [ ] **RM-02** Affectation bloquée si permis/habilitation/document non conforme ; forçage du seul cas habilitation avec justification obligatoire + alerte au gestionnaire sinistres — EJB, Bean Validation personnalisée, JMS
- [ ] **RM-06** Max 9 h/jour et 56 h/semaine par chauffeur, pas de chevauchement ; max 5 demandes en attente par client ; validation manuelle 30 jours après 2 annulations tardives en 3 mois — EJB, JPQL, `@Version`
- [ ] **RM-07** Deux planificateurs, même véhicule, en simultané : une seule affectation réussit, message clair pour l'autre — verrouillage optimiste ou pessimiste JPA, démo à deux navigateurs

### Technologie (section 7)

- [ ] **JPA** : 15 entités ou plus, relations 1-1, 1-N, N-N, au moins 1 héritage `@Inheritance` (ex. `Vehicule → Camion, Utilitaire`), `@Embeddable`, requêtes nommées, Criteria API (F-05), pagination, `@Version`, callbacks `@PrePersist`
- [ ] **EJB** : `@Stateless` services métier, `@Stateful` création de mission (F-07), `@Singleton @Startup` cache des référentiels et tableau de bord (avec E2), `@Schedule` RM-01 et rappels, méthode `@Asynchronous`, transactions explicites `REQUIRED` / `REQUIRES_NEW` (l'intercepteur d'audit est chez E4)
- [ ] **DTO obligatoires** : aucune entité JPA exposée hors de la couche métier
- [ ] Architecture : une base pour le cœur, aucune table partagée avec les microservices

### Tests et livrables de E1

- [ ] `RM01Test`, `RM02Test`, `RM06Test`, `RM07Test`
- [ ] Tests unitaires du cœur (JUnit 5 + Mockito), contribution à la couverture JaCoCo ≥ 60 % sur le cœur métier
- [ ] Pages JSP de ses modules, à partir du gabarit de E2 (revues par E2)
- [ ] Rapport : partie cœur métier, diagramme de classes, diagramme de séquence RM-01 (avec E3)
- [ ] Appui à E4 : entités utilisateurs/agences/types de véhicules, données d'audit
- [ ] Appui à E2 : données et DTO du tableau de bord
- [ ] Appui à E3 : événements métier produits vers JMS (missions, retards)

---

## E2 — Couche web et temps réel

### Fonctionnalités F-28 à F-32

- [ ] **F-28** Carte des missions en cours, mise à jour temps réel à chaque position GPS reçue
- [ ] **F-29** Chat texte temps réel chauffeur/planificateur/client, historique rattaché à la mission
- [ ] **F-30** Indicateurs : taux d'utilisation, kilomètres, coût au kilomètre, consommation moyenne, retards, chiffre d'affaires
- [ ] **F-31** Filtres par agence, type de véhicule, chauffeur, période, avec graphiques
- [ ] **F-32** Export Excel et PDF du reporting

### Technologie (section 7)

- [ ] **Servlet** : contrôleur frontal ou contrôleurs par module (MVC), au moins 3 Filter (sécurité et en-têtes avec E4, journalisation, encodage), 1 Listener, upload multipart (F-04 avec E1)
- [ ] **JSP/JSTL** : aucun scriptlet Java, JSTL (`c:`, `fmt:`) et EL, au moins 1 tag personnalisé `.tag`, mise en page commune (en-tête, menu par rôle pour les 7 rôles), i18n français et anglais (`fmt:`)
- [ ] **WebSocket** : notifications temps réel (F-26, partie interface), suivi temps réel F-28 et chat F-29, connexion authentifiée
- [ ] **Tableau de bord** : cache `@Singleton @Startup` avec E1
- [ ] **S-09** Jeton CSRF sur tous les formulaires JSP (responsable sécurité : E4)
- [ ] **S-10** Échappement systématique des sorties (`c:out`, `fn:escapeXml`) contre le XSS (responsable sécurité : E4)
- [ ] Gabarit et composants d'interface communs utilisés par E1, E3, E4 pour les pages de leurs modules ; E2 relit toutes les pages

### Tests et livrables de E2

- [ ] Tests des contrôleurs, Filters, WebSocket, i18n, échappement XSS et CSRF
- [ ] Rapport : partie couche web, temps réel et reporting
- [ ] Vidéo de démonstration (≤ 5 min) : script et montage, avec la participation des 4
- [ ] Appui à E3 : interface des notifications (F-26/F-27 côté écran), pages maintenance/facturation
- [ ] Appui à E4 : pages d'administration et du journal d'audit

---

## E3 — Microservices et intégration

### Fonctionnalités F-15 à F-27

**maintenance-service**

- [ ] **F-15** Plans de maintenance par type de véhicule, pièces détachées en stock
- [ ] **F-16** Ordres de travail et immobilisation du véhicule
- [ ] **F-17** Alertes de maintenance planifiée et d'échéance des documents (avec RM-04)
- [ ] **F-18** Historique des interventions et de leurs coûts

**tracking-service**

- [ ] **F-19** Réception asynchrone des positions GPS simulées (toutes les 30 s par véhicule en mission) + simulateur GPS
- [ ] **F-20** Cycle de vie : PLANIFIEE → EN\_ROUTE → EN\_LIVRAISON → LIVREE → CLOTUREE
- [ ] **F-21** Saisie des pleins, calcul de consommation, signalement des anomalies (avec RM-05)

**billing-service**

- [ ] **F-22** Facture automatique à la clôture d'une mission (distance, poids, options)
- [ ] **F-23** Indemnisation sinistre via le service SOAP Assurance (avec RM-03)
- [ ] **F-24** Facture PDF, paiement (espèces, carte simulée, virement), suivi des impayés

**notification-service**

- [ ] **F-25** Consommation des événements métier (missions, retards, maintenances, factures)
- [ ] **F-26** Email (MailHog dans Docker), SMS simulé, notification temps réel dans l'interface (avec E2)
- [ ] **F-27** Historique des notifications par utilisateur, lu/non lu

### Règles métier

- [ ] **RM-03** Indemnisation selon la formule d'assurance, franchise et plafond annuel par véhicule ; si le SOAP Assurance est indisponible : statut EN\_ATTENTE\_ASSUREUR et recalcul ultérieur — JAX-WS client, circuit breaker, ordonnanceur
- [ ] **RM-04** Seuil de maintenance (10 000 km ou 6 mois) : immobilisation automatique en fin de mission + ordre de travail ; assurance ou contrôle technique expiré = jamais affectable — microservice maintenance, JMS ou RabbitMQ
- [ ] **RM-05** Consommation > +25 % de la moyenne ou arrêt non prévu > 30 min : notification au planificateur en moins de 1 minute, temps réel et email — topic JMS, WebSocket (avec E2)

### Technologie (section 7)

- [ ] **4 microservices métier ou plus**, une base de données par service, aucune table partagée
- [ ] **API Gateway** : point d'entrée unique, validation du jeton Keycloak avant routage (avec E4), identifiant de corrélation propagé (avec E4, D-14), rate limiting (avec E4, S-14)
- [ ] **Découverte de services** (Eureka ou Consul)
- [ ] **Configuration centralisée**
- [ ] **Circuit breaker et retry** (Resilience4j ou MicroProfile Fault Tolerance)
- [ ] **Health checks** sur chaque service (avec E4, D-12)
- [ ] **JMS** : au moins 1 queue (positions GPS) et 1 topic (événements métier), consommateurs MDB, messages persistants, file d'erreur DLQ
- [ ] **JAX-RS** : API REST documentées OpenAPI/Swagger, codes HTTP corrects, DTO (jamais d'entité exposée), `ExceptionMapper` centralisé, versionnement `/api/v1`
- [ ] **JAX-WS** : service SOAP « Assurance » exposé dans un conteneur séparé + client dans billing-service, WSDL livré
- [ ] Communication synchrone REST (SOAP pour l'Assurance), asynchrone JMS ou RabbitMQ
- [ ] Chaque composant dans son propre conteneur Docker (Dockerfiles avec E4, D-09)

### Tests et livrables de E3

- [ ] `RM03Test`, `RM04Test`, `RM05Test`
- [ ] Tests unitaires et d'intégration des microservices (Testcontainers ou Arquillian)
- [ ] Documentation d'API OpenAPI/Swagger par service, WSDL, collection Postman (responsable)
- [ ] Rapport : partie microservices et intégration, diagramme de séquence RM-03
- [ ] Pages JSP de ses modules, à partir du gabarit de E2
- [ ] Appui à E1 : consommateurs/producteurs JMS côté cœur
- [ ] Appui à E2 : flux de positions et d'événements pour la carte et les notifications

---

## E4 — Sécurité et DevOps

### Fonctionnalités F-33 à F-35 et règle RM-08

- [ ] **F-33** Gestion des utilisateurs, rôles, agences, types de véhicules
- [ ] **F-34** Journal d'audit consultable et exportable (qui, quoi, quand, adresse IP)
- [ ] **F-35** Délégation temporaire de gestion d'agence entre planificateurs (1 à 30 jours, tracée dans l'audit)
- [ ] **RM-08** Toute lecture/modification des données personnelles d'un chauffeur ou d'un historique de positions tracée ; journal non modifiable, même par un ADMIN — intercepteur EJB ou CDI, table en insertion seule

### Sécurité S-01 à S-18 (responsable des 18, appuis indiqués)

- [ ] **S-01** Keycloak fournisseur d'identité, realm `fleettrack`, OpenID Connect
- [ ] **S-02** Cœur Jakarta EE sécurisé (Jakarta Security), `@DeclareRoles` / `@RolesAllowed` sur les EJB
- [ ] **S-03** Microservices en serveurs de ressources OAuth2 : validation JWT (signature, expiration, audience)
- [ ] **S-04** Appels service-à-service en `client_credentials`, rôle technique dédié
- [ ] **S-05** Politique de mot de passe (12 caractères min.), verrouillage après 5 échecs dans Keycloak ; BCrypt ou PBKDF2 pour tout compte local
- [ ] **S-06** RBAC côté serveur conforme aux 7 rôles (masquer un bouton ne suffit pas)
- [ ] **S-07** Contrôle par propriété : planificateur limité à son agence ou aux agences déléguées ; accès direct par URL → 403 journalisé
- [ ] **S-08** Filtrage des champs d'API selon le rôle (le comptable ne reçoit ni GPS ni données personnelles chauffeurs) — appui E1/E3 sur leurs DTO
- [ ] **S-09** CSRF sur les formulaires JSP — mise en œuvre E2, vérification E4
- [ ] **S-10** Anti-XSS par échappement — mise en œuvre E2, vérification E4
- [ ] **S-11** Requêtes paramétrées uniquement, aucune concaténation JPQL/SQL — relecture des 4
- [ ] **S-12** En-têtes de sécurité par Filter (CSP, X-Content-Type-Options, X-Frame-Options, HSTS) — avec E2
- [ ] **S-13** HTTPS au point d'entrée (certificat auto-signé accepté), cookies HttpOnly, Secure, SameSite
- [ ] **S-14** Rate limiting Gateway : 100 requêtes/minute/utilisateur sur les API publiques — avec E3
- [ ] **S-15** Upload : type réel vérifié, taille, renommage aléatoire, stockage hors racine web — avec E1/E2
- [ ] **S-16** Aucun secret dans Git : `.env` ignoré, `.env.example` fourni, GitHub Secrets pour la CI
- [ ] **S-17** Journal d'audit conforme RM-08
- [ ] **S-18** Scan de dépendances CI sans vulnérabilité critique non justifiée

### DevOps D-01 à D-14

- [ ] **D-01** Dépôt GitHub (monorepo) créé semaine 1, enseignant collaborateur
- [ ] **D-02** Branches `main` protégée, `develop`, `feature/F-xx-description`, `fix/...`
- [ ] **D-03** Fusion uniquement par Pull Request, au moins 1 relecture approuvée, CI au vert, aucun push direct sur `main`
- [ ] **D-04** Commits conventionnels (`feat:`, `fix:`, `test:`, `docs:`, `ci:`) référençant l'issue
- [ ] **D-05** Backlog GitHub Issues + Kanban GitHub Projects, 1 issue par fonctionnalité F-xx assignée
- [ ] **D-06** Tags `v0.1.0`, `v0.2.0`, `v1.0.0` avec notes de version (dates adaptées aux 2 semaines)
- [ ] **CI&#32;`ci.yml`** à chaque PR et push sur `develop` : compilation Maven de tous les modules, tests unitaires et d'intégration (Testcontainers), JaCoCo avec échec sous 60 %, SonarCloud (quality gate), OWASP Dependency-Check et Trivy
- [ ] **D-07** `release.yml` sur tag `v*` : images Docker taguées version + SHA, publiées sur GHCR
- [ ] **D-08** `docker-compose.prod.yml` utilisant les images publiées, sans reconstruction
- [ ] **D-09** Dockerfile multi-stage par service (build Maven, JRE légère), utilisateur non root — gabarit E4, chaque propriétaire l'applique à son service
- [ ] **D-10** `docker-compose.yml` : healthchecks, `depends_on` sur la santé, volumes nommés, réseaux séparés (frontend, backend, data)
- [ ] **D-11** Données de démonstration au démarrage : 5 agences, 40 véhicules, 50 chauffeurs, 100 clients, 1 compte par rôle
- [ ] **D-12** Santé et métriques sur chaque service (Actuator ou MicroProfile Health/Metrics) — avec E3
- [ ] **D-13** Prometheus + Grafana dans le Compose, au moins 1 tableau de bord (requêtes/s, latence, erreurs, taille des files JMS)
- [ ] **D-14** Logs structurés JSON, identifiant de corrélation propagé par le Gateway — avec E3
- [ ] Objectif final : `docker compose up -d` sur machine vierge après copie de `.env.example` en `.env`

### Tests et livrables de E4

- [ ] `RM08Test`
- [ ] Tests de sécurité : appel API sans jeton, jeton expiré, jeton d'un autre rôle, accès par URL à une autre agence (403)
- [ ] README.md (responsable) : présentation, schéma d'architecture, lancement, URL de chaque service, comptes de test par rôle, répartition des membres, badges CI, lien vidéo
- [ ] Rapport : parties sécurité, DevOps, diagramme de déploiement
- [ ] Pages JSP d'administration et d'audit, à partir du gabarit de E2
- [ ] Appui à E3 : infrastructure Gateway/découverte dans Docker, CI des microservices

---

## Tâches communes aux 4 (obligatoires pour chacun)

- [ ] Écrire les tests de son bloc ; au moins 1 test par règle métier de son bloc
- [ ] Relire au moins 30 % des Pull Requests des autres
- [ ] Savoir expliquer et modifier le code des 4 blocs (soutenance individuelle avec modification en direct, coefficient individuel de 0,5 à 1,2)
- [ ] Rapport technique 15–25 pages : sa partie + bilan individuel d'une demi-page ; diagramme de cas d'utilisation fait ensemble
- [ ] Déclarer l'utilisation d'outils d'IA dans le rapport ; comprendre et savoir modifier chaque ligne rendue
- [ ] Commits réguliers et répartis sur les 2 semaines (quelques commits massifs avant l'échéance : jusqu'à −2 points)
- [ ] Participer à la vidéo de démonstration et à la répétition de soutenance
- [ ] Respecter l'architecture : base par microservice, DTO partout, REST/SOAP en synchrone, JMS/RabbitMQ en asynchrone, un conteneur par composant ; tout écart justifié dans le rapport

## Livrables finaux et leur responsable

| Livrable | Responsable | Appui |
| --- | --- | --- |
| Dépôt GitHub complet (code, Dockerfiles, compose, `.env.example`, workflows) | E4 | Tous |
| README.md complet + lien vidéo | E4 | Tous |
| OpenAPI/Swagger par service, WSDL, collection Postman | E3 | E1 (API du cœur) |
| Rapport technique 15–25 pages (PDF) | Chacun sa partie | E4 assemble |
| Vidéo de démonstration ≤ 5 min | E2 | Tous |
| Images publiées sur GHCR | E4 | E3 |
| Tag final `v1.0.0` | E4 | Tous |

## Bonus (optionnel, jusqu'à +2 points — seulement si tout le reste est terminé)

- Logs centralisés Loki ou ELK — E4
- Déploiement Kubernetes (Minikube/Kind), manifests ou Helm — E4 + E3
- Tracing distribué OpenTelemetry + Jaeger/Zipkin — E3 + E4
- Déploiement automatique sur VM cloud depuis GitHub Actions — E4

## Ordre d'exécution sur 2 semaines (sans rien retirer)

| Jours | E1 | E2 | E3 | E4 |
| --- | --- | --- | --- | --- |
| J1 | Modèle de données, entités JPA | Gabarit JSP, i18n, tag | Squelettes microservices, Gateway, Eureka | Repo, backlog, branches, Keycloak, squelette Docker + CI |
| J2 | F-01 à F-05, DTO | Filters, menu par rôle, premières pages | Config centralisée, JMS queue/topic, DLQ | RBAC, JWT, `.env.example`, healthchecks |
| J3–J4 | F-06 à F-10, RM-02, RM-06 | Pages missions/véhicules/chauffeurs, CSRF, XSS | tracking + notification, simulateur GPS, F-19 à F-21, F-25 à F-27 | S-06, S-07, audit RM-08, F-33, données de démo |
| J5–J6 | F-11 à F-14, F-09, RM-01, RM-07 | F-28 carte, F-29 chat, WebSocket | maintenance F-15 à F-18, RM-04 ; billing F-22 à F-24, SOAP, RM-03, RM-05 | F-34, F-35, S-12 à S-15, Dockerfiles, réseaux |
| J7 | Intégration parcours complet, corrections | Notifications interface F-26 | Circuit breaker/retry, OpenAPI, Postman | Prometheus/Grafana, logs JSON, corrélation |
| J8–J9 | Tests RM01/02/06/07, JaCoCo cœur | F-30 à F-32 tableau de bord, exports, tests web | Tests RM03/04/05, Testcontainers | Tests RM08 + sécurité, SonarCloud, OWASP, Trivy, `release.yml`, GHCR |
| J10 | Gel des fonctionnalités, corrections d'intégration pour les 4 ; test `docker compose up` sur machine propre |  |  |  |
| J11–J12 | Rapport : chacun sa partie + bilan individuel ; README ; documentation d'API ; vérification sécurité en conditions réelles |  |  |  |
| J13 | Vidéo de démo, répétition de soutenance (chacun présente aussi un bloc qui n'est pas le sien) |  |  |  |
| J14 | Dernières corrections, tag `v1.0.0`, vérification finale : aucun secret dans l'historique Git, dépôt complet |  |  |  |

Règles d'équipe pendant les 2 semaines : stand-up de 15 minutes chaque matin, intégration testée chaque soir avec `docker compose up`, aucune branche de plus d'un jour, PR relues le jour même.