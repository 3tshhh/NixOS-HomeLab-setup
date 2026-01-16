{ config, pkgs, ... }:

{
  # Enable Docker
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
  };

  # Docker CLI + docker-compose
  environment.systemPackages = with pkgs; [
    docker
    docker-compose
  ];

  # Allow your user to run docker without sudo
  users.users.etsh.extraGroups = [ "docker" ];

  # Optional but recommended
  networking.firewall.trustedInterfaces = [ "docker0" ];
}

