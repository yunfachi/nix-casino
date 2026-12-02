let
  upperChars = [
    "A"
    "B"
    "C"
    "D"
    "E"
    "F"
    "G"
    "H"
    "I"
    "J"
    "K"
    "L"
    "M"
    "N"
    "O"
    "P"
    "Q"
    "R"
    "S"
    "T"
    "U"
    "V"
    "W"
    "X"
    "Y"
    "Z"
  ];

  lowerChars = [
    "a"
    "b"
    "c"
    "d"
    "e"
    "f"
    "g"
    "h"
    "i"
    "j"
    "k"
    "l"
    "m"
    "n"
    "o"
    "p"
    "q"
    "r"
    "s"
    "t"
    "u"
    "v"
    "w"
    "x"
    "y"
    "z"
  ];

  toLower = builtins.replaceStrings upperChars lowerChars;
  toUpper = builtins.replaceStrings lowerChars upperChars;

  toCapitalize =
    part:
    let
      len = builtins.stringLength part;
    in
    if len == 0 then
      ""
    else
      toUpper (builtins.substring 0 1 part) + toLower (builtins.substring 1 (len - 1) part);

  toSnakeCase' =
    {
      scream ? false,
      keepAcronyms ? false,
      capitalize ? false,
      sep ? "_",
      ...
    }:
    string:
    let
      transformPart =
        part:
        if scream then
          toUpper part
        else if keepAcronyms && builtins.match "[A-Z]{2,}.*" part != null then
          part
        else if capitalize then
          toCapitalize part
        else
          toLower part;

      applySplit =
        regex: parts:
        builtins.concatMap (
          part:
          if builtins.isList part then
            [ part ]
          else
            builtins.concatMap (
              subPart:
              if builtins.isList subPart then
                [
                  (builtins.elemAt subPart 0)
                  [ sep ]
                  (builtins.elemAt subPart 1)
                ]
              else if subPart == "" then
                [ ]
              else
                [ subPart ]
            ) (builtins.split regex part)
        ) parts;

      mergeAdjacentStrings =
        parts:
        builtins.foldl' (
          acc: part:
          if
            builtins.isList part
            || acc == [ ]
            || builtins.isList (builtins.elemAt acc (builtins.length acc - 1))
          then
            acc ++ [ part ]
          else
            let
              lastIdx = builtins.length acc - 1;
              init = builtins.genList (i: builtins.elemAt acc i) lastIdx;
              last = builtins.elemAt acc lastIdx;
            in
            init ++ [ (last + part) ]
        ) [ ] parts;

      step1 = mergeAdjacentStrings (applySplit "([A-Z]+)([A-Z][a-rt-z]|[A-Z]s[a-z])" [ string ]);
      step2 = mergeAdjacentStrings (applySplit "([a-z0-9])([A-Z])" step1);
    in
    builtins.concatStringsSep "" (
      builtins.map (part: if builtins.isList part then builtins.head part else transformPart part) step2
    );

  snakifyAttrs' =
    {
      scream ? false,
      keepAcronyms ? false,
      capitalize ? false,
      sep ? "_",
      ...
    }@args:
    {
      target,
      keepOriginal ? true,
      depth ? 0,
      skip ? [
        "systems"
        "maintainers"
        "platforms"
      ],
    }:
    let
      transform =
        prefix: recurse: attrs:
        if !(builtins.isAttrs attrs) || attrs ? outPath || attrs ? __functor then
          attrs
        else
          let
            names = builtins.attrNames attrs;

            getValue =
              name: value:
              let
                path = if prefix == "" then name else "${prefix}.${name}";
              in
              if builtins.elem path skip then value else recurse path value;

            updated = builtins.mapAttrs getValue attrs;

            renamed = builtins.listToAttrs (
              builtins.map (name: {
                name = toSnakeCase' args name;
                value = updated.${name};
              }) names
            );
          in
          if keepOriginal then renamed // updated else renamed;

      goUnlimited = prefix: attrs: transform prefix goUnlimited attrs;

      goLimited =
        remaining: prefix: attrs:
        if remaining == 0 then attrs else transform prefix (goLimited (remaining - 1)) attrs;
    in
    if depth <= 0 then goUnlimited "" target else goLimited depth "" target;

  globalBuiltins = [
    "baseNameOf"
    "derivationStrict"
    "dirOf"
    "fetchGit"
    "fetchMercurial"
    "fetchTarball"
    "fromTOML"
    "isNull"
    "removeAttrs"
    "scopedImport"
    "toString"
  ];

  snakeImport' =
    {
      scream ? false,
      keepAcronyms ? false,
      capitalize ? false,
      sep ? "_",
      ...
    }@args:
    let
      snakeBuiltins = snakifyAttrs' args {
        target = builtins;
        depth = 0;
        skip = [ ];
      };

      extraGlobals = builtins.listToAttrs (
        builtins.concatMap (
          name:
          if builtins.hasAttr name builtins then
            [
              {
                name = toSnakeCase' args name;
                value = builtins.getAttr name builtins;
              }
            ]
          else
            [ ]
        ) globalBuiltins
      );

      mkScope =
        currentExtra:
        let
          baseImports = {
            scopedImport =
              extraScope:
              let
                snakifiedExtra = snakifyAttrs' args { target = extraScope; };
              in
              builtins.scopedImport (mkScope (currentExtra // snakifiedExtra));

            import = builtins.scopedImport scope;
          };

          imports = snakifyAttrs' args {
            target = baseImports;
            depth = 1;
            skip = [ ];
          };

          builtin =
            snakeBuiltins
            // imports
            // {
              builtins = builtin;
            }
            // (if scream then { BUILTINS = builtin; } else { });

          subscope = (if scream then { BUILTINS = builtin; } else { }) // {
            builtins = builtin;
          };

          scope = extraGlobals // imports // subscope // currentExtra;
        in
        scope;
    in
    builtins.scopedImport (mkScope { });
