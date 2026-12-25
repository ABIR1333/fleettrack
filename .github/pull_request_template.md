## Ce qui est fait

<!-- Décrire le changement en quelques lignes. Lier l'issue : Closes #12 -->

Closes #

## Fonctionnalités / règles concernées

<!-- Ex. F-07, RM-01 -->

## Comment tester

<!-- Étapes pour vérifier manuellement, comptes/rôles utilisés -->

## Vérifications

- [ ] La CI est au vert
- [ ] Les tests du bloc concerné passent (dont le `RMxxTest` si une règle métier est touchée)
- [ ] Aucun secret dans le code ni dans les commits
- [ ] Aucune entité JPA exposée hors de sa couche (DTO utilisés)
- [ ] Le contrôle d'accès est fait côté serveur (rôle + propriété de la ressource)
