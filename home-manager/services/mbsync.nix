{
  services.mbsync = {
    enable = true;
    configFile = "$XDG_CONFIG_HOME/mbsync/mbsyncrc";
    frequency = "*:0/5";
  };
}
