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
}
