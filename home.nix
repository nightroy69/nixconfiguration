{ config, pkgs,inputs, ... }: {
  home.username = "roy";
  home.homeDirectory = "/home/roy";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    fastfetch
    brightnessctl
    btop
    cava
    discord
    brave
    bottles
    git
    lavat
    gnome-disk-utility
    gparted
    baobab
    btrfs-progs
    jdk
    spotify-spotx
    tty-clock
    pavucontrol
    cliphist
    wl-clipboard
    kitty
    nerd-fonts.jetbrains-mono
    unrar
  ];

  fonts.fontconfig.enable = true;

  #xdg.configFile."niri".source = ./niri;
  #xdg.configFile."kitty".source = ./kitty;
  #xdg.configFile."fastfetch".source = ./fastfetch;
  #xdg.configFile."noctalia".source = ./noctalia;

  #imports = [
  #inputs.noctalia.homeModules.default
  #];

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      fastfetch
    '';
  };

  #programs.noctalia = {
   #enable = true;
  #};

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.home-manager.enable = true;

  #xdg.configFile."niri/config.kdl".source =
  #  pkgs.runCommand "niri-config-checked"
   #   {
  #      nativeBuildInputs = [ pkgs.niri ];
   #   }
   #   ''
    #    niri validate --config ${./config.kdl}
     #   cp ${./config.kdl} $out
      #'';
}
