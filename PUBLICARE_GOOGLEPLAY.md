# Publicare Stressy pe Google Play 🤖

## Stare curentă (pregătit deja) ✅
- ✅ Platforma Android adăugată în proiect (`android/`)
- ✅ Application ID: `com.ioana735.stressy` (NU se mai poate schimba după prima publicare!)
- ✅ Nume afișat: **Stressy**
- ✅ Permisiuni + receivere pentru notificări (`flutter_local_notifications`)
- ✅ Semnare release configurată: citește `android/key.properties` (dacă există)

## Ce mai trebuie (pașii tăi)

### 0. Generează iconița pentru Android
```bash
dart run flutter_launcher_icons
```

### 1. Instalează Android Studio (pentru Android SDK)
https://developer.android.com/studio → instalează → deschide-l o dată și lasă-l să descarce SDK-ul.
Apoi, în Android Studio: **Settings → Languages & Frameworks → Android SDK → SDK Tools** →
bifează **Android SDK Command-line Tools** → Apply.

```bash
flutter doctor --android-licenses
```
```bash
flutter doctor
```
(trebuie să apară ✓ la „Android toolchain")

### 2. Testează pe un telefon Android (opțional, dar recomandat)
Telefon: Settings → About phone → apasă de 7 ori pe **Build number** → Developer options → **USB debugging ON**.
```bash
flutter run --release
```

### 3. Creează cheia de semnare (O SINGURĂ DATĂ — păstreaz-o bine!)
⚠️ Dacă pierzi fișierul `.jks` sau parola, nu mai poți publica update-uri (decât prin procedura de resetare Google).
Fă backup (Google Drive / stick), dar NU-l pune pe GitHub.

```bash
keytool -genkey -v -keystore ~/stressy-upload-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Apoi creează fișierul `android/key.properties` (e deja în .gitignore):
```
storePassword=PAROLA_TA
keyPassword=PAROLA_TA
keyAlias=upload
storeFile=/Users/HP/stressy-upload-key.jks
```

### 4. Construiește App Bundle-ul (.aab)
Crește versiunea în `pubspec.yaml` la fiecare upload (ex. `0.1.0+1` → `0.1.1+2`; numărul după `+` trebuie să crească mereu).
```bash
flutter build appbundle --release
```
Fișierul rezultat: `build/app/outputs/bundle/release/app-release.aab`

### 5. Cont Google Play Console
1. https://play.google.com/console → înregistrare **25$ o singură dată**
2. Verificare identitate (act de identitate) — poate dura câteva zile
3. ⚠️ **Conturile personale noi** trebuie să facă un **closed testing cu minim 12 testeri timp de 14 zile**
   înainte să poată publica în Production. Strânge de pe acum 12 prieteni/colegi cu Android (adrese Gmail).

### 6. Creează aplicația în Play Console
**Create app** → nume „Stressy", limbă, App, Free.

Completează secțiunea **Set up your app** (Dashboard):
- **Privacy policy** — URL obligatoriu (poți face o pagină simplă pe GitHub Pages / Google Sites;
  menționează că datele se salvează local pe telefon și nu sunt trimise nicăieri)
- **App access** — „All functionality available without special access"
- **Ads** — No
- **Content rating** — completezi chestionarul
- **Target audience** — 18+ sau 13+ (evită sub 13 → reguli Families în plus)
- **Data safety** — dacă nu trimiți date pe server: „No data collected"
- **App category** — Education sau Health & Fitness

**Store listing**:
- Descriere scurtă (max 80 caractere) + descriere lungă
- Iconiță **512×512 PNG**
- **Feature graphic 1024×500**
- Minim **2 screenshot-uri** de telefon (le faci din emulator/telefon)

### 7. Upload și testare
1. **Testing → Closed testing** → Create track → adaugă email-urile celor 12 testeri
2. **Create new release** → încarcă `app-release.aab` → acceptă **Play App Signing** (recomandat)
3. Trimite la review; testerii instalează din link-ul de opt-in
4. După 14 zile cu ≥12 testeri activi → **Apply for production** → apoi **Production → Create release**

Review-ul Google durează de obicei de la câteva ore la ~7 zile.
