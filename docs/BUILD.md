# Construire le composant AJUI_ProgressBar (4D 21 R4)

Ce document décrit comment générer le composant compilé `AJUI_ProgressBar.4dbase` à partir de ce dépôt. Les commandes et options citées viennent de la documentation 4D 21 R4 (chemins `docs/...` du dépôt officiel de la doc 4D).

## 1. Prérequis

- **4D 21 R4** (macOS) avec une licence qui permet de **compiler**, par exemple *4D Developer Professional*. Une licence d'évaluation (« 4D Evaluation 21 ») ne suffit pas : « Compilation requires an appropriate license. Without this license, it is not possible to carry out a compilation (buttons are disabled) » (`docs/Project/compiler.md`). Symptôme : dans le menu Développement, « Lancer la compilation » et « Générer l'application… » sont grisés.
- **4D SVG** : déclaré dans `Project/Sources/dependencies.json` (`{"github": "4d/4D-SVG"}`). 4D le télécharge à l'ouverture du projet (panneau Dépendances). Le composant appelle les commandes `SVG_*` ; il ne compile pas sans 4D SVG.
- Réglages déjà présents dans le dépôt :
  - `Project/Sources/settings.4DSettings` : typage direct (`compilation_path="3"`), cibles Intel et Apple Silicon (`target="all"`) ;
  - `Settings/buildApp.4DSettings` : `BuildComponent=True`, nom `AJUI_ProgressBar`, destination `:AJUI_ProgressBar_Build:`, signature ad hoc.

## 2. Piège connu : compiler juste avant la build

`AJUI_PB_buildComponent` appelle `AJUI_BuildComponent("AJUI_ProgressBar_Info")`. Celui-ci **réécrit `AJUI_ProgressBar_Info`** (numéro `+BuildN` et date) avec `METHOD SET CODE`, puis appelle `BUILD APPLICATION`.

Après cette réécriture, le code compilé est périmé. `BUILD APPLICATION` doit alors recompiler lui-même (« If the database has not yet been compiled or if the compiled code is outdated, the command will first launch the compiler process », `docs/commands-legacy/build-application.md`). Sans licence de compilation, ou si cette compilation échoue, la commande renvoie **OK=0 sans erreur ni `BuildApp.log.xml`**. Constaté en 4D 21 R4 le 30.11.2026 : avec un code compilé à jour, `BUILD APPLICATION` renvoie OK=1 ; avec un code périmé, OK=0.

Depuis 2.2.0, `AJUI_BuildComponent` affiche en cas d'échec une alerte avec le fichier de réglages, le chemin du journal et `Last errors`, et remet l'ancien numéro de version. Il ne recompile pas lui-même : **compilez juste avant**, ou passez par le dialogue « Générer l'application… », qui compile.

## 3. Avec l'interface

1. Ouvrir le projet (`Project/AJUI_ProgressBar.4DProject`) dans 4D 21 R4 et attendre le chargement de 4D SVG.
2. Développement > **Compilateur…** : compiler (typage direct, Intel + Apple Silicon selon les réglages). 0 erreur attendue.
3. Au choix :
   - exécuter la méthode `AJUI_PB_buildComponent` : « Build OK » attendu, la version passe à `2.2.0+Build<N+1>` ;
   - ou Développement > **Générer l'application…** > page « Structure compilée » > « Générer le composant », avec les réglages de `Settings/buildApp.4DSettings`. Dans ce cas, le numéro de version n'est pas incrémenté.
4. Committer la nouvelle ligne de version d'`AJUI_ProgressBar_Info` (jamais le dossier de build).

## 4. Sans interface

Utiliser **4D** en mode headless (`docs/Admin/cli.md`) :

```sh
"/Applications/4D 21 R4/4D.app/Contents/MacOS/4D" \
  --project "<dépôt>/Project/AJUI_ProgressBar.4DProject" \
  --headless --dataless --skip-onstartup \
  --startup-method "<méthode de build>"
```

- `--headless` : pas d'interface ; les dialogues (dont `ALERT`) reçoivent une réponse automatique et sont notés dans le journal de diagnostic. 4D ne se ferme que par `QUIT 4D`.
- `--dataless` : aucun fichier de données ouvert (« useful when 4D runs tasks with no need for data (project compilation for example) »).
- **tool4d n'est pas adapté** : il désactive « all components such as 4D View Pro, 4D SVG, 4D NetKit… » (`docs/Admin/cli.md`), alors que le composant a besoin de 4D SVG.

Méthode de build (temporaire, à ne pas committer) :

```4d
var $c : Object
$c:=Compile project(New object("targets"; New collection("x86_64_generic"; "arm64_macOS_lib"); "typeInference"; "direct"))
If ($c.success)
	BUILD APPLICATION(Get 4D folder(Database folder)+"Settings"+Folder separator+"buildApp.4DSettings")
	// OK=1 : composant généré
End if
QUIT 4D
```

