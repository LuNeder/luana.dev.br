{
  description = "My website.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }: let
    systems = [ "x86_64-linux" "aarch64-linux" ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in rec {
    devShells = forAllSystems (system: {
      default =
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.mkShell {
          packages = [
            pkgs.git
            pkgs.zsh
            (pkgs.ruby.withPackages (ps: with ps; [
              jekyll
              jekyll-remote-theme
              jekyll-sass-converter
              jekyll-feed
              jekyll-seo-tag
              jekyll-sitemap
              jekyll-redirect-from
              kramdown
              kramdown-parser-gfm
              webrick
            ]))
          ];
          shellHook = "zsh";
        };
    });
  };
}
