# 🐕 PiDog - Fix Audio Bluetooth & Installation (Raspberry Pi OS Bookworm)

Ce dépôt documente la solution complète pour installer proprement la
librairie SunFounder PiDog sur un environnement Raspberry Pi OS récent
(Bookworm) et forcer la sortie audio des scripts Python vers une
enceinte Bluetooth (ex: JBL) au lieu du haut-parleur intégré (I2S
Robot-Hat).

------------------------------------------------------------------------

## ⚠️ Le Problème

1.  Erreur d'installation Python : setuptools refuse l'installation à
    cause de "Multiple top-level packages".
2.  Conflit de permissions : L'utilisation de root casse la calibration.
3.  Audio Muet : Conflit ALSA / PulseAudio / PipeWire causé par le
    script I2S.

------------------------------------------------------------------------

## 🚀 Étape 1 : Installation propre de PiDog

``` bash
cd ~/
git clone https://github.com/sunfounder/pidog.git --depth 1
cd pidog

echo -e "\n[tool.setuptools]\npackages = ['pidog']" >> pyproject.toml

sudo pip3 install . --break-system-packages
```

------------------------------------------------------------------------

## 🎧 Étape 2 : Fix Audio Bluetooth

``` bash
chmod +x fix_audio_bluetooth.sh
./fix_audio_bluetooth.sh
```

------------------------------------------------------------------------

## 🧪 Test

``` bash
cd ~/pidog/examples
python3 9_howling.py
```
