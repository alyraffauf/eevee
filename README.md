# eevee

My [NVF](https://github.com/NotAShelf/nvf) modules for Neovim and packaged
AstroNvim configurations (`sylveon` and `leafeon`).

## Use Sylveon or Leafeon

Run Sylveon (full language pack) or Leafeon (slim variant omitting `ansible`,
`build`, `jvm`, `otherLanguages`, and the bundled Rust toolchain while keeping
`rust-analyzer` and `imagemagick`) directly:

```sh
nix run github:alyraffauf/eevee#sylveon
nix run github:alyraffauf/eevee#leafeon
```

To use either configuration in your own NVF build, add the flake input and
import its module:

```nix
{
  inputs.eevee.url = "github:alyraffauf/eevee";

  imports = [inputs.eevee.neovimModules.sylveon]; # or neovimModules.leafeon
}
```

`neovimModules.default` is an alias for `neovimModules.sylveon`.

## Use individual modules

`neovimModules.base` provides the pinned plugins and Lazy setup. Import it
before the modules you want:

```nix
{
  imports = [
    inputs.eevee.neovimModules.base
    inputs.eevee.neovimModules.astronvim
    inputs.eevee.neovimModules.astrocommunity
    inputs.eevee.neovimModules.treesitter
  ];
}
```

## Repository layout

```text
nix/nvim/           Reusable NVF modules
nix/packages/       Packaged editors
```

## Development

Enter the pinned development shell with `nix develop`, or run `direnv allow` to
load it automatically. Then run:

```sh
nix fmt
nix flake check
```

After changing an editor or its imported modules, build and test the packages:

```sh
nix build .#sylveon .#leafeon
nix run .#sylveon
nix run .#leafeon
```

This project is available under the [MIT License](LICENSE.md).
