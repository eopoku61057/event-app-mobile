# Android release build & R8

Release builds use **minify + shrink** (`isMinifyEnabled` / `isShrinkResources` in `android/app/build.gradle.kts`). Failures often show as `:app:minifyReleaseWithR8`.

## What we changed

1. **`proguard-android.txt`** instead of **`proguard-android-optimize.txt`** — fewer aggressive optimizations that can trigger R8 compilation failures or high memory use.
2. **Expanded `android/app/proguard-rules.pro`** — rules for Flutter, Firebase/GMS, Kotlin, OkHttp/Okio, Facebook, Maps/location, uCrop, ML Kit/CameraX, Protobuf, and common `-dontwarn` stubs.
3. **More Gradle heap** in `android/gradle.properties` (`-Xmx4G`) so R8 has enough RAM on CI.

## If the build still fails

Run locally for the real error (above the generic “Compilation failed to complete”):

```bash
cd android
./gradlew :app:bundleRelease --stacktrace --info
```

Or:

```bash
flutter build appbundle --release --verbose
```

- If you see **OutOfMemoryError**, raise `-Xmx` further (e.g. `-Xmx6G`) or use a larger CI instance.
- If you see **Missing class** / **Unknown class**, add a targeted `-dontwarn` or `-keep` in `proguard-rules.pro` for that package (don’t blanket `-ignorewarnings` unless you understand the risk).
