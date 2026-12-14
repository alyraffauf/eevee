_: {
  flake.neovimModules.jvm = {
    lib,
    pkgs,
    ...
  }: {
    config = {
      vim.extraPackages = lib.mkAfter [
        pkgs.clojure-lsp
        (pkgs.jdt-language-server.override {jdk25 = pkgs.jdk25_headless;})
        (pkgs.kotlin-language-server.override {openjdk = pkgs.jdk21_headless;})
      ];
      eevee.astroLspOpts.servers = lib.mkAfter ["clojure_lsp" "jdtls" "kotlin_language_server"];
    };
  };
}
