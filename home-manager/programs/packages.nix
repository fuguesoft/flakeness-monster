{
  pkgs,
  lib,
  inputs,
  ...
}:
{

  home.packages = with pkgs; [
    # A
    android-file-transfer
    asciinema
    asak
    aseprite
    atac

    # B
    basilk
    bat
    # bitwig-studio
    btop
    blender
    blockbench
    # bottles # using flatpak
    bluebubbles
    bluetui
    bibletime
    bulletty
    # package to watch/package?
    # https://codeberg.org/janantos/brow6el

    # C
    # cinny-desktop
    calcurse
    inputs.canban.packages."${pkgs.stdenv.hostPlatform.system}".default
    cmatrix
    inputs.concord.packages."${pkgs.stdenv.hostPlatform.system}".default
    cpufetch

    # D
    # dia
    ddgr
    dialog
    discordo
    dmenu-wayland
    dragon-drop
    dunst

    # E
    # enola
    espanso
    extract_url

    # F
    f3
    fastfetch
    ffmpeg
    # fjo # archived
    forgejo-cli
    # fluffychat
    freecad
    freetube
    # fugue-kabmat
    furnace
    inputs.flow.packages."${pkgs.stdenv.hostPlatform.system}".default

    # G
    gh
    ghgrab
    glab
    glab-tui
    godot
    goldendict-ng
    # inputs.graphite.packages."${pkgs.stdenv.hostPlatform.system}".default
    # graphite
    groff
    gurk-rs

    # H
    handlr
    havn
    help2man
    heroic
    hyfetch

    # I
    inputs.iamb.packages."${pkgs.stdenv.hostPlatform.system}".default
    inetutils
    inkscape
    isort

    # J
    # jmtpfs

    # K
    kdePackages.kdenlive
    kjv

    # L
    lazygit
    legcord
    lexy
    lilypond
    # lilgptracker
    # lutris - requires steam

    # M
    magic-wormhole # goated frfr
    man
    man-pages
    mandown
    # manga-cli
    manga-tui
    manix
    # mdbook-man
    # milkytracker
    musescore
    mutt

    # N
    # neomutt
    nethack
    nom
    nsxiv
    # pkgs.writeShellApplication
    # {
    #   name = "ntv";
    #   runtimeInputs = [
    #     fzf
    #     nix-search-tv
    #   ];
    #   text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
    # }

    # O
    obs-cli
    openscad
    openvpn

    # P
    (pass.withExtensions (e: [
      e.pass-otp
    ]))
    pastel
    penpot-desktop
    pixieditor
    portal
    pqiv
    presenterm
    proton-vpn
    proton-vpn-cli
    # pureref

    # Q
    qiv
    qman
    # qmlls
    kdePackages.qtdeclarative
    qrencode
    qrtool

    # R
    # reaper
    reddix
    ripgrep
    rgx

    # S
    # schismtracker
    # scli
    sc-im
    sherlock
    sioyek
    slides
    solvespace
    # soundtracker
    sox
    streamlink
    # streamlink-twitch-gui-bin
    # sway
    swaybg
    stremio-linux-shell # outdated qt-engine dependency

    # T
    # tagainijisho
    tcpdump
    teensy-loader-cli
    # override to tic-80-CE
    # (tic-80.overrideAttrs (
    #   final: prev: {
    #     src = fetchFromGitHub {
    #       owner = "TIC-80-CE";
    #       repo = "TIC-80-CE";
    #       rev = "9b5159e5dba064d55c3963d15a59b7fe5a678733";
    #       hash = "sha256-c/3m+h8PeXK9pXfQ6vcD0ChrXdPb+SEZXeVx7se7CkY=";
    #     };
    #
    #   }
    # ))
    # whole buncha tmux plugins
    tlrc
    tintin
    toilet
    tor
    trash-cli
    # tuir # reddit
    ttyper
    twitch-tui
    typioca

    # U
    # upower

    # V
    # verse # gonna package this
    vesktop
    vhs
    vimiv-qt
    vulkan-tools

    # W
    warpd
    waybar
    webcamize
    (weechat.override {
      configure =
        { availablePlugins, ... }:
        {
          plugins = with availablePlugins; [
            python
            perl
          ];
          # scripts = with pkgs.weechatScripts; [
          #   # edit
          #   # weechat-autosort
          #   # weechat-go
          #   # weechat-matrix
          #   # weechat-matrix-bridge
          # ];
        };
    })
    # weechat-matrix-rs # heavy compile
    wf-recorder
    # wikiman # non-editable sources
    # winboat
    wiki-tui
    wine-wayland
    winetricks
    wiremix
    wtwitch

    # X
    xdg-ninja
    xdg-user-dirs
    xdg-desktop-portal-termfilechooser
    xeyes

    # Y
    yewtube
    youtube-tui
    ytfzf
    ytdl-sub

    # Z
    zbar
  ];

  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "affinity-v3"
      "affinity-extracted-sources"
      "bitwig-studio-unwrapped"
      "bluebubbles"
      "aseprite"
      "graphite"
      "lutris"
      "objectbox-linux"
      "pureref"
      "reaper"
      "steam"
      "steam-original"
      "steam-unwrapped"
      "steam-run"
      "steamcmd"
      "steam-tui"
      "stremio-linux-shell"
    ];
}
