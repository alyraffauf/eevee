_: {
  flake.neovimModules.rust = {
    lib,
    pkgs,
    config,
    ...
  }: let
    inline = lib.generators.mkLuaInline;
    mkDirSpec = name: package: extra:
      {
        inherit name;
        dir = "${package}";
      }
      // extra;
  in {
    options.eevee.rust.bundleToolchain = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Bundle cargo, rustc, clippy, and rustfmt in vim.extraPackages.";
    };

    config = {
      vim.extraPackages = lib.mkAfter (
        [pkgs.rust-analyzer]
        ++ lib.optionals config.eevee.rust.bundleToolchain [
          pkgs.cargo
          pkgs.rustc
          pkgs.clippy
          pkgs.rustfmt
        ]
      );

      eevee.grammarPackages = lib.mkAfter [pkgs.vimPlugins.nvim-treesitter.grammarPlugins.rust];
      eevee.astroLspOpts.servers = lib.mkAfter ["rust_analyzer"];
      eevee.plugins = {
        communityImports = lib.mkAfter [{"import" = "astrocommunity.pack.rust";}];
        "crates.nvim" = [(mkDirSpec "crates.nvim" config.eevee.sources.cratesNvim {})];
        rustaceanvim = [
          (mkDirSpec "rustaceanvim" config.eevee.sources.rustaceanvim {
            init = inline ''
              function()
                if vim.fn.executable("codelldb") == 0 then
                  local settings = vim.g.rustaceanvim or {}
                  settings.dap = settings.dap or {}
                  settings.dap.adapter = false
                  vim.g.rustaceanvim = settings
                end
              end
            '';
          })
        ];
      };
    };
  };
}
