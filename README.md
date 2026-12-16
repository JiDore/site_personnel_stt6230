# Site Quarto personnel

Gabarit à personnaliser pour STT-4230 / STT-6230. Les rubriques sont des indications, pas des réalisations déjà accomplies.

## Ouvrir et rendre

Décompressez le ZIP dans un nouveau dossier, ouvrez site-personnel.Rproj dans RStudio et lancez dans le terminal :

``` bash
quarto render
```

Ouvrez docs/index.html. Pour voir le site pendant les modifications, vous pouvez utiliser :

``` bash
quarto preview
```

Le rendu ne publie rien. Gardez \_quarto.yml et les sources à la racine. docs/ ne contient que les sorties générées; ne placez pas de fichiers uniques dans ce dossier.

## Personnaliser

Complétez index.qmd, parcours.qmd, realisations.qmd et declaration-ia.qmd. Remplacez les liens d'exemple par vos adresses ou supprimez les lignes inutiles. Présentez une réalisation issue du portfolio et une du projet ou d'un module avancé. Une justification technique est demandée à tous; celle de STT-6230 est approfondie. Ne publiez aucun contenu confidentiel, énoncé réservé ou corrigé sans autorisation.

## Publier quand votre contenu est prêt

1.  Créez un dépôt GitHub distinct pour ce site. Utilisez son adresse SSH pour le cloner ou l'associer à ce dossier.
2.  Rendez le site avec quarto render et vérifiez docs/index.html.
3.  Faites un commit des sources, de .nojekyll et de docs/, puis un push.
4.  Dans Settings \> Pages : Source = Deploy from a branch; branche principale, dossier /docs; Save.
5.  Attendez le déploiement puis ouvrez l'adresse publique et testez chaque page.

Quarto copie le fichier .nojekyll dans docs/ lors du rendu. Avec cette méthode, docs/ doit être inclus dans Git.

## Remise finale

Mercredi 16 décembre 2026 à 23 h 55, selon les consignes du cours. Indiquez dans ce README les liens du site et du dépôt source, le commit à évaluer et les emplacements des deux réalisations. Ajoutez le lien du site dans votre portfolio et indiquez la trace reprise. Déclarez les usages significatifs de l'IA conformément à la page du cours.

Consignes : https://aureliennicosiaulaval.github.io/programmation-pour-la-science-des-donnees/site-personnel.html

## Rendu

Lien du site: <https://jidore.github.io/site_personnel_stt6230/>

Lien du dépôt source: [JiDore/site_personnel_stt6230: Site personnel Quarto](https://github.com/JiDore/site_personnel_stt6230)

Dernier commit pour le site:

[Version du dernier commit](https://github.com/JiDore/site_personnel_stt6230/tree/f3fbda9eecfc3567df65d21f4a8e6b438ce56add)

[Page du dernier commit](https://github.com/JiDore/site_personnel_stt6230/commit/f3fbda9eecfc3567df65d21f4a8e6b438ce56add)

Les deux réalisations sont dans la page Réalisations. Voici les rapports quartos des réalisations:

[Réalisation 1](https://jidore.github.io/site_personnel_stt6230/realisation_1/exemple_objet.html)

[Réalisation 2](https://jidore.github.io/site_personnel_stt6230/realisation_2/chirurgies_par_region.html)
