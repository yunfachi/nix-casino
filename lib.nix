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

  caseStyles = {
    snakeCase = {
      uppercase = false;
      keepAcronyms = false;
      capitalizeWords = false;
      separator = "_";
    };
    snakeCaseKeepAcronyms = {
      uppercase = false;
      keepAcronyms = true;
      capitalizeWords = false;
      separator = "_";
    };
    pascalCase = {
      uppercase = false;
      keepAcronyms = false;
      capitalizeWords = true;
      separator = "";
    };
    pascalCaseKeepAcronyms = {
      uppercase = false;
      keepAcronyms = true;
      capitalizeWords = true;
      separator = "";
    };
    screamingSnakeCase = {
      uppercase = true;
      keepAcronyms = false;
      capitalizeWords = false;
      separator = "_";
    };
    kebabCase = {
      uppercase = false;
      keepAcronyms = false;
      capitalizeWords = false;
      separator = "-";
    };
    kebabCaseKeepAcronyms = {
      uppercase = false;
      keepAcronyms = true;
      capitalizeWords = false;
      separator = "-";
    };
    cobolCase = {
      uppercase = true;
      keepAcronyms = false;
      capitalizeWords = false;
      separator = "-";
    };
    trainCase = {
      uppercase = false;
      keepAcronyms = false;
      capitalizeWords = true;
      separator = "-";
    };
    trainCaseKeepAcronyms = {
      uppercase = false;
      keepAcronyms = true;
      capitalizeWords = true;
      separator = "-";
    };
    flatCase = {
      uppercase = false;
      keepAcronyms = false;
      capitalizeWords = false;
      separator = "";
    };
    flatCaseKeepAcronyms = {
      uppercase = false;
      keepAcronyms = true;
      capitalizeWords = false;
      separator = "";
    };
    upperFlatCase = {
      uppercase = true;
      keepAcronyms = false;
      capitalizeWords = false;
      separator = "";
    };
  };

  toCase =
    {
      uppercase,
      keepAcronyms,
      capitalizeWords,
      separator,
      ...
    }:
    string:
    let
      transformPart =
        part:
        if uppercase then
          toUpper part
        else if keepAcronyms && builtins.match "[A-Z]{2,}.*" part != null then
          part
        else if capitalizeWords then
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
                  [ separator ]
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
      uppercase,
      keepAcronyms,
      capitalizeWords,
      separator,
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
      uppercase,
      keepAcronyms,
      capitalizeWords,
      separator,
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

  snakify_attrs = casifyAttrs caseStyles.snakeCase;
  to_snake_case = toCase caseStyles.snakeCase;
  snake_import = caseImport caseStyles.snakeCase;

  snakify_attrs_keep_acronyms = casifyAttrs caseStyles.snakeCaseKeepAcronyms;
  to_snake_case_keep_acronyms = toCase caseStyles.snakeCaseKeepAcronyms;
  snake_import_keep_acronyms = caseImport caseStyles.snakeCaseKeepAcronyms;

  PascalifyAttrs = casifyAttrs caseStyles.pascalCase;
  ToPascalCase = toCase caseStyles.pascalCase;
  PascalImport = caseImport caseStyles.pascalCase;

  PascalifyAttrsKeepAcronyms = casifyAttrs caseStyles.pascalCaseKeepAcronyms;
  ToPascalCaseKeepAcronyms = toCase caseStyles.pascalCaseKeepAcronyms;
  PascalImportKeepAcronyms = caseImport caseStyles.pascalCaseKeepAcronyms;

  SCREAMING_SNAKIFY_ATTRS = casifyAttrs caseStyles.screamingSnakeCase;
  TO_SCREAMING_SNAKE_CASE = toCase caseStyles.screamingSnakeCase;
  SCREAMING_SNAKE_IMPORT = caseImport caseStyles.screamingSnakeCase;

  kebabify-attrs = casifyAttrs caseStyles.kebabCase;
  to-kebab-case = toCase caseStyles.kebabCase;
  kebab-import = caseImport caseStyles.kebabCase;

  kebabify-attrs-keep-acronyms = casifyAttrs caseStyles.kebabCaseKeepAcronyms;
  to-kebab-case-keep-acronyms = toCase caseStyles.kebabCaseKeepAcronyms;
  kebab-import-keep-acronyms = caseImport caseStyles.kebabCaseKeepAcronyms;

  COBOLIFY-ATTRS = casifyAttrs caseStyles.cobolCase;
  TO-COBOL-CASE = toCase caseStyles.cobolCase;
  COBOL-IMPORT = caseImport caseStyles.cobolCase;

  Trainify-Attrs = casifyAttrs caseStyles.trainCase;
  To-Train-Case = toCase caseStyles.trainCase;
  Train-Import = caseImport caseStyles.trainCase;

  Trainify-Attrs-Keep-Acronyms = casifyAttrs caseStyles.trainCaseKeepAcronyms;
  To-Train-Case-Keep-Acronyms = toCase caseStyles.trainCaseKeepAcronyms;
  Train-Import-Keep-Acronyms = caseImport caseStyles.trainCaseKeepAcronyms;

  flatifyattrs = casifyAttrs caseStyles.flatCase;
  toflatcase = toCase caseStyles.flatCase;
  flatimport = caseImport caseStyles.flatCase;

  flatifyattrskeepacronyms = casifyAttrs caseStyles.flatCaseKeepAcronyms;
  toflatcasekeepacronyms = toCase caseStyles.flatCaseKeepAcronyms;
  flatimportkeepacronyms = caseImport caseStyles.flatCaseKeepAcronyms;

  UPPERFLATIFYATTRS = casifyAttrs caseStyles.upperFlatCase;
  TOUPPERFLATCASE = toCase caseStyles.upperFlatCase;
  UPPERFLATIMPORT = caseImport caseStyles.upperFlatCase;
}
