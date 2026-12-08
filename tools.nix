{
  pkgs,
  dotnet-workspace-explorer,
  dotnet-package-explorer,
  ...
}:

let
  system = pkgs.stdenv.hostPlatform.system;
  dotnetWorkspaceExplorer = dotnet-workspace-explorer.packages.${system}.default;
  dotnetPackageExplorer = dotnet-package-explorer.packages.${system}.default;

  centralisedPackageConverter = pkgs.buildDotnetGlobalTool {
    pname = "central-pkg-converter";
    nugetName = "CentralisedPackageConverter";
    version = "1.0.74";

    nugetHash = "sha256-byMgF9JsLJzOqBMrnfB/35y1iTM++zMe4V1BZkDr2Rs=";
  };
in
{
  home.packages = with pkgs; [
    centralisedPackageConverter
    csharp-ls
    csharpier
    dotnet-ef
    dotnetWorkspaceExplorer
    dotnetPackageExplorer
    fsautocomplete
    fantomas
  ];
}
