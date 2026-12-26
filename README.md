# Projet SPIN prêt pour Visual Studio Code (Windows)

## Prérequis
SPIN et GCC doivent déjà être installés et accessibles dans le `PATH`.

Dans le terminal VS Code, vérifiez :
```powershell
spin -V
gcc --version
```

## Ouvrir le projet
1. Décompressez le ZIP.
2. Dans VS Code, faites **File > Open Folder** et ouvrez `Projet_SPIN_VSCode`.
3. Ouvrez **Terminal > Run Task** pour choisir une tâche.

## Tâches disponibles
- `SPIN: Simuler le modele correct` : lance une simulation interactive détaillée.
- `SPIN: Verifier le modele correct` : génère le vérificateur, compile `pan.exe` et lance la vérification.
- `SPIN: Verifier le modele avec erreur` : vérifie le modèle volontairement incorrect ; une violation d'assertion est attendue.
- `SPIN: Rejouer le contre-exemple` : rejoue la trace d'erreur si le fichier `.trail` correspondant existe.

Raccourci : `Ctrl + Shift + B` lance la tâche de build par défaut, c'est-à-dire la vérification du modèle correct.

## Important
Les commandes de vérification utilisent PowerShell et sont configurées pour Windows.
SPIN génère `pan.c` et les fichiers de trace dans le dossier du projet. La tâche avec erreur compile le vérificateur sous le nom `pan_erreur.exe` pour ne pas écraser `pan.exe`.

Une vérification sans erreur signifie que SPIN n'a pas trouvé de violation dans ce modèle et selon ses hypothèses ; cela ne prouve pas que tous les réseaux réels sont exempts de défauts.

# islem
