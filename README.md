# 🎵 Spotify Automation via Shell Script

Este repositório contém uma automação simples em Shell Script para controlar o Spotify (Play, Pause, Next, Previous) no Linux. O objetivo principal do projeto foi eliminar a necessidade de usar o mouse para trocar de música, além de servir como um laboratório para entender como o Linux gerencia processos de mídia em segundo plano.

## 💡 A Ideia e Motivação

Tudo começou "fuçando" o terminal. Descobri que é possível controlar saídas de áudio no Linux enviando mensagens diretamente pelo barramento do sistema usando o `dbus-send`. O comando original puro seria algo longo e complexo como:

```bash
dbus-send --print-reply --dest=org.mpris.MediaPlayer2.spotify /org/mpris/MediaPlayer2 org.mpris.MediaPlayer2.Player.PlayPause
```

Pesquisando um pouco mais, encontrei o **`playerctl`**, uma excelente ferramenta de linha de comando que cria uma abstração sobre o MPRIS (Media Player Remote Interfacing Specification), tornando o controle muito mais limpo e direto. Decidi utilizá-lo como o motor dos scripts.

## ✨ Funcionalidades

* **Controles Rápidos:** 3 scripts principais para gerenciar a reprodução (`Play/Pause`, `Next`, `Previous`).
* **Notificações de Faixa:** Ao avançar ou retroceder, o script envia uma notificação nativa para o sistema operacional mostrando o nome da música que começou a tocar.
* **Abertura Inteligente (Smart Play):** O script de *Play* possui lógica condicional. Ele verifica se o processo do Spotify já está em execução; caso não esteja, ele abre o aplicativo automaticamente.

## 🛠️ Como Configurar e Usar

O projeto foi criado e testado no **Pop!_OS**, mas deve funcionar sem problemas em praticamente qualquer distribuição Linux moderna.

### 1. Pré-requisitos
Certifique-se de ter o `playerctl` instalado no seu sistema:

```bash
sudo apt update
sudo apt install playerctl
```

### 2. Permissão de Execução
Baixe os scripts e dê permissão de execução para eles:

```bash
chmod +x *_Spotify.sh
```

### 3. Configurando os Atalhos (Exemplo no Pop!_OS)
Para que a automação seja útil, você precisa vincular os scripts a atalhos do seu teclado:

1. Abra as **Configurações** do sistema e vá até **Teclado > Atalhos de Teclado > Atalhos Personalizados**.
2. Adicione um novo atalho.
3. No campo de comando, insira o caminho absoluto para o script. Exemplo:
   `/home/rai/Documentos/Spotify-automation/Next_Spotify.sh`
4. Defina a combinação de teclas desejada e repita o processo para os outros scripts.
