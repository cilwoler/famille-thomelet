# V1.2.1 — catégories d’événements configurables

Remplacer index.html, app.js, app.css et sw.js dans le même dossier GitHub. Aucun SQL, aucune suppression de données. Attendre le déploiement et recharger ; fermer les onglets/application PWA si l’ancienne version reste en cache.

## Configurer les catégories
Réglages > Catégories d’événements, comme propriétaire. Un lien Gérer les catégories est également disponible dans Planning et Calendrier.
- Ajouter avec libellés FR/EN et emoji facultatif.
- Identifiant stable automatiquement généré si vide, non modifiable ensuite.
- Modifier les libellés/emoji, réordonner, retirer des choix.
- Les événements existants ne sont pas réécrits : une catégorie retirée reste affichée et sélectionnable comme valeur historique lors de leur modification.
- Les libellés modifiés s’appliquent aux événements stockant l’identifiant correspondant. Les anciennes valeurs textuelles restent inchangées.
- La liste est sauvegardée dans la configuration Supabase existante et partagée après synchronisation.

## Utiliser les catégories
Sélecteur dans le formulaire direct du Planning, dans l’ajout rapide du Calendrier et dans Modifier un événement. La première catégorie configurée sert de choix initial pour un nouveau formulaire. Si la liste est vide, Sans catégorie est proposé (valeur vide). Les catégories sont affichées dans les cartes détaillées du Planning et du jour sélectionné.

Tests locaux JS/DOM simulé effectués. Aucun test réel Supabase de sauvegarde, ni validation iOS/Android. Cette mise à jour ne change pas les protections d’accès déjà déployées.
