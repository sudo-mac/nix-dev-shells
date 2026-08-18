{
    description = "my nix shells";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
        flake-utils.url = "github:numtide/flake-utils";
    };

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
                scripts = import ./pogo-root/scripts.nix { inherit pkgs; };
                dependencies = import ./crdroid-builder-shell/dependencies.nix { inherit pkgs; };
            in
            {
                devShells = {

                    crdroid-builder = pkgs.mkShell {
                        buildInputs = with pkgs; [ ] ++ dependencies;

                        shellHook = ''
                            export USE_CCACHE=1
                            export CCACHE_DIR="$HOME/.ccache"
                        '';
                    };

                    pogo = pkgs.mkShell {
                        buildInputs =
                            with pkgs;
                            [
                                android-tools
                                scrcpy
                                usbmuxd
                            ]
                            ++ scripts;
                        shellHook = ''
                            alias exit="adb kill-server && exit"
                            adb start-server &> /dev/null
                            echo
                            fastfetch --logo android
                            echo
                            echo "Android Rooting and PoGo Spoofing Environment is running!"
                            cd /mnt/e-Garage/Android/
                        '';
                    };

                };
            }
        );
}
