{ writeShellScriptBin, uv }:

let
  version = "0.1.2";
in
# freehand-ai needs anthropic>=1.13,<2, which no nixpkgs channel ships, so run the pinned PyPI release through uv.
writeShellScriptBin "freehand" ''
  exec ${uv}/bin/uv tool run --python 3.12 --from freehand-ai==${version} freehand "$@"
''
