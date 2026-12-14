_: {
  flake.neovimModules.extraPackages = {pkgs, ...}: {
    config.vim.extraPackages = with pkgs; [
      curl
      gitMinimal
      imagemagick
      tree-sitter
    ];
  };
}
