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

  styleArgs = {
    snakeCase = {
      scream = false;
      keepAcronyms = false;
      capitalize = false;
      sep = "_";
    };
    snakeCaseKeepAcronyms = {
      scream = false;
      keepAcronyms = true;
      capitalize = false;
      sep = "_";
    };
    pascalCase = {
      scream = false;
      keepAcronyms = false;
      capitalize = true;
      sep = "";
    };
    pascalCaseKeepAcronyms = {
      scream = false;
      keepAcronyms = true;
      capitalize = true;
      sep = "";
    };
    screamingSnakeCase = {
      scream = true;
      keepAcronyms = false;
      capitalize = false;
      sep = "_";
    };
    kebabCase = {
      scream = false;
      keepAcronyms = false;
      capitalize = false;
      sep = "-";
    };
    kebabCaseKeepAcronyms = {
      scream = false;
      keepAcronyms = true;
      capitalize = false;
      sep = "-";
    };
    cobolCase = {
      scream = true;
      keepAcronyms = false;
      capitalize = false;
      sep = "-";
    };
    trainCase = {
      scream = false;
      keepAcronyms = false;
      capitalize = true;
      sep = "-";
    };
    trainCaseKeepAcronyms = {
      scream = false;
      keepAcronyms = true;
      capitalize = true;
      sep = "-";
    };
    flatCase = {
      scream = false;
      keepAcronyms = false;
      capitalize = false;
      sep = "";
    };
    flatCaseKeepAcronyms = {
      scream = false;
      keepAcronyms = true;
      capitalize = false;
      sep = "";
    };
    upperFlatCase = {
      scream = true;
      keepAcronyms = false;
      capitalize = false;
      sep = "";
    };
  };

  toCase =
    {
      scream,
      keepAcronyms,
      capitalize,
      sep,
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

  casifyAttrs =
    {
      scream,
      keepAcronyms,
      capitalize,
      sep,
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
                name = toCase args name;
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
    "abort"
    "baseNameOf"
    "break"
    "derivation"
    "derivationStrict"
    "dirOf"
    "false"
    "fetchGit"
    "fetchMercurial"
    "fetchTarball"
    "fetchTree"
    "fromTOML"
    "isNull"
    "map"
    "null"
    "placeholder"
    "removeAttrs"
    "throw"
    "toString"
    "true"
  ];

  caseImport =
    {
      scream,
      keepAcronyms,
      capitalize,
      sep,
      ...
    }@args:
    let
      caseBuiltins = casifyAttrs args {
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
                name = toCase args name;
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
                casedExtra = casifyAttrs args { target = extraScope; };
              in
              builtins.scopedImport (mkScope (currentExtra // casedExtra));

            import = builtins.scopedImport scope;
          };

          imports = casifyAttrs args {
            target = baseImports;
            depth = 1;
            skip = [ ];
          };

          casedBuiltins = toCase args "builtins";

          builtin =
            caseBuiltins
            // imports
            // {
              builtins = builtin;
            }
            // (if casedBuiltins == "builtins" then { } else { ${casedBuiltins} = builtin; });

          subscope = (if casedBuiltins == "builtins" then { } else { ${casedBuiltins} = builtin; }) // {
            builtins = builtin;
          };

          scope = extraGlobals // imports // subscope // currentExtra;
        in
        scope;
    in
    builtins.scopedImport (mkScope { });
in
{
  inherit casifyAttrs toCase caseImport;

  snakify_attrs = casifyAttrs styleArgs.snakeCase;
  to_snake_case = toCase styleArgs.snakeCase;
  snake_import = caseImport styleArgs.snakeCase;

  snakify_attrs_keep_acronyms = casifyAttrs styleArgs.snakeCaseKeepAcronyms;
  to_snake_case_keep_acronyms = toCase styleArgs.snakeCaseKeepAcronyms;
  snake_import_keep_acronyms = caseImport styleArgs.snakeCaseKeepAcronyms;

  PascalifyAttrs = casifyAttrs styleArgs.pascalCase;
  ToPascalCase = toCase styleArgs.pascalCase;
  PascalImport = caseImport styleArgs.pascalCase;

  PascalifyAttrsKeepAcronyms = casifyAttrs styleArgs.pascalCaseKeepAcronyms;
  ToPascalCaseKeepAcronyms = toCase styleArgs.pascalCaseKeepAcronyms;
  PascalImportKeepAcronyms = caseImport styleArgs.pascalCaseKeepAcronyms;

  SCREAMING_SNAKIFY_ATTRS = casifyAttrs styleArgs.screamingSnakeCase;
  TO_SCREAMING_SNAKE_CASE = toCase styleArgs.screamingSnakeCase;
  SCREAMING_SNAKE_IMPORT = caseImport styleArgs.screamingSnakeCase;

  kebabify-attrs = casifyAttrs styleArgs.kebabCase;
  to-kebab-case = toCase styleArgs.kebabCase;
  kebab-import = caseImport styleArgs.kebabCase;

  kebabify-attrs-keep-acronyms = casifyAttrs styleArgs.kebabCaseKeepAcronyms;
  to-kebab-case-keep-acronyms = toCase styleArgs.kebabCaseKeepAcronyms;
  kebab-import-keep-acronyms = caseImport styleArgs.kebabCaseKeepAcronyms;

  COBOLIFY-ATTRS = casifyAttrs styleArgs.cobolCase;
  TO-COBOL-CASE = toCase styleArgs.cobolCase;
  COBOL-IMPORT = caseImport styleArgs.cobolCase;

  Trainify-Attrs = casifyAttrs styleArgs.trainCase;
  To-Train-Case = toCase styleArgs.trainCase;
  Train-Import = caseImport styleArgs.trainCase;

  Trainify-Attrs-Keep-Acronyms = casifyAttrs styleArgs.trainCaseKeepAcronyms;
  To-Train-Case-Keep-Acronyms = toCase styleArgs.trainCaseKeepAcronyms;
  Train-Import-Keep-Acronyms = caseImport styleArgs.trainCaseKeepAcronyms;

  flatifyattrs = casifyAttrs styleArgs.flatCase;
  toflatcase = toCase styleArgs.flatCase;
  flatimport = caseImport styleArgs.flatCase;

  flatifyattrskeepacronyms = casifyAttrs styleArgs.flatCaseKeepAcronyms;
  toflatcasekeepacronyms = toCase styleArgs.flatCaseKeepAcronyms;
  flatimportkeepacronyms = caseImport styleArgs.flatCaseKeepAcronyms;

  UPPERFLATIFYATTRS = casifyAttrs styleArgs.upperFlatCase;
  TOUPPERFLATCASE = toCase styleArgs.upperFlatCase;
  UPPERFLATIMPORT = caseImport styleArgs.upperFlatCase;
}
