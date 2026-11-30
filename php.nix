{ version }:

let
  upstream = builtins.getFlake "github:fossar/nix-phps/52bff7749fc19455c722f20b4af0a2e1cef19d54";
  php = upstream.packages.x86_64-linux."php${version}";
in
{
  # The stock package includes GD, ZIP, intl, bcmath, mysqli and PDO MySQL.
  binaryPaths = builtins.concatStringsSep "\n" [ php.outPath php.extensions.xdebug.outPath ];
  runtime = php.withExtensions ({ enabled, all }: enabled ++ [ all.xdebug ]);
}
