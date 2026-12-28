# Halo-Wallpaper

A Flutter wallpaper browser with categories, discovery, and image previews.

![Halo-Wallpaper](assets/image/logo.png)

## Run on Android

Install Flutter 3.41.2, JDK 17 or 21, and the Android SDK. Check the setup with `flutter doctor`.

```sh
flutter pub get
flutter run
flutter build apk --debug
```

For a signed release, create an ignored `android/keystore.properties` with your own `storeFile`, `storePassword`, `keyAlias`, and `keyPassword`.

## Android release checklist

- Increment the Flutter build number above the last published Android versionCode; keep the existing application ID and signing key for an update.
- Configure your local signing properties as described above. Never commit the keystore or passwords.
- Run `flutter analyze` and test wallpaper browsing, previews, and image saving on a real device.
- Build with `flutter build appbundle --release --build-name <version> --build-number <code>` and verify the resulting app bundle is signed before uploading it to your distribution channel.
- Confirm any required store declarations and media rights before publishing.

## License

Pixmori-owned source code is available under the [MIT License](LICENSE). Third-party code, dependencies, and media assets retain their original terms.
