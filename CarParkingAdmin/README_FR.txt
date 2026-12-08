CAR PARKING ADMIN — PROTOTYPE ANDROID 3D
==========================================

Ce dossier contient un prototype de jeu 3D original inspiré des jeux de
stationnement automobile. Il ne contient aucun élément extrait de Car
Parking Multiplayer.

CONTENU
- Scène 3D avec voiture, parking, éclairage et caméra suiveuse.
- Commandes tactiles à l'écran : direction, accélération et marche arrière.
- Fenêtre de connexion administrateur.
- Base de départ Godot 4, export Android à configurer.

IMPORTANT — COMPTE ADMIN
Dans scripts/main.gd, les identifiants de démonstration sont :
  identifiant : admin
  mot de passe : CHANGE_THIS_PASSWORD

Change ce mot de passe avant toute démonstration. Cette authentification
est uniquement locale et sert à tester l'interface. Elle n'est PAS sécurisée
pour un vrai jeu en ligne : un système réel doit vérifier les droits côté
serveur, stocker les mots de passe sous forme hachée et journaliser les actions.

OUVRIR LE PROJET
1. Installer Godot 4.x depuis https://godotengine.org/
2. Lancer Godot, choisir Importer, puis sélectionner project.godot.
3. Lancer le projet avec F6 ou F5.

CRÉER UN APK
1. Dans Godot, installer les modèles d'exportation correspondant à la version
   de Godot utilisée (Editor > Manage Export Templates).
2. Installer/configurer le SDK Android et le JDK selon la documentation Godot.
3. Project > Export > Add... > Android.
4. Configurer le nom du paquet (ex. com.example.carparkingadmin).
5. Choisir un keystore de signature pour une version distribuable.
6. Exporter le projet en APK.

LIMITES DU PROTOTYPE
C'est un point de départ jouable, pas un jeu commercial fini. Il reste à
ajouter notamment : physique de véhicule, collisions, sons, menus garage,
plusieurs véhicules, sauvegarde, optimisation mobile, tests sur appareils,
et éventuellement un backend sécurisé pour les comptes et les fonctions admin.

LICENCE / MARQUE
Projet original de démonstration. Ne pas utiliser les marques, logos, modèles
ou ressources protégés d'un jeu tiers sans autorisation.
