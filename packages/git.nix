{
  programs.git = {
    enable = true;


    settings = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      fetch.prune = true;
      core.editor = "nvim";

      user = {
        name = "Rui Oliveira";
        email = "rpoliveira02@gmail.com";
      };
    };

    signing = {
      key = "~/.ssh/id_ed25519.pub";
      signByDefault = true;
      format = "ssh";
    };

    includes = [
      {
        condition = "hasconfig:remote.*.url:git@gitlab.inesctec.pt:*/**";
        contents = {
          user.name = "Rui Pedro Oliveira";
          user.email = "rui.v.oliveira@inesctec.pt";
        };
      }
    ];
  };
}
