# Espace partagé — V1 de test FR / EN

Version initiale de test, pas une version validée pour la production ou l’usage professionnel Siemens. Fichiers créés dans My Files (personal_files). Aucune modification distante effectuée par l’assistant.

## État de la base
Le diagnostic partagé confirme que les quatre tables pw_, leurs politiques, fonctions, triggers et index sont présents, et que ton compte est propriétaire de foyer_thomelet. La migration 01 ne doit PAS être relancée. Ce diagnostic ne vérifie pas le contenu de la configuration ni le nombre de membres ; la nouvelle application le révélera au chargement.

## Déployer sans toucher au dépôt actuel
1. Conserver les exports récents et idéalement une sauvegarde complète. Les exports de lignes ne suffisent pas à restaurer les politiques et paramètres.
2. Dans GitHub, créer un dossier `workspace-v1` dans le dépôt existant (ou un dépôt de test). Déposer les fichiers de ce package dans ce dossier. Conserver les noms et chemins relatifs. Ajouter `.nojekyll` si nécessaire.
3. Ouvrir l’URL HTTPS GitHub Pages du dossier. Ce fichier ne se lance pas par double clic file://. Les fichiers `app.js`, `app.css`, manifest, service worker et icônes doivent être accessibles.
4. Saisir l’URL Supabase et la clé PUBLIQUE anon/publishable dans l’écran de connexion. Ni service_role ni clé secrète. Ces deux paramètres sont mémorisés sur l’appareil ; ils ne sont pas inclus dans l’export métier.
5. Se connecter avec l’adresse et le mot de passe du compte Auth dont l’UID a été fourni. Le mot de passe n’est pas enregistré par notre formulaire ; le SDK Supabase stocke la session sur le navigateur. Éviter les appareils partagés et se déconnecter.
6. Vérifier le chargement de l’espace, des membres, événements, tâches, menus et réglages, puis tester le switch FR/EN.
7. SEULEMENT APRÈS cette connexion réussie, exécuter TOUT `02-bascule-securite.sql` une fois dans SQL Editor, rôle postgres. Ce script est transactionnel, ne supprime pas les données métier et retire les policies ouvertes. L’ancienne application anonyme cessera de fonctionner. Prévoir la bascule de tous les appareils.
8. Recharger la nouvelle interface et tester les opérations autorisées puis les refus d’accès. Partager la cellule cutover_result et les erreurs éventuelles. Ne pas réouvrir les policies ALL true comme solution de dépannage.

## Fonctions incluses
- Accueil, statuts/messages des membres, événements à venir, tâches ouvertes, menu du jour et météo optionnelle.
- Planning hebdomadaire, calendrier mensuel et ajout sur la date choisie.
- Événements avec fin, lieu, catégorie et personne ; ajout, modification et suppression.
- Tâches affectées avec échéance, modification, suppression et terminer/rouvrir.
- Achats avec quantités, modification, cocher/décocher, suppression unitaire et nettoyage des cochés.
- Modèle récurrent de menus midi/soir, enregistrement au changement du champ. Il ne constitue pas un historique daté.
- Notes ; lecture des notes du JSON historique et récupération explicite des notes absentes. Les anciennes tâches/événements/achats ne sont PAS migrés automatiquement.
- Membres : ajouter, modifier, couleur, archiver/réactiver. Archivage plutôt que suppression pour conserver l’historique.
- Configuration partagée via éditeur JSON réservé au propriétaire : libellés FR/EN, ordre et visibilité des modules, statuts/catégories, météo, début de semaine, fuseau et couleur.
- Connexion Auth, liste des espaces autorisés, FR/EN avec préférence locale, actualisation manuelle et au retour sur la page.
- Export JSON métier ; aperçu de JSON importé uniquement, sans écriture en base. Ce n’est PAS une restauration complète.
- ntfy après écritures confirmées, avec contrôle HTTP. Notifications minimales sans titres/contenus de données ; changements réalisés hors de l’application non notifiés.

## Réglages de départ
Les libellés personnalisés se trouvent dans `labels.fr` et `labels.en`. Les données saisies ne sont pas traduites. Les humeurs et catégories historiques restent disponibles même si elles ne figurent pas dans les nouveaux catalogues.

La météo est désactivée au départ. Dans la configuration : `weather.enabled=true`, coordonnées latitude/longitude et locationLabel. Les horodatages d’événements sont affichés dans le fuseau configuré ; les valeurs des formulaires sont converties dans ce fuseau. Une heure inexistante lors du changement d’heure est refusée ; une heure ambiguë de retour à l’heure d’hiver ne permet pas encore de choisir les deux occurrences.

Pour ntfy : config partagée `notifications.enabled=true`, puis enregistrer le topic dans les réglages locaux de chaque appareil qui modifie les données. Utiliser Tester et vérifier la réception dans l’app ntfy iOS/Android. Un topic aléatoire n’est pas une authentification. Ne pas y envoyer de données personnelles/sensibles. Les notifications ne sont pas garanties en arrière-plan ; pas de file d’attente serveur ou de retry durable dans cette V1.

## Limites à connaître
- Configuration fonctionnelle via JSON, pas encore un assistant visuel complet. Manifest et icônes PWA statiques ; changer appName ne renomme pas une installation existante.
- La nouvelle table des membres est indépendante ; renommer un membre ne remplace pas automatiquement son ancien nom dans les affectations historiques, qui restent des textes. Une migration vers des références stables reste à réaliser.
- Un clic par opération ; pas de suppression en masse transactionnelle : le nettoyage des achats s’arrête à la première erreur et conserve le reste.
- Conflits contrôlés par version pour les tables pw_ et updated_at pour les tables historiques. Erreur si aucune ligne affectée. Pas de verrouillage global ni de coordination inter-onglets. Les formulaires restent ouverts en cas d’échec.
- Service worker : cache des fichiers statiques seulement, JAMAIS des réponses Supabase/Auth ou des données métier. Pas de sauvegarde ni de synchronisation hors ligne. Le SDK CDN doit être disponible ; le cache statique ne garantit pas un lancement hors ligne complet.
- Gestion des comptes et droits supplémentaires via Supabase/SQL, pas depuis l’application. Aucun partage libre ni inscription propriétaire automatique. Création/suppression d’espace non proposée.
- Session gérée par Supabase JS via CDN version épinglée. Dépendance à jsDelivr, Supabase, ntfy et Open-Meteo. Pas de pipeline de build ou de CSP stricte dans ce package.
- Les nouvelles tables ont des FK restrictives. La suppression d’un foyer/propriétaire doit être traitée explicitement en SQL, pas au hasard.
- Avant la phase 02, les anciennes données restent ouvertes malgré la connexion dans le frontend. L’isolation effective dépend de la bascule RLS, pas des filtres de l’interface.

## Tests effectués / restant à faire
Effectués ici : node --check pour les JS, contrôles statiques DOM/sécurité/configuration, tests unitaires de traduction, validations et conversions de dates. Aucun test Supabase/ntfy/GitHub réel, aucune exécution SQL par l’assistant et aucun test navigateur iOS/Android. Cette V1 doit être testée avant adoption.

À réaliser : connexion propriétaire, déconnexion/reconnexion, CRUD de chaque module, erreur réseau sans perte de saisie, conflit de deux onglets, FR/EN, interface 360px et clavier PC, installation iOS/Android, réception ntfy, accès anonyme refusé, compte sans accès refusé, rôle viewer sans écriture, changement d’espace sans données anciennes, récupération des notes historiques et vérification de l’export sans secrets.
