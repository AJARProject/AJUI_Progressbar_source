# Changelog

## 2.2.0 — 4D 21 R4 (29 novembre 2026)

- Migration 4D 21 R4 : `compatibilityVersion` 2140, typage direct ; `C_XXX` remplacés par `var`, `$0`/`$1`… par `#DECLARE` et par les prototypes des fonctions de classe. API publique inchangée.
- Classes `ProgressBar` et `CircularProgressBar` : les méthodes qui lisent `This` sont appelées avec `Formula(...).call(This)` (contexte de `This` documenté).
- Docs : `docs/BUILD.md`, construction du composant (licence de compilation, compiler juste avant la build, avec ou sans interface, contrôles du `.4DZ`, signature, test, zip de Release).
- Build : `Settings/buildApp.4DSettings` avec le jeu complet de clés du dialogue 4D 21 R4 (l'échec OK=0 sans erreur venait du code non compilé ou périmé, pas des clés) ; `AJUI_BuildComponent` affiche l'erreur et le chemin du journal en cas d'échec et ne garde le nouveau numéro de build qu'après un build réussi.
- Build : copie embarquée et corrigée de `AJUI_BuildComponent` (le composant AJUI_Version est retiré) ; version au format `2.2.0+BuildN` ; `Settings/buildApp.4DSettings` propre ; cibles Intel et Apple Silicon.
- 4D SVG déclaré dans `Project/Sources/dependencies.json`.
- Lab : formulaire Dashboard, lanceurs `HDI_Dialog_*` et `AJUI_infoLab` réimportés ; nouvelle entrée « Circular ProgressBar Lab (formulas) ».
- `.gitignore` durci pour un composant 4D.
- Correctif (bug de 2.1.0) : en taille automatique (width/height à 0), le texte en position top ou bottom n'est plus coupé.
- Correctif (bug d'origine) : en animation, changer la valeur pendant l'animation repartait de l'ancienne cible (saut à 80 % puis animation vers 10 %) ; l'animation repart maintenant de la valeur réellement dessinée, tenue dans Storage à chaque pas (`AJUI_AnimationState` / `AJUI_AnimationStep`), en Circular et en linéaire.
- Correctif (bug d'origine) : `abort()` / `StopPBProcess()` / `StopCPBProcess()` n'arrêtaient pas une animation en cours : l'arrêt cherchait « AJUI_(C)PBanimate… » alors que le process est créé sous « $AJUI_(C)PBanimate… », et `KILL WORKER` ne s'applique pas à un process créé par `New process`. Le nom vient maintenant d'une seule méthode (`AJUI_AnimationProcessName`) et l'animation s'arrête sur un jeton dans Storage (`AJUI_AnimationToken`) ; un nouveau dessin remplace aussi l'animation précédente au lieu de se superposer.
- Lab Circular (classe et formules) : après Launch BarberShop, Launch CPB et Stop remettent le titre et le sous-titre d'avant (« $value_l » / « % ») au lieu de laisser « Please » / « Wait » ; le pourcentage s'affiche de nouveau.
- Lab : barres du Dashboard et de Multi Barbershop passées de 20 à 30 px de haut (texte middle de 6 à 14 pt) ; README : en position middle, la taille du texte suit la hauteur de la barre (`Round(hauteur/1.25)`) et `fontSize()` est ignorée (comportement d'origine, inchangé).
- Lab : appels de fonctions inexistantes corrigés (`PBBarSpeed` → `barSpeed`, `CPBFontStyle` → `fontStyle`, `draw()` / `LaunchCircularProgressBar()`), contrôlés par `tools/check_lab_calls.py`.

## 2.1.1 (1er septembre 2020)
- Même calcul pour la taille automatique et la taille définie par l'utilisateur.

## 2.1.0 (1er septembre 2020)
- Hauteur et largeur à 0 : la taille de l'objet du formulaire est utilisée.

## 2.0.2 (1er septembre 2020)
- Plus de worker ni de process inutile quand il n'y a pas d'animation.

## 2.0.1 (22 août 2020)
- Décalage de la barre à 1 par défaut.

## 2.0.0 (22 août 2020)
- Fonctions des classes renommées (noms plus génériques) — changement incompatible.

## 1.1.x (2020)
- 1.1.1 : classes `ProgressBar` et `CircularProgressBar`. 1.1.0 : 4D v18.

## 1.0.x (2019)
- 1.0.3 : typo « widht » corrigée. 1.0.2 : composant et Lab en v18. 1.0.1 : `autoRadiusSize` à True par défaut.
