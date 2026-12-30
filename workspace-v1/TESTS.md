# Contrôles locaux V1

PASS : syntaxe app.js et sw.js avec node --check.
PASS : clés FR/EN identiques.
PASS : validation de configuration, modules dupliqués, secret et fuseau invalide rejetés.
PASS : conversion Europe/Paris en hiver et été, heure inexistante DST rejetée, date d’événement à minuit.
PASS : texte potentiellement HTML conservé comme texte.
PASS : chemins de rendu de tous les modules en français et anglais, puis certains chemins en lecteur.
PASS : IDs DOM, assets manifest, absence innerHTML/eval, structure du script de bascule.

Tests de rendu : simulation DOM minimale dans Node, pas un vrai navigateur. Pas de requêtes externes, aucun test d’Auth réel, CRUD Supabase, RLS, SQL PostgreSQL, ntfy, installation PWA, Safari/iOS ou Android. Pas de garantie de bon fonctionnement intégré avant tests utilisateur.

Pour reproduire dans le dossier : `node --check app.js`, `node --check sw.js`, `node test-local.js`.
