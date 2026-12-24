# apk-android-4.4.2

## Compiler un APK debug

Le script `build-apk.bat` vérifie Java, le SDK Android et la présence de `gradlew.bat`, puis lance `assembleDebug`.

```powershell
.\build-apk.bat "C:\chemin\vers\projet-android"
```

Prérequis :

- Java accessible via `PATH` ou `JAVA_HOME` ;
- `ANDROID_HOME` ou `ANDROID_SDK_ROOT` défini, ou un `local.properties` dans le projet ;
- un wrapper Gradle (`gradlew.bat`) à la racine du projet Android.

Le script affiche le chemin de l’APK debug signé à la fin de la compilation.
