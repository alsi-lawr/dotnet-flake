{
  description = "Dotnet setup";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    dotnet-workspace-explorer = {
      url = "git+ssh://git@github.com/alsi-lawr/dotnet-workspace-explorer.git?ref=master&rev=34cfb957a62dc44ab12d61db895794a9a1873dd5";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dotnet-package-explorer = {
      url = "git+ssh://git@github.com/alsi-lawr/dotnet-package-explorer.git?ref=master&rev=30e1ad95c8ad24908ec44d6e5e3ac9161b6e09b8";
      inputs.workspace-explorer.url = "git+ssh://git@github.com/alsi-lawr/dotnet-workspace-explorer.git?ref=master&rev=820530310becaf2b7530aba9fbc3215ae1256cbe";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      dotnet-workspace-explorer,
      dotnet-package-explorer,
      ...
    }:
    {
      homeModules.default =
        { pkgs, ... }:
        let
          dotnetCombined =
            with pkgs.dotnetCorePackages;
            combinePackages [
              sdk_8_0
              sdk_9_0
              sdk_10_0
            ];
        in
        {
          _module.args = {
            inherit dotnet-workspace-explorer dotnet-package-explorer;
          };

          imports = [ ./tools.nix ];

          home.packages = [ dotnetCombined ];

          home.sessionVariables = {
            DOTNET_ROOT = "${dotnetCombined}/share/dotnet";
          };
        };
    };
}
