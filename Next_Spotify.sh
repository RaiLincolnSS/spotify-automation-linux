#!/bin/bash

# Verifica se o Spotify está rodando no momento
if playerctl -p spotify status >/dev/null 2>&1; then

    # Pausa ou reproduz a música
    playerctl -p spotify next

    # Espera 1 segundo para o Spotify processar o comando
    sleep 1

    # Pega o status atual do Spotify (Playing ou Paused)
    STATUS=$(playerctl -p spotify status)

    # Pega o nome da música e do artista
    MUSICA=$(playerctl -p spotify metadata -f '{{artist}} - {{title}}')

    # Envia notificação de que a música está tocando
    notify-send "🎵 Tocando agora" "$MUSICA" --icon=audio-x-generic -h string:x-canonical-private-synchronous:spotify -h int:transient:1

else
    
    # se o spotify não estiver rodando, abre ele
    notify-send "Spotify" "Abrindo Spotify" --icon=audio-x-generic -h string:x-canonical-private-synchronous:spotify -h int:transient:1
    
    flatpak run com.spotify.Client > /dev/null 2>&1 &

    # Espera 2 segundos para o Spotify abrir e começa a tocar
    sleep 3 && playerctl -p spotify play
fi 
