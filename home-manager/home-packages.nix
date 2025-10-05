{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    # desktop
    obsidian
    anki
    telegram-desktop
    pavucontrol
    imv
    vesktop

    #file manager
    nemo
    nemo-preview

    # cli
    hyprpicker
    cava
    firefoxpwa
    playerctl

    # fonts
    jetbrains-mono
    noto-fonts
    font-awesome
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    dejavu_fonts
    noto-fonts-lgc-plus
    texlivePackages.hebrew-fonts
    noto-fonts-emoji
    powerline-fonts
    powerline-symbols
  ];
}
