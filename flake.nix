{
  description = "Qt6 dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [
          cmake
          ninja
          pkg-config
          gdb
          clang-tools          # clangd for Zed
          qt6.wrapQtAppsHook   # sets up Qt plugin/QML paths
          makeWrapper
        ];

        buildInputs = with pkgs; [
          qt6.qtbase
          qt6.qtdeclarative    # QML, Quick, QuickControls2
          qt6.qtshadertools
          qt6.qtsvg
          qt6.qtwayland
          qt6.qttools
          libGL
          libxkbcommon
        ];

        shellHook = ''
          # export the Qt environment so ./build/yourapp runs directly
          setQtEnvironment=$(mktemp)
          makeWrapper "$(type -p sh)" "$setQtEnvironment" "''${qtWrapperArgs[@]}"
          sed "/^exec/d" -i "$setQtEnvironment"
          source "$setQtEnvironment"
        '';
      };
    };
}
