
COMPILATION AUTOMATIQUE SUR GITHUB (SANS INSTALLER GODOT SUR WINDOWS)
=====================================================================

Le dossier .github/workflows contient un workflow qui compile un APK de
débogage Android dans GitHub Actions.

ÉTAPES
1. Crée un compte sur https://github.com/ si nécessaire.
2. Crée un nouveau dépôt (repository) vide, par exemple car-parking-admin.
3. Décompresse ce ZIP sur ton PC.
4. Dans le dépôt GitHub, utilise Add file > Upload files et dépose TOUS les
   fichiers du dossier du projet (y compris le dossier caché .github).
   Important : vérifie que .github/workflows/build-android.yml est bien présent
   dans le dépôt et que project.godot est à la racine.
5. Valide l'envoi avec Commit changes sur la branche main.
6. Ouvre l'onglet Actions du dépôt.
7. Sélectionne "Build Car Parking Admin APK", puis "Run workflow" si le
   lancement automatique n'a pas démarré.
8. Attends que l'exécution soit terminée en vert.
9. Ouvre l'exécution réussie et télécharge l'artefact
   "CarParkingAdmin-APK". Le ZIP d'artefact contient CarParkingAdmin.apk.

À SAVOIR
- La compilation cloud nécessite un compte GitHub et une connexion Internet.
- Le résultat est un APK de test/debug, pas une version Play Store signée
  avec une clé privée personnelle.
- Le workflow utilise une image de compilation Godot CI 4.4.1. Si la version
  du projet est changée, adapte la version de l'image pour correspondre.
- Ne publie jamais de mot de passe, clé de signature ou secret dans le dépôt.
- Le compte admin inclus dans le prototype est local et de démonstration.
