{ pkgs, ... }:
{

  programs.mpv = {
    enable = true;
    scripts = with pkgs.mpvScripts; [
      mpris
      # mpvacious
      videoclip
      uosc # we like this
      # inputs.mpv-youtube-search.packages.${pkgs.stdenv.hostPlatform.system}.mpv-youtube-search
    ];
    # syntax
    # [Shift+][Ctrl+][Alt+][Meta+]<key> [{<section>}] <command> ( ; <command> )*

    bindings = {
      # check valid inputs with `mpv --idle --input-test`
      "'" = "script-binding commands/open";
      "y" = "nonscalable script-binding uosc/copy-to-clipboard";
      "p" = "nonscalable script-binding uosc/paste";
      "tab" = "script-binding uosc/toggle-ui";
      "space" = "cycle pause; script-binding uosc/decide-pause-indicator";
      "/" = "script-message-to uosc menu_type_to_search";
      # "/" = "nonscalable script-binding uosc/menu_type_to_search";
      "o" = "script-message-to uosc flash-elements timeline,progress,top_bar,controls";
      "ø" = "script-message-to uosc toggle-elements top_bar";
      "alt+o" = "script-message-to uosc flash-elements top_bar";
      "O" = "script-message-to uosc toggle-elements timeline,progress,top_bar,controls";
      "g-x" = "nonscalable script-binding uosc/shuffle";
      "ctrl+y" = "nonscalable script-binding uosc_yt_search/open-menu";
      # "ctrl+y" = "nonscalable script-message-to uosc menu-next";

      # menus
      "ctrl+n" = "nonscalable repeatable script-message-to uosc menu-next";
      "ctrl+p" = "nonscalable repeatable script-message-to uosc menu-prev";
      "ctrl+j" = "nonscalable script-binding uosc/menu-end";
      "ctrl+k" = "nonscalable script-binding uosc/menu-start";
      "ctrl+l" = "nonscalable cycle-values loop-playlist inf no";
      "g-K" = "nonscalable script-binding uosc/menu-end";
      "g-a" = "nonscalable script-binding uosc/audio";
      "g-c" = "nonscalable script-binding uosc/chapters";
      "g-d" = "nonscalable script-binding uosc/download-subtitles";
      "g-e" = "nonscalable script-binding uosc/editions";
      "g-k" = "nonscalable script-binding uosc/keybinds";
      "g-m" = "nonscalable script-binding uosc/menu";
      "g-o" = "nonscalable script-binding uosc/open-file";
      "g-p" = "nonscalable script-binding uosc/playlist";
      "g-s" = "nonscalable script-binding uosc/subtitles";
      "g-v" = "nonscalable script-binding uosc/video";

      # volume
      "m" = "no-osd cycle mute; nonscalable script-binding uosc/flash-volume";
      "0" = "no-osd add volume 2; nonscalable script-binding uosc/flash-volume";
      "9" = "no-osd add volume -2; nonscalable script-binding uosc/flash-volume";
      "=" = "no-osd set volume 100; nonscalable script-binding uosc/flash-volume;";
    };

    scriptOpts = {
      uosc = {
        pause_indicator = "manual";
        # top_bar = "no-border";
        top_bar = "always";
        top_bar_size = 40;
        top_bar_title = "yes";
        # top_bar_title=''${?pause==yes:⏸}${?mute==yes:🔇}${?ontop==yes:📌}${user-data/format-filename}'';
      };
      console = {
        font_size = 16;
        scale_with_window = "no";
      };
    };

    config = {
      # General QoL improvements
      hwdec = "auto";
      vo = "gpu";
      slang = "en,eng,enUS,en-US";
      sub-auto = "fuzzy";

      # osd-scale-by-window = "";
      # native-keyrepeat = "yes";

      # what's this?
      sid = 1;

      # Pass cookies to yt-dlp inside mpv
      # ytdl-raw-options = "cookies-from-browser=firefox";

      # Force highest quality 1080p video + best audio
      ytdl-format = "bestvideo[vcodec^=avc1][height<=1080]+bestaudio/best";

      # keep-open = "yes";
      # input-ipc-server = "/tmp/mpv-socket";
      # force-window = "yes";
      save-watch-history = "yes";

    };

    profiles = {
      console-subs = {
        profile-desc = "move subs to top when console is open";
        profile-cond = "p['user-data/mpv/console/open']";
        profile-restore = "copy";
        sub-align-y = "top";
      };
    };
  };

  programs.yt-dlp = {
    enable = true;
    # package = pkgs.yt-dlp.overrideAttrs (
    #   final: prev: {
    #     version = "yt-dlp-nightly-2026.08.17.073947";
    #     src = pkgs.fetchFromGitHub {
    #       owner = "yt-dlp";
    #       repo = "yt-dlp";
    #       rev = "f1896c57f5ba4b92741bb509790837d6838ec99e";
    #       hash = "sha256-suCz+O7d6DT4ocU/et4gOfhePNaD8mrGEpbfKEOrjr4=";
    #     };
    #   }
    # );
  };

}
