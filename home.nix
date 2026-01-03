{ lib, pkgs, ... }:

{
  home = {
    packages = with pkgs; [
      hello
      nixfmt-rfc-style
      statix
    ];
    username = "solomonmekuria";
    homeDirectory = "/home/solomonmekuria/";

    stateVersion = "25.11";
    file = {
      "hello.txt" = {
        text = ''
          #!/usr/bin/env bash
          echo "Hello, world!"
          echo "BOOOOOOOOP"
        '';
        executable = true;
      };
    };
  };
  programs = {
    fish = {
      enable = true;
    };
    home-manager = {
      enable = true;
    };
    neovim = {
      enable = true;
      viAlias = true; # Optional: creates `vi` alias
      vimAlias = true; # Optional: creates `vim` alias
    };

  };
}