in
{
  inherit snakifyAttrs' toSnakeCase' snakeImport';

  snakify_attrs = snakifyAttrs' { };
  to_snake_case = toSnakeCase' { };
  snake_import = snakeImport' { };

  snakify_attrs_keep_acronyms = snakifyAttrs' { keepAcronyms = true; };
  to_snake_case_keep_acronyms = toSnakeCase' { keepAcronyms = true; };
  snake_import_keep_acronyms = snakeImport' { keepAcronyms = true; };

  PascalifyAttrs = snakifyAttrs' {
    sep = "";
    capitalize = true;
  };
  ToPascalCase = toSnakeCase' {
    sep = "";
    capitalize = true;
  };
  PascalImport = snakeImport' {
    sep = "";
    capitalize = true;
  };

  PascalifyAttrsKeepAcronyms = snakifyAttrs' {
    sep = "";
    capitalize = true;
    keepAcronyms = true;
  };
  ToPascalCaseKeepAcronyms = toSnakeCase' {
    sep = "";
    capitalize = true;
    keepAcronyms = true;
  };
  PascalImportKeepAcronyms = snakeImport' {
    sep = "";
    capitalize = true;
    keepAcronyms = true;
  };

  SCREAMING_SNAKIFY_ATTRS = snakifyAttrs' { scream = true; };
  TO_SCREAMING_SNAKE_CASE = toSnakeCase' { scream = true; };
  SCREAMING_SNAKE_IMPORT = snakeImport' { scream = true; };

  kebabify-attrs = snakifyAttrs' { sep = "-"; };
  to-kebab-case = toSnakeCase' { sep = "-"; };
  kebab-import = snakeImport' { sep = "-"; };

  kebabify-attrs-keep-acronyms = snakifyAttrs' {
    sep = "-";
    keepAcronyms = true;
  };
  to-kebab-case-keep-acronyms = toSnakeCase' {
    sep = "-";
    keepAcronyms = true;
  };
  kebab-import-keep-acronyms = snakeImport' {
    sep = "-";
    keepAcronyms = true;
  };

  COBOLIFY-ATTRS = snakifyAttrs' {
    sep = "-";
    scream = true;
  };
  TO-COBOL-CASE = toSnakeCase' {
    sep = "-";
    scream = true;
  };
  COBOL-IMPORT = snakeImport' {
    sep = "-";
    scream = true;
  };

  Trainify-Attrs = snakifyAttrs' {
    sep = "-";
    capitalize = true;
  };
  To-Train-Case = toSnakeCase' {
    sep = "-";
    capitalize = true;
  };
  Train-Import = snakeImport' {
    sep = "-";
    capitalize = true;
  };

  Trainify-Attrs-Keep-Acronyms = snakifyAttrs' {
    sep = "-";
    capitalize = true;
    keepAcronyms = true;
  };
  To-Train-Case-Keep-Acronyms = toSnakeCase' {
    sep = "-";
    capitalize = true;
    keepAcronyms = true;
  };
  Train-Import-Keep-Acronyms = snakeImport' {
    sep = "-";
    capitalize = true;
    keepAcronyms = true;
  };

  flatifyattrs = snakifyAttrs' { sep = ""; };
  toflatcase = toSnakeCase' { sep = ""; };
  flatimport = snakeImport' { sep = ""; };

  flatifyattrskeepacronyms = snakifyAttrs' {
    sep = "";
    keepAcronyms = true;
  };
  toflatcasekeepacronyms = toSnakeCase' {
    sep = "";
    keepAcronyms = true;
  };
  flatimportkeepacronyms = snakeImport' {
    sep = "";
    keepAcronyms = true;
  };

  UPPERFLATIFYATTRS = snakifyAttrs' {
    sep = "";
    scream = true;
  };
  TOUPPERFLATCASE = toSnakeCase' {
    sep = "";
    scream = true;
  };
  UPPERFLATIMPORT = snakeImport' {
    sep = "";
    scream = true;
  };
}
