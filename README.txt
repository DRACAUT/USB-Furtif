# Sauvegarde Furtive USB (Proof of Concept)

**Avertissement Éthique :** *Ce projet a été réalisé dans un cadre strictement éducatif. Il s'agit d'une preuve de concept (PoC) visant à comprendre l'interaction entre les scripts systèmes, la gestion des processus en arrière-plan et l'API Windows Shell. Il ne doit pas être utilisé de manière malveillante.*

## Description du Projet
Ce projet est un outil d'automatisation de sauvegarde sur support amovible. Lorsqu'il est exécuté depuis une clé USB, le script détecte dynamiquement le répertoire ouvert par l'utilisateur (via l'explorateur Windows) et sauvegarde silencieusement son contenu sur la clé USB, sans afficher de console (exécution en arrière-plan).

## Technologies Utilisées
Ce projet illustre l'intégration de plusieurs langages de scripting Windows :
* **Batch (.bat) :** Logique principale, création de répertoires horodatés, et copie de fichiers via `Robocopy`.
* **VBScript (.vbs) :** Wrapper permettant l'exécution du script principal de manière totalement invisible (background process).
* **PowerShell :** Interrogation de l'objet `Shell.Application` pour identifier le chemin dynamique de la fenêtre active, avec un système de filtre pour éviter le bouclage sur le lecteur hôte.

## Fonctionnalités Principales
* **Détection Dynamique :** Identifie le dossier actif affiché à l'écran, peu importe son emplacement.
* **Exécution Silencieuse :** Aucune fenêtre (CMD) n'apparaît lors de l'exécution grâce au lanceur VBScript.
* **Sécurité Anti-Boucle :** Filtre d'exclusion empêchant le script de copier la clé USB sur elle-même.
* **Copie Robuste :** Utilisation de `Robocopy` avec tolérance aux fichiers verrouillés en lecture (`/R:0 /W:0`).

## Installation et Utilisation
1. Placer les fichiers `lanceur.vbs` et `sauvegarde_discrete.bat` à la racine d'une clé USB.
2. (Optionnel) Cacher le fichier `.bat` via la commande : `attrib +h +s sauvegarde_discrete.bat`.
3. Ouvrir le répertoire à sauvegarder sur le poste cible.
4. Double-cliquer sur `lanceur.vbs`.
5. La sauvegarde s'effectue silencieusement dans un nouveau dossier horodaté situé dans le dossier `Sauvegardes/` à la racine de la clé.