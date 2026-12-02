{
  programs.ssh = {
    enable = true;

    enableDefaultConfig = false;

    matchBlocks = {
      "*" = {
        serverAliveInterval = 60;
        serverAliveCountMax = 3;
        hashKnownHosts = true;
        identityFile = "~/.ssh/id_ed25519";
        addKeysToAgent = "yes";
      };

      "github.com" = {
        user = "git";
      };

      "gitlab.inesctec.pt" = {
        user = "git";
      };

      "cloud107" = {
        hostname = "192.168.112.130";
        user = "gsd";
        forwardAgent = true;
      };

      "cloud130" = {
        hostname = "192.168.112.130";
        user = "gsd";
        forwardAgent = true;
      };

      "alibaba" = {
        hostname = "192.168.112.4";
        user = "gsd";
        forwardAgent = true;
      };
    };
  };

  services.ssh-agent.enable = true;
}
