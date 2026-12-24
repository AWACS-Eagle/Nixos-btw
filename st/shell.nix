{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  nativeBuildInputs = [pkgs.gcc pkgs.pkg-config pkgs.gnumake];
  buildInputs = with pkgs; [
    xorg.libX11
    xorg.libXft
    xorg.libXext
    ncurses
    fontconfig
    freetype
  ];
}
