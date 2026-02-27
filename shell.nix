let
    pkgs = import (fetchTarball {
        name = "nixpkgs-26.02.22-unstable";
        url = "https://github.com/NixOS/nixpkgs/archive/d1c15b7d5806.tar.gz";
        sha256 = "08f0iv9rn4d9ha35kblqpkrgbbnfby87bj8fx1839l3r4grqdnvg";
      }) { };

    PROJECT_ROOT = builtins.toString ./.;

    # 1. Initialize: Creates dir and tables
    initDB = pkgs.writeScriptBin "initDB" ''
      mkdir -p .data
      ${pkgs.sqlite}/bin/sqlite3 .data/game.db < schema.sql
      echo "Database initialized at .data/game.db"
    '';

    # 2. Seed: Adds players (Schema matched!)
    seedPlayers = pkgs.writeScriptBin "seedPlayers" ''
      ${pkgs.sqlite}/bin/sqlite3 .data/game.db "INSERT INTO players (name, personality, stats) VALUES ('The Wall', 'Defensive, patient', '{\"agility\": 9, \"power\": 2}');"
      ${pkgs.sqlite}/bin/sqlite3 .data/game.db "INSERT INTO players (name, personality, stats) VALUES ('Ace', 'Aggressive, risky', '{\"agility\": 4, \"power\": 9}');"
      echo "Players seeded."
    '';

in pkgs.mkShell {
  buildInputs = [
    pkgs.opencode

    pkgs.sqlite
    # DB stuff
    initDB
    seedPlayers
  ];

    shellHook = ''
        export OPENCODE_CONFIG_DIR=${PROJECT_ROOT}/opencode/
    '';
}
