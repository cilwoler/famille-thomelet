# V1.2 — humeurs configurables et pages ergonomiques

## Installation
Remplacer dans le MÊME dossier GitHub de l’application : index.html, app.js, app.css et sw.js. Faire le commit, attendre le déploiement et recharger. AUCUN SQL à exécuter ; ne pas relancer les scripts 01/02. La configuration et les données Supabase sont conservées. Fermer tous les onglets et l’application installée puis rouvrir si la PWA conserve le service worker ancien.

## Humeurs
Réglages > Humeurs disponibles, connecté comme propriétaire.
- Ajouter une humeur avec libellé français, anglais et emoji.
- Identifiant stable facultatif à la création : automatiquement généré si vide. Il n’est pas modifiable ensuite.
- Modifier les libellés et l’emoji, déplacer les choix et retirer un choix.
- Le retrait ne supprime ni ne réécrit les humeurs déjà enregistrées : elles restent proposées comme valeur historique au membre concerné.
- Bouton pour ajouter les choix de l’application originale sans supprimer les choix actuels (déduplication sur ID, pas sur libellé).
- Sauvegarde dans la configuration partagée existante, visible sur les autres appareils après synchronisation. Aucun changement de schéma SQL.
- Seul le propriétaire peut modifier ce catalogue ; les membres ayant droit d’édition peuvent toujours changer leur propre statut dans l’interface.

## Pages revues selon les captures
- Tâches : formulaire directement dans la page, affectation, échéance, cases à cocher, filtres Toutes/À faire/Terminées. Édition détaillée conservée en modale.
- Courses : formulaire direct, quantités, cases à cocher et suppression des cochés.
- Calendrier : grandes cases, repères d’événements, jour sélectionné et formulaire d’ajout directement sous son détail.
- Planning : formulaire direct au-dessus de la semaine et cartes d’événements compactes.
- Menus : une carte compacte par jour, midi/soir côte à côte sur PC et empilés sur mobile, sauvegarde au changement du champ.
- Style crème, cartes arrondies et météo conservés. Libellés FR/EN et droits préservés.
- Les formulaires conservent leurs valeurs en cas d’erreur ; la navigation demande confirmation si une saisie non enregistrée est détectée. Le rafraîchissement automatique est suspendu pour ne pas effacer cette saisie. Pas de sauvegarde durable des brouillons à la fermeture du navigateur.

## Téléphone — pas encore validé sur appareil réel
Les captures générées à 390px dans Chromium sont des simulations avec données fictives. Elles ne valident ni Safari/iOS ni Android, le clavier virtuel, les sélecteurs natifs de dates, la réception ntfy ou l’installation PWA.

Premier essai conseillé dans Safari/Chrome avant installation :
1. Connexion et changement FR/EN.
2. Défilement horizontal des onglets.
3. Humeur et note sur l’accueil.
4. Ajout d’une tâche avec échéance, case de réalisation.
5. Sélection d’une date et ajout d’événement.
6. Menus midi/soir, achats et météo.
7. Affichage du clavier sans masquer le champ ni le bouton.
8. Ensuite seulement : installation sur écran d’accueil et réception ntfy.

Le format affiché des champs date/heure dépend aussi du navigateur et du système (les aperçus headless peuvent afficher mm/dd/yyyy ou AM/PM malgré une interface française). Les valeurs enregistrées utilisent les formats ISO et le fuseau configuré.

## Limites restantes
- Références d’affectation encore stockées en texte ; renommer un membre ne met pas à jour les anciennes affectations.
- Les changements de données déclenchent généralement un rechargement complet après succès ; plusieurs saisies rapides dans des champs autosave différents peuvent demander de réessayer ou de synchroniser. Une file d’attente fine par champ reste à améliorer.
- Les rôles autorisent les éditeurs à modifier les humeurs de l’ensemble des membres, pas uniquement un membre lié au compte Auth.
- Import JSON toujours aperçu, pas restauration complète ; hors ligne, pas d’écriture.
- Aucune nouvelle validation SQL, Supabase/Auth, météo réelle ou ntfy réelle effectuée par l’assistant.
