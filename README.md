# AJUI ProgressBar

Composant 4D d'AJAR SA qui dessine en SVG, dans un objet image du formulaire, une barre de progression linéaire (`ProgressBar`) ou circulaire (`CircularProgressBar`) : valeur en pourcentage, titre et texte, couleurs, bordures, rayon, animation de la valeur et mode « barber-shop » (progression indéterminée).

Sources du composant [AJUI_Progressbar](https://github.com/AJARProject/AJUI_Progressbar). Documentation d'origine : [ajarproject.github.io/AJUI_Progressbar](https://ajarproject.github.io/AJUI_Progressbar/) et `Documentation/Methods`. Ce dépôt n'est pas maintenu activement ; une correction peut être proposée par [pull request](https://github.com/AJARProject/AJUI_Progressbar_source/pulls).

**4D 21 R4**, mode projet, `compatibilityVersion` 2140, typage direct. Version **2.2.0** : `AJUI_ProgressBar_Info` renvoie `AJUI ProgressBar (v21 R4) : 2.2.0+BuildN`. Licence MIT (`LICENSE`).

Cette version a été réalisée avec l'aide de Cursor et de Grok Bot. Détail de la migration, risques et tests : [MIGRATION-21R4.md](MIGRATION-21R4.md). Historique : [CHANGELOG.md](CHANGELOG.md).

## Installation

**Depuis GitHub (compilé).** Dans le `Project/Sources/dependencies.json` de l'hôte :

```json
{
	"dependencies": {
		"AJUI_ProgressBar": {
			"github": "AJARProject/AJUI_Progressbar_source",
			"version": "^2.2.0"
		}
	}
}
```

**Interprété.** Ouvrir `Project/AJUI_ProgressBar.4DProject` avec 4D 21 R4, ou déclarer le dossier du dépôt comme dépendance locale (`"AJUI_ProgressBar": {}` et son chemin dans `environment4d.json`). Un hôte compilé ne charge pas un composant interprété.

**4D SVG** est déclaré dans `Project/Sources/dependencies.json` (`4d/4D-SVG`) : les méthodes de dessin utilisent `SVG_New`, `SVG_New_rect`, etc. Le gestionnaire de dépendances de 4D l'installe automatiquement.

## Utilisation

```4d
// Barre linéaire (classe)
Form.progressbar:=AJUI_ProgressBar.new()
Form.progressbar.name("pb_picture")  // objet image du formulaire
Form.progressbar.animated(True)
Form.progressbar.value(50)
Form.progressbar.draw()

// Barre circulaire (classe)
Form.circular:=AJUI_CircularProgressBar.new()
Form.circular.name("cpb_picture")
Form.circular.value(75)
Form.circular.draw()

// Même chose avec l'objet à formules
$pb:=New AJUI_ProgressBar
$pb.PBPictFormObjName("pb_picture")
$pb.PBPercentValue(50)
$pb.LaunchProgressBar()
```

Chaque fonction est à la fois getter (sans paramètre) et setter (un paramètre). `abort()` (ou `StopPBProcess()` / `StopCPBProcess()`) arrête l'animation ; à appeler sur `On Close Box`.

**Taille du texte de la barre linéaire.** En position `middle` (par défaut), la taille du texte vaut `Round(hauteur de la barre / 1.25)` et `fontSize()` est ignorée : le texte suit la hauteur de la barre (hauteur de la barre = hauteur de la zone − 10 − 2 × `barOffset`, par exemple 30 → 18 → 14 pt). `fontSize()` ne s'applique qu'en positions `top` et `bottom`.

## Lab

Le menu Fichier du projet ouvre les formulaires de test : ProgressBar (classe), Circular ProgressBar (classe et formules), Dashboard et Multi Barbershop.

## Générer le composant

Marche complète (prérequis, licence, compilation, build avec ou sans interface, contrôles, Release) : [docs/BUILD.md](docs/BUILD.md).

`AJUI_PB_buildComponent` appelle la copie embarquée de `AJUI_BuildComponent` : elle incrémente `+BuildN` dans `AJUI_ProgressBar_Info`, puis lance `BUILD APPLICATION` sur `Settings/buildApp.4DSettings`. Le composant AJUI_Version n'est plus nécessaire.

---

# AJUI ProgressBar (English)

4D component by AJAR SA that draws, as SVG in a form picture object, a linear (`ProgressBar`) or circular (`CircularProgressBar`) progress bar: percent value, title and text, colors, borders, radius, value animation and "barber-shop" mode (indeterminate progress).

Sources of the [AJUI_Progressbar](https://github.com/AJARProject/AJUI_Progressbar) component. Original documentation: [ajarproject.github.io/AJUI_Progressbar](https://ajarproject.github.io/AJUI_Progressbar/) and `Documentation/Methods`. This repository is not actively maintained; fixes can be proposed with a [pull request](https://github.com/AJARProject/AJUI_Progressbar_source/pulls).

**4D 21 R4**, project mode, `compatibilityVersion` 2140, direct typing. Version **2.2.0**: `AJUI_ProgressBar_Info` returns `AJUI ProgressBar (v21 R4) : 2.2.0+BuildN`. MIT licence.

Install from GitHub with the `dependencies.json` entry above (`"AJUI_ProgressBar": {"github": "AJARProject/AJUI_Progressbar_source", "version": "^2.2.0"}`). 4D SVG is declared as a dependency of the component. Migration notes (in French): [MIGRATION-21R4.md](MIGRATION-21R4.md); history: [CHANGELOG.md](CHANGELOG.md); how to build the component: [docs/BUILD.md](docs/BUILD.md) (English summary at the end).

**Linear bar text size.** With the `middle` text position (default), the text size is `Round(bar height / 1.25)` and `fontSize()` is ignored: the text follows the bar height (bar height = area height − 10 − 2 × `barOffset`, e.g. 30 → 18 → 14 pt). `fontSize()` only applies to the `top` and `bottom` positions.
