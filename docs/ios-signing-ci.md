# iOS code signing in GitHub Actions

This repo’s **iOS - Build & Deploy** workflow (`.github/workflows/ios-deploy.yml`) installs your **Distribution** `.p12` and **App Store** provisioning profile on the macOS runner.

## Required GitHub secrets

| Secret | Description |
|--------|-------------|
| `IOS_P12_CERTIFICATE_BASE64` | PKCS#12 file, base64-encoded (certificate + private key) |
| `IOS_P12_PASSWORD` | Password you set when exporting the `.p12` from Keychain |
| `IOS_PROVISIONING_PROFILE_BASE64` | `.mobileprovision` file, base64-encoded (Distribution / App Store profile matching your bundle ID) |
| `APP_STORE_CONNECT_API_KEY_ID` | App Store Connect API key ID |
| `APP_STORE_CONNECT_ISSUER_ID` | App Store Connect issuer ID |
| `APP_STORE_CONNECT_API_KEY_BASE64` | `.p8` API key file, base64-encoded |

`IOS_KEYCHAIN_PASSWORD` is **not** used by the current workflow; the certificate import step uses [apple-actions/import-codesign-certs](https://github.com/apple-actions/import-codesign-certs) with its default temporary keychain.

## Encode files on macOS (Terminal)

```bash
# .p12
base64 -i /path/to/Certificate.p12 | pbcopy
# Paste into secret IOS_P12_CERTIFICATE_BASE64 (single line, no newlines)

# Provisioning profile
base64 -i /path/to/AppStore.mobileprovision | pbcopy
# Paste into IOS_PROVISIONING_PROFILE_BASE64

# App Store Connect API key (.p8)
base64 -i /path/to/AuthKey_XXXXXX.p8 | pbcopy
# Paste into APP_STORE_CONNECT_API_KEY_BASE64
```

## What was fixed (workflow)

1. **macOS `base64`**: GitHub’s macOS runners use BSD `base64`. The old `base64 --decode -o` (GNU-style) is unreliable; the workflow now uses `/usr/bin/base64 -D` with a shell redirect.
2. **Provisioning profile path**: Xcode only loads profiles installed as **`~/Library/MobileDevice/Provisioning Profiles/<UUID>.mobileprovision`**. Copying a random filename (e.g. `build_pp.mobileprovision`) is ignored. The workflow decodes the profile, extracts the **UUID** from the plist inside the signed profile, and copies it to the correct name.
3. **Certificate import**: Manual `security import` + keychain steps are replaced by **`apple-actions/import-codesign-certs@v3`**, which sets up the keychain and partition list correctly on current macOS images.

## Local `ExportOptions.plist`

Ensure `ios/ExportOptions.plist` uses **`signingStyle: manual`**, the correct **bundle ID** key under `provisioningProfiles`, and the **exact profile name** as shown in Apple Developer (e.g. `AfroCode Events Distribution`).
