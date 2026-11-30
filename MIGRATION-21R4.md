# Migration d'AJUI_ProgressBar vers 4D 21 R4 (2.2.0)

Branche `migration/21R4`, partie de `b7cabaa` (master, 2.1.1 de 2020). Code d'origine : projet 4D v18 R4, sans `compatibilityVersion`.

## Ce qui a changé

| Sujet | Avant (2.1.1) | Après (2.2.0) |
|---|---|---|
| Déclarations | `C_XXX`, `$0`/`$1` (75 fichiers) | `var`, `#DECLARE`, prototypes `Function x($param1 : T) -> $result : T` |
| Projet | pas de `compatibilityVersion`, code tokenisé | 2140, `tokenizedText` false |
| Compilateur | réglages par défaut | `compilation_path="3"` (typage direct), `target="all"` |
| `This` dans les classes | appel direct des `AJUI_GetSet_*` | `Formula(AJUI_GetSet_*).call(This {; valeur})` |
| Build | composant AJUI_Version (binaire 2020) | copie embarquée de `AJUI_BuildComponent` |
| Version | `2.1.1-Build32` (non incrémentable) | `2.2.0+Build32`  // date GMT (incrémentée à chaque build) |
| 4D SVG | utilisé sans être déclaré | `Project/Sources/dependencies.json` |
| Lab | menus orphelins (HDI_Dialog_* et Dashboard absents) | réimportés depuis `sources/v20` |

Les types des variables locales sont ceux que le compilateur 4D 21 R4 déduisait du code d'origine (compilation héritée avec symboles). Aucune logique n'a été modifiée, et l'API publique (fonctions des classes, objet à formules, méthodes partagées) ne change pas.

## Décision sur `This`

Les fonctions des classes appelaient directement des méthodes projet (`AJUI_GetSet_*`, `AJUI_LaunchPBProcess`, `AJUI_PBStopProcess`…) qui lisent `This`.

- La doc 4D 21 (`commands/this.md`) ne garantit `This` que dans trois contextes : une fonction de classe, une formule (`Formula`, `Formula from string`) et une list box. Pour tout autre contexte, elle dit : « In any other context, the command returns Null ». Une méthode projet appelée directement depuis une fonction n'est pas dans cette liste.
- En test (4D 21 R4, interprété, sans interface), une méthode appelée directement depuis une fonction voit bien `This`. Le code d'origine aurait donc fonctionné, mais en s'appuyant sur un comportement non documenté.
- **Choix retenu :** les classes appellent maintenant ces méthodes avec `Formula(<méthode>).call(This {; valeur})`. Avec `.call()`, `This` est fixé explicitement par l'appelant (`API/FunctionClass.md`). Les méthodes restent identiques et sont toujours partagées avec l'API par formules (`New AJUI_ProgressBar`), où `This` est déjà fourni par la formule.

## Lab

- Le formulaire `AJUI_testDashboard`, les lanceurs `HDI_Dialog_*` et `AJUI_infoLab` proviennent de `sources/v20` (AJUI_ProgressBar 1.1.0). Ils avaient été retirés du dépôt en 2020, quand les exemples HDI ont été déplacés vers AJUI_Progressbar.
- Le Dashboard utilise l'API par formules (`PBPercentValue`, `LaunchProgressBar`…), qui existe toujours en 2.x.
- `HDI_Dialog_TestPB` ouvre `AJUI_testProgressbar_class`, `HDI_Dialog_TestCPB` ouvre `AJUI_testCircularPB_class`, et le nouveau `HDI_Dialog_TestCPBFormulas` ouvre `AJUI_testCircularPB`.
- Dans six méthodes objet du Lab (popups gérés par pointeur), les avertissements 518.5 et 533.3 sont désactivés localement avec `//%W-`.

## Vérifié avant de te passer la main

- Compilation 4D 21 R4 sans interface (`Compile project`, typage direct `direct`, cibles `x86_64_generic` et `arm64_macOS_lib`) : **0 erreur, 0 avertissement**.
- Test d'API sans interface (interprété) : 44 getters/setters de `cs.ProgressBar` et de `cs.CircularProgressBar` en écriture puis lecture, l'API par formules (`PBAreaHeight`, `CPBPercentValue`), le plafond de `value(150)` à 100, `AJUI_ProgressBar_Info` et `AJUI_infoLab`. Tout est OK.
- Contrôle statique : plus aucun `C_XXX`, `$0`/`$1` ni jeton `:Cnnn`.

## Non testé (à faire dans 4D)

Dessin SVG à l'écran, animations, barber-shop (process et `CALL FORM` vers la fenêtre), formulaires du Lab, mode compilé à l'exécution, build du composant et chargement par un hôte.

## Risques

1. `This` : le risque est traité (voir plus haut), mais c'est le premier point à vérifier à l'écran.
2. Animations et barber-shop : process séparés, `CALL FORM` vers la fenêtre hôte, `Storage.barbershop` ; on peut avoir des process orphelins si la fenêtre se ferme pendant une animation.
3. Rendu SVG avec 4D SVG 21.x : polices, filtres, arrondis.
4. `compilation_path="3"` : il faut vérifier que les réglages affichent bien « All variables are typed (Direct typing) ».
5. `AJUI_BuildComponent` réécrit `AJUI_ProgressBar_Info` avec `METHOD SET CODE` : il faut committer le nouveau numéro après chaque build.

## Tests pour Maurice (4D 21 R4)

1. **`This` dans les AJUI_GetSet_\*** : Fichier > HDI ProgressBar Lab. Change chaque réglage (couleurs, bordure, rayon, police, position du texte, valeur) et vérifie que la barre suit. Fais pareil avec HDI Circular ProgressBar Lab, puis avec la version « (formulas) ».
2. Ouvre `Project/AJUI_ProgressBar.4DProject` et accepte la mise à jour s'il la demande. Vérifie dans les Réglages > Compilateur : Direct typing, tous les processeurs. Compile : 0 erreur attendue.
3. Animations : coche animée, passe la valeur de 0 à 100. Barber-shop : démarrer, arrêter.
4. HDI Dashboard : boutons Step 1/2/3 et Reset. Ferme la fenêtre pendant une animation : aucun process ne doit rester dans l'Explorateur d'exécution.
5. HDI Multi Barbershop : plusieurs barres en même temps, démarrer, arrêter, fermer.
6. Refais les tests 1 à 5 en compilé (Exécution > Redémarrer en compilé).
7. Lance `AJUI_PB_buildComponent` : « Build OK » est attendu, et `AJUI_ProgressBar_Info` doit passer à `+Build33`. Committe ce changement.
8. Teste un hôte (une copie, jamais un original) qui charge le composant construit, ou la Release via `dependencies.json` : `AJUI_ProgressBar_Info` doit renvoyer `AJUI ProgressBar (v21 R4) : 2.2.0+Build33`, et une barre doit se dessiner dans un formulaire de l'hôte.

Réalisé avec Cursor / Grok Bot (Codesky) pour Maurice Inzirillo.
