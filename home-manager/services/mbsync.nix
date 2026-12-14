{ config, ... }:
{
  services.mbsync = {
    enable = true;
    configFile = "/home/fugue/.config/mbsync/mbsyncrc";
    # configFile = "${config.environment.sessionVariables.XDG_CONFIG_HOME}/mbsync/mbsyncrc";
    frequency = "*:0/5";
  };

  services.imapnotify = {
    enable = false;
  };
}
