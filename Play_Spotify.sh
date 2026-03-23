#!/bin/bash

# Verifica se o Spotify está rodando no momento
if playerctl -p spotify status >/dev/null 2>&1; then

    playerctl -p spotify play-pause

    sleep 1

    STATUS=$(playerctl -p spotify status)

    MUSICA=$(playerctl -p spotify metadata -f '{{artist}} - {{title}}')
    

    if [[ $STATUS == "Playing" ]];
    then
        
        notify-send "🎵 Tocando agora" "$MUSICA" --icon=audio-x-generic -h string:x-canonical-private-synchronous:spotify -h int:transient:1

    else
        
        notify-send "⏸️  Pausado" "$MUSICA" --icon=audio-x-generic -h string:x-canonical-private-synchronous:spotify -h int:transient:1
    fi

else
    
    notify-send "Spotify" "Abrindo Spotify" --icon=audio-x-generic -h string:x-canonical-private-synchronous:spotify -h int:transient:1
    
    flatpak run com.spotify.Client > /dev/null 2>&1 &

    sleep 2 && playerctl -p spotify play
fi 
