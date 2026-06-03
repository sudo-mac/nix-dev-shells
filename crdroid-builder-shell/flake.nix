{
  description = "crDroid builder shell";

  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            SDL
            bc
            binutils
            bison
            ccache
            curl
            flex
            gcc
            git
            git-lfs
            glibc.dev
            gnumake
            gnupg
            gperf
            imagemagick
            libxml2
            libxslt
            lz4
            lzop
            ncurses
            ncurses.dev
            openssl
            pkg-config
            pkgsi686Linux.ncurses
            pkgsi686Linux.readline
            pkgsi686Linux.zlib
            pngcrush
            readline
            rsync
            schedtool
            squashfsTools
            wxwidgets_3_2
            zip
            zlib
            zlib.dev
          ];

          inputsFrom = [ ];

          shellHook = ''
            export USE_CCACHE=1
            export CCACHE_DIR="$HOME/.ccache"
          '';
        };
      }
    );
}
