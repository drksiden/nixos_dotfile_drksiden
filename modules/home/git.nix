{ ... }:
{
  programs.git = {
    enable = true;
    userName = "drksiden";
    userEmail = "dev@drksiden.com";
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = false;
      core.editor = "nvim";
    };
  };
  programs.ssh = {
  enable = true;
  matchBlocks = {
    "github.com" = {
      hostname = "github.com";
      identityFile = "~/.ssh/id_ed25519";
    };
  };
};
}
