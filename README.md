# AMAN CARNIGHT

Offline night racing game (HTML5 canvas inside a Capacitor Android app).
Package name: com.amankaran.carnight  (publish ke baad badal nahi sakte)

## 1. GitHub pe daalo (Termux)
    cd AmanCarNight
    git init && git add . && git commit -m "AMAN CARNIGHT"
    git branch -M main
    git remote add origin https://github.com/AMANKARANFFYT/aman_car_racing.git
    git push -u origin main

Push hote hi Actions me build chalega. Actions tab -> latest run -> Artifacts ->
`AmanCarNight-debug-apk` download karke phone me install karke test karo.

## 2. Keystore banao (sirf ek baar, backup zaroor rakhna)
    pkg install openjdk-17
    keytool -genkeypair -v -keystore release.jks -alias midnight -keyalg RSA -keysize 2048 -validity 10000
    base64 -w0 release.jks

GitHub repo -> Settings -> Secrets and variables -> Actions me ye 4 secrets banao:
- KEYSTORE_B64  (upar base64 wala output)
- KEYSTORE_PASS (keystore password)
- KEY_ALIAS     (midnight)
- KEY_PASS      (key password)

Phir run dobara chalao: `AmanCarNight-release-aab` artifact = Play Store ke liye signed AAB.

## 3. Play Console
- store/play-icon-512.png (icon) aur store/feature-graphic-1024x500.png (feature graphic)
- Screenshots game se phone me lo (landscape)
- Privacy Policy URL chahiye (game koi data collect nahi karta, local best score only)
- Target API level Play Console me check karo; Capacitor latest version use hota hai
- Naya personal account: production se pehle 12 testers ke saath 14 din closed testing

## Controls
Left/Right = steer, DRIFT = curve me hold karo (nitro charge hota hai), NITRO = boost.
Checkpoint = +30 sec, crash = -2 sec.

## Privacy policy hosting
store/privacy-policy.html me apna email daalo, phir repo me GitHub Pages on karo (Settings -> Pages) aur uska URL Play Console me paste karo.
Listing text: store/store-listing.txt

## Naya kya hai (v2)
- 7 car shapes (sedan, SUV, truck, sports, muscle, hypercar, rally), glossy paint, plate, exhaust, spoiler, brake/indicator lights
- Rain + haze + headlights + wet-road reflections, lens droplets, guard rails, moon on sea
- Drift smoke, skid marks, crash damage (cracks, dead taillight, smoke)
- 2 tracks (Sea Link, City Loop), 2 modes (Time Attack, Survival with 3 lives)
- Coins + Shop (Top speed, Nitro efficiency), 4 garage cars with different shapes
- Traffic lane change with indicators + horns, first-run tutorial
- Graphics High/Low (auto Low on weak phones), optional tilt steering (untested on real phone)
- Better engine sound (gears, screech), rain sound, 2 music patterns
- store/screenshots/ me Play Store ke liye 1920x1080 screenshots

## Naya kya hai (v3)
- Music aur Effects volume alag (Settings), har car ki apni engine awaaz
- Locked car ko coins se khareed sakte ho (score unlock ke bajay)
- Daily reward (streak ke saath) + 3 daily missions (+100 coins each)
- Police chase: police car peeche se tez aakar takkar maar sakti hai
- Ghost car: apni best run ka halka safed ghost agli race me dikhta hai
- Steering sensitivity, left-hand controls, tutorial replay, progress reset
- Gamepad support (stick/D-pad = steer, A/RT = nitro, B/X/LT = drift, Start = pause)
- Hindi language (Settings > Language)
- Backup / Restore code (cloud save ka offline tareeka: code copy karke naye phone me paste karo)
- 90/120 Hz screen par particles/baarish ab sahi speed se chalte hain
Note: online multiplayer, Google Play leaderboard aur real cloud save ke liye server / Play Games SDK chahiye, ye abhi nahi hai.

## Naya kya hai (v4)
- Har car ke alag stats (Speed / Accel / Grip), garage me dikhte hain
- Perfect Start: countdown ke last second me NITRO dabao, GO par boost
- Slipstream: aage wali gaadi ke peeche rehne par extra speed
- Lap times (last / best) race me, aur mini-map par rivals ki position
- Lobby ab status bar ke neeche nahi chhupta

## Naya kya hai (v5) - Play Store ready
- Phone par status bar / nav bar ab chhupte hain (immersive fullscreen, MainActivity workflow me patch hota hai)
- HUD notch/cutout ke hisaab se adjust hota hai; gear + RPM bar; track par 1-3 stars
- Settings > Privacy Policy (app ke andar)
- docs/index.html = privacy policy. Repo > Settings > Pages > Branch main, folder /docs. URL: https://amankaranffyt.github.io/aman_car_racing/

## Play Store checklist
1. Pages on karo (upar), URL Play Console > App content > Privacy policy me paste karo
2. 4 GitHub secrets daalo, Actions se `AmanCarNight-release-aab` download karo
3. Store listing: store/store-listing.txt, icon, feature graphic, 4+ screenshots (landscape)
4. Data safety: no data collected. Content rating questionnaire bharo. Ads: No
5. Closed testing 12 testers x 14 din, phir production

## Gmail login (v7)
- Koi Client ID / Google Console setup nahi chahiye. "Sign in with Google" dabane par Android ka apna account chooser khulta hai (phone ke saare Gmail accounts + Add account).
- Chuna hua email sirf phone me save hota hai. Ye verified Google sign-in nahi hai (server nahi hai), sirf player profile ke liye.
- Play Console > Data safety me email (optional) declare kar do.
