#!/bin/bash

echo "🐕 Début de la configuration audio pour le PiDog..."

# Suppression du fichier I2S global
if [ -f /etc/asound.conf ]; then
    echo "🧹 Suppression du blocage I2S (/etc/asound.conf)..."
    sudo rm /etc/asound.conf
else
    echo "✅ Aucun conflit /etc/asound.conf détecté."
fi

# Création du pont ALSA -> PulseAudio
echo "🌉 Création du pont ALSA vers PulseAudio (~/.asoundrc)..."
cat << 'EOF' > ~/.asoundrc
pcm.!default {
    type pulse
}
ctl.!default {
    type pulse
}
EOF

# Recherche enceinte Bluetooth
echo "🔎 Recherche d'une enceinte Bluetooth active..."
BLUETOOTH_SINK=$(pactl list short sinks | grep bluez | awk '{print $2}' | head -n 1)

if [ -z "$BLUETOOTH_SINK" ]; then
    echo "⚠️ Aucune enceinte Bluetooth trouvée."
else
    echo "🎧 Enceinte trouvée : $BLUETOOTH_SINK"
    pactl set-default-sink "$BLUETOOTH_SINK"
    echo "✅ Configuration terminée !"
fi

echo "🔄 Si le son ne fonctionne pas, redémarrez (sudo reboot)."
