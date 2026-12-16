{ pkgs, ... }:

{
  news.display = "silent";

  imports = [ 
    ../packages/nvim.nix
    ../packages/zsh.nix
    ../packages/tmux.nix
    ../packages/ai.nix
    ../packages/git.nix
    ../packages/htop.nix
  ];

  home.packages = with pkgs; [
    # Archive / compression
    zip
    unzip
    p7zip
    gzip
    bzip2
    xz
    zstd
    gnutar

    # Download tools
    curl
    wget

    # System utilities
    coreutils
    findutils
    gnugrep
    gnused
    gawk
    which
    file
    tree

    # Disk and filesystem
    util-linux

    # Process monitoring
    btop
    lsof
    psmisc

    # Networking
    iproute2
    iputils
    dnsutils
    traceroute
    tcpdump
    nmap

    # Development / terminal
    man
    man-pages

    # System information
    pciutils
    usbutils
    lshw

    # Other useful tools
    rsync
    jq
    yq
    fd
    ncdu

    # Development tools nice-to-haves
    python3
    ghc
  ];
}
