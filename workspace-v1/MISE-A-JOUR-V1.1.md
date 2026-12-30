# V1.1 — accueil et météo

Mise à jour frontend seulement. AUCUNE migration SQL à exécuter et ne pas relancer les scripts 01/02 déjà exécutés.

## Installation
Dans le même dossier GitHub que la V1, remplacer index.html, app.js, app.css et sw.js par les fichiers de cette version. Les autres fichiers web peuvent aussi être remplacés ; ils sont conservés. Garder le même chemin pour conserver les préférences et sessions. Attendre le déploiement GitHub Pages puis recharger. En PWA, fermer tous les onglets et l’application puis rouvrir pour permettre au service worker en attente de s’activer. Si le cache reste ancien, utiliser le navigateur pour tester et vider les données du site uniquement en dernier recours (cela efface aussi la session et les préférences locales).

## Météo
La V1 masquait la météo parce que la configuration de préparation contenait weather.enabled=false. La V1.1 affiche toujours une carte météo sur l’accueil, y compris pour expliquer sa désactivation.

Connecté comme propriétaire : Accueil > Configurer la météo, ou Réglages > Météo. Albi et ses coordonnées sont préremplies pour retrouver le lieu de l’ancienne application. Vérifier la ville, cocher Activer la météo et Enregistrer. Ce bouton modifie uniquement la configuration partagée de l’espace. Pas de SQL ni d’édition JSON nécessaires. Autre ville : renseigner son libellé et ses coordonnées. Pas de géocodage automatique dans cette version.

La météo activée affiche température, état du ciel, minima/maxima et vent. La localisation n’est pas prélevée automatiquement sur l’appareil. L’appel Open-Meteo se fait depuis le navigateur ; si le réseau/service refuse la requête, la carte affiche indisponible et permet de réessayer.

## Accueil — organisation de la capture de référence
- Style chaleureux : fond crème, cartes blanches arrondies, bordures discrètes.
- Bandeau météo au-dessus des onglets : état du ciel, température, minima/maxima et vent.
- Humeur & état du jour avec quatre colonnes sur grand écran, deux sur téléphone (une sur très petit écran).
- Statut et note modifiables directement, sans ouvrir une modale ; les mises à jour existantes ne réécrivent que le champ changé.
- Trois cartes : prochains rendez-vous, tâches en cours, menu du jour, avec raccourcis vers les onglets.
- Sur téléphone, les cartes de synthèse s’empilent.
- Pas d’indicateurs supplémentaires ni de barre d’ajouts rapides sur l’accueil : priorité à la référence fournie.
- Respect des droits et de la visibilité des modules. Le titre reste configurable ; aucun nom familial n’est ajouté par défaut.

## Vérifications
Tests locaux de syntaxe et simulation DOM en FR/EN. Aucun test intégré Supabase, Open-Meteo, GitHub Pages, iOS ou Android effectué par l’assistant. La nouvelle configuration météo est enregistrée seulement après action du propriétaire, pas automatiquement au chargement.
