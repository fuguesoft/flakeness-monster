{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    extraConfig = ''
      #znc-for-now
      Host nixos-server
        # Hostname nixos-server
        Hostname 192.168.0.187
        Port 5454
        User fugue
        IdentityFile ~/.ssh/znc_ed25519
        IdentitiesOnly yes

      # konohagakure
      Host konohagakure
        Hostname 192.168.0.130
        Port 5454
        # Port 22
        User root
        IdentityFile ~/.ssh/_anbu
        IdentitiesOnly yes

      Host hokagerock
        Hostname 192.168.0.130
        Port 5454
        User shika
        IdentityFile ~/.ssh/_konohagakure
        IdentitiesOnly yes

      ## GIT
      # work hub
      Host work.github.com
        HostName github.com
        User git
        IdentityFile ~/.ssh/_hub_ed25519_work
        IdentitiesOnly yes

      # Personal github account
      Host github.com
        HostName github.com
        User git
        IdentityFile ~/.ssh/hub_ed25519_nix
        IdentitiesOnly yes

      # work lab
      Host work.gitlab.com work.freedesktop.org
        HostName gitlab.com
        User git
        IdentityFile ~/.ssh/_lab_ed25519_work
        IdentitiesOnly yes

      # Personal gitlab account
      Host gitlab.com freedesktop.org
        HostName gitlab.com
        User git
        IdentityFile ~/.ssh/_lab_ed25519
        IdentitiesOnly yes

      # Personal codeberg account
      Host codeberg.org
        Hostname codeberg.org
        User git
        IdentityFile ~/.ssh/_berg_ed25519
        IdentitiesOnly yes

      # Personal tsuki account
      Host tsuki
        Hostname git.tsuki.games
        User git
        IdentityFile ~/.ssh/_tsuki_ed25519
        IdentitiesOnly yes

      Host *
        ControlMaster auto
        # ControlPath ~/.ssh/sockets/%r@%h-%p
        ControlPersist 600
        AddKeysToAgent yes
    '';
    # allows for setting extraConfig
    settings."*" = { };
    # matchBlocks."*" = { };

  };

}
