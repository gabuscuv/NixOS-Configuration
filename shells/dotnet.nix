{
  pkgs ? import <nixpkgs> {
    config = {
      allowUnfree = true;
    };
  },
}:
let
  dotnetPkg = (
    with pkgs.dotnetCorePackages;
    combinePackages [
      dotnet_8.sdk
      dotnet_10.sdk
    ]
  );

in
pkgs.mkShell {
  name = "unity-shell";

  packages = with pkgs; [
    dotnetPkg

    # Avalonia / X11
    libX11
    libICE
    libSM
    fontconfig

    # Usually useful for Skia/Avalonia
    freetype
    libGL
    mesa

    # Fonts
    dejavu_fonts

  ];

  shellHook = ''
    # DotNet
    export DOTNET_ROOT=${dotnetPkg}
    export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [
            pkgs.libX11
            pkgs.libICE
            pkgs.libSM
            pkgs.fontconfig
            pkgs.freetype
            pkgs.libGL
            pkgs.mesa
          ]}:$LD_LIBRARY_PATH"
    echo "🔷 Dotnet devShell loaded"
  '';
}
