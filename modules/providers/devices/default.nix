{
  lib,
  config,
  pkgs,
  ...
}:
let
  inherit (lib) types;
  cfg = config.providers.devices;
in
{
  options.providers.devices = {
    backend = lib.mkOption {
      type = types.enum [
        "keventd"
        "mdevd"
        "eudev"
        "gardendevd"
      ];
    };
    libudev = {
      package = lib.mkOption {
        type = types.nullOr types.package;
        default =
          if cfg.backend == "gardendevd" then
            pkgs.libudev-garden
          else if (cfg.backend == "mdevd") || (cfg.backend == "keventd") then
            pkgs.libudev-zero
          else
            null;
        defaultText = lib.literalExpression "null";
        description = ''
          The package to use for `libudev`.
        '';
      };
    };
  };
}
