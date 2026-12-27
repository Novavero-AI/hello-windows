let
  nova-pkgs = builtins.fetchTarball {
    url = "https://github.com/Novavero-AI/nova-pkgs/archive/946229ef4c36731cddafbc1bbb832a28dd39f920.tar.gz";
    sha256 = "sha256-2ABIXRb5qSbHnBsTzShJWIgi/X//uPRRbGiKMmC6g/Y=";
  };
  pkgs = import nova-pkgs { };
in
pkgs.rustPlatform.buildRustPackage {
  pname = "hello-windows";
  version = "0.1.0";
  src = builtins.path {
    name = "hello-windows-source";
    path = ./.;
    filter = path: type: !(baseNameOf path == ".git" || builtins.elem (baseNameOf path) [ "target" "result" "result-bundle" "default.nix" ] && builtins.pathExists (dirOf path + "/Cargo.lock"));
  };
  cargoLock.lockFile = ./Cargo.lock;
}