`targets` et `typeInference` : `docs/commands/compile-project.md`. Si vous voulez aussi incrémenter la version, appelez `AJUI_PB_buildComponent` **puis** recompilez et relancez `BUILD APPLICATION` : la réécriture d'Info rend le code compilé périmé (section 2).

## 5. Résultat

La destination `:AJUI_ProgressBar_Build:` est relative au dossier du projet :

```
AJUI_ProgressBar_Build/Components/AJUI_ProgressBar.4dbase/Contents/
  AJUI_ProgressBar.4DZ        structure compilée
  Libraries/lib4d-arm64.dylib code Apple Silicon
  Resources/, Documentation/, Info.plist, _CodeSignature/
```

Structure décrite dans `docs/Desktop/building.md` (« Build component »). Le dossier `AJUI_ProgressBar_Build/` est ignoré par `.gitignore`. Le journal `BuildApp.log.xml` est écrit dans le dossier Logs du projet (`docs/Desktop/building.md`, « Log file »).

## 6. Contrôles

```sh
C=AJUI_ProgressBar_Build/Components/AJUI_ProgressBar.4dbase
unzip -l "$C/Contents/AJUI_ProgressBar.4DZ" | grep -c "DerivedData/CompiledCode/MX64"   # > 0 : code Intel
lipo -info "$C/Contents/Libraries/lib4d-arm64.dylib"                               # arm64
unzip -p "$C/Contents/AJUI_ProgressBar.4DZ" Project/Sources/Methods/AJUI_ProgressBar_Info.4dm | grep version_t
unzip -l "$C/Contents/AJUI_ProgressBar.4DZ" | grep _codesky                         # aucune méthode temporaire
codesign -dv "$C"                                                                   # signature
```

## 7. Signature et notarisation

`buildApp.4DSettings` demande une signature **ad hoc** (`MacSignature=False`, `AdHocSign=True`) : suffisant pour un usage local. Pour une distribution par Internet, signer avec un certificat Developer ID (`MacSignature=True`, `MacCertificate`), puis notariser : « The notarization itself must be conducted by the developer and is independent from 4D » (`docs/Desktop/building.md`, « About Notarization »). L'`Info.plist` généré sert à rendre le composant notarisable.

## 8. Test dans une base hôte

1. Créer ou ouvrir un projet hôte 4D 21 R4.
2. Copier `AJUI_ProgressBar.4dbase` dans le dossier **Components** du projet hôte (`docs/Project/components.md`), ou le déclarer dans `dependencies.json`. Le composant a besoin de 4D SVG : l'hôte doit pouvoir le charger.
3. Redémarrer l'hôte, puis exécuter `ALERT(AJUI_ProgressBar_Info)`. Attendu : `AJUI ProgressBar (v21 R4) : 2.2.0+BuildN`.
4. Ouvrir un formulaire avec un objet image et `AJUI_ProgressBar.new()` (voir le README).

## 9. Zip pour une Release

```sh
cd AJUI_ProgressBar_Build/Components
ditto -c -k --keepParent AJUI_ProgressBar.4dbase AJUI_ProgressBar-2.2.0+BuildN-21R4.zip
shasum -a 256 AJUI_ProgressBar-2.2.0+BuildN-21R4.zip
```

`ditto` garde la signature et les attributs macOS. Joindre le zip à la Release GitHub ; ne pas le committer (`*.zip` est ignoré).

---

## Building the component (English summary)

- Requires **4D 21 R4 with a licence that can compile** (e.g. 4D Developer Professional). With an evaluation licence, "Start Compilation" and "Build Application…" are disabled (`docs/Project/compiler.md`). 4D SVG is loaded from `dependencies.json`.
- **Compile right before building.** `AJUI_PB_buildComponent` rewrites `AJUI_ProgressBar_Info` (build number) before `BUILD APPLICATION`. The compiled code is then outdated, BUILD APPLICATION has to compile again, and it returns OK=0 with no error when it cannot. Since 2.2.0 `AJUI_BuildComponent` shows the error and log path and restores the previous version.
- With the IDE: Design > Compiler… > Compile, then run `AJUI_PB_buildComponent` (or Design > Build Application… > Build component).
- Headless: `4D --project … --headless --dataless --skip-onstartup --startup-method <m>`, where `<m>` runs `Compile project({targets: ["x86_64_generic"; "arm64_macOS_lib"]; typeInference: "direct"})`, then `BUILD APPLICATION` with `Settings/buildApp.4DSettings`, then `QUIT 4D`. tool4d disables components such as 4D SVG.
- Output: `AJUI_ProgressBar_Build/Components/AJUI_ProgressBar.4dbase` (ignored by Git). Check `DerivedData/CompiledCode/MX64` in the `.4DZ` (Intel) and `Libraries/lib4d-arm64.dylib` (Apple Silicon).
- Ad hoc signature by default; use a Developer ID certificate and notarize for distribution. Test in a host project's `Components` folder with `AJUI_ProgressBar_Info`, then zip with `ditto -c -k --keepParent` for the Release.
