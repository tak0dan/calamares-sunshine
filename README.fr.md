[English](README.md) | [Українська](README.uk.md) | [Español](README.es.md) | [Français](README.fr.md)

# calamares-sunshine

[Calamares](https://calamares.io) 3.4.2 avec les correctifs et modules de [Sunshine OS](https://github.com/tak0dan/SunshineOS).
Il remplace `calamares` (`provides=calamares`, `conflicts=calamares`) ; ne l'installez donc que si vous voulez ces changements.

Correctifs (`patches/`) : la légende des partitions utilise la couleur de texte du thème, la page swap reçoit la taille de la partition racine, la case du système de fichiers de « effacer le disque » affiche la vraie valeur par défaut, les pages défilent et la fenêtre ne dépasse jamais l'écran (le bouton Installer reste accessible sur les petits écrans), et les boutons de choix de partitions ne réservent leur place dans la mise en page qu'une fois les boutons créés. Ce dernier changement évite un plantage par pointeur nul au démarrage du module de partitionnement.
Modules (`modules/`) : `sunshinestars` (sélecteur de carte stellaire), `sunshineappsview` (lots de logiciels selon Sun/Moon), `sunshinedbpass` et `sunshineswap` ; la page de mise à niveau provient de `sunshine-upgrade`. Après Utilisateurs, le déroulement propose Starmap, un bureau principal obligatoire, des bureaux/gestionnaires de fenêtres supplémentaires facultatifs, puis les logiciels. Starmap lit le fichier distinct `install-methods.json` installé par `sunshine-starmap` ; le curseur Stable/Beta/Alpha/Preview filtre par maturité et l'option en ligne filtre selon les capacités d'installation déclarées. Les valeurs par défaut de bureau et de logiciels viennent du Sun et des Moons choisis. Les choix d'applications Nix d'Eirwen sont enregistrés pour son installateur Nix et jamais envoyés aux opérations de paquets d'Arch.

Calamares est sous GPL-3.0-or-later ; ces fichiers aussi. Les tags de version ressemblent à `v3.4.2-14` (version amont, révision du paquet).
AUR : `calamares-sunshine`.

Le test du filtre Starmap exécute la vraie page Qt hors écran et vérifie que changer la stabilité ou le mode d'installation conserve les cases Moon et options, et désactive Suivant pour un Sun filtré. Il vérifie aussi que l'absence de données `install-methods.json` échoue de façon sûre : `tests/run-starmap-filter-ui.sh`.
