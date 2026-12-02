<h1>
  nix_snake_case
  <img src="./assets/button_0_nixos_certified.png" alt="0% NixOS Certified" width="88" height="31" align="right">
  <img src="./assets/button_eelco_hates_this.png" alt="Eelco HATES this (I hope so)" width="88" height="31" align="right">
</h1>

Have you ever wanted to use `snake_case` in Nix? No? Neither do I. Anyway, here it is.

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dir_of path;
  files = builtins.read_dir dir;
  names = lib.attr_names files;
in
{
  file = base_name_of path;
  json = builtins.to_json names;
  str = builtins.to_file "p" (to_string dir);
}</code></pre></td>
</tr>
</table>

<details>
<summary>PascalCase (<code>ToPascalCase</code>, <code>PascalifyAttrs</code>, <code>PascalImport</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.Lib = lib;
{ Lib }:
let
  Path = ./flake.nix;
  Dir = DirOf Path;
  Files = builtins.ReadDir Dir;
  Names = Lib.AttrNames Files;
in
{
  File = BaseNameOf Path;
  Json = builtins.ToJson Names;
  Str = builtins.ToFile "p" (ToString Dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>PascalCase-keep-acronyms (<code>ToPascalCaseKeepAcronyms</code>, <code>PascalifyAttrsKeepAcronyms</code>, <code>PascalImportKeepAcronyms</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.Lib = lib;
{ Lib }:
let
  Path = ./flake.nix;
  Dir = DirOf Path;
  Files = builtins.ReadDir Dir;
  Names = Lib.AttrNames Files;
in
{
  File = BaseNameOf Path;
  Json = builtins.ToJSON Names;
  Str = builtins.ToFile "p" (ToString Dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>SCREAMING_SNAKE_CASE (<code>TO_SCREAMING_SNAKE_CASE</code>, <code>SCREAMING_SNAKIFY_ATTRS</code>, <code>SCREAMING_SNAKE_IMPORT</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.LIB = lib;
{ LIB }:
let
  PATH = ./flake.nix;
  DIR = DIR_OF PATH;
  FILES = BUILTINS.READ_DIR DIR;
  NAMES = LIB.ATTR_NAMES FILES;
in
{
  FILE = BASE_NAME_OF PATH;
  JSON = BUILTINS.TO_JSON NAMES;
  STR = BUILTINS.TO_FILE "p" (TO_STRING DIR);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>snake_case_keep_acronyms (<code>to_snake_case_keep_acronyms</code>, <code>snakify_attrs_keep_acronyms</code>, <code>snake_import_keep_acronyms</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dir_of path;
  files = builtins.read_dir dir;
  names = lib.attr_names files;
in
{
  file = base_name_of path;
  json = builtins.to_JSON names;
  str = builtins.to_file "p" (to_string dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>kebab-case (<code>to-kebab-case</code>, <code>kebabify-attrs</code>, <code>kebab-import</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dir-of path;
  files = builtins.read-dir dir;
  names = lib.attr-names files;
in
{
  file = base-name-of path;
  json = builtins.to-json names;
  str = builtins.to-file "p" (to-string dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>kebab-case-keep-acronyms (<code>to-kebab-case-keep-acronyms</code>, <code>kebabify-attrs-keep-acronyms</code>, <code>kebab-import-keep-acronyms</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dir-of path;
  files = builtins.read-dir dir;
  names = lib.attr-names files;
in
{
  file = base-name-of path;
  json = builtins.to-JSON names;
  str = builtins.to-file "p" (to-string dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>COBOL-CASE (<code>TO-COBOL-CASE</code>, <code>COBOLIFY-ATTRS</code>, <code>COBOL-IMPORT</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.LIB = lib;
{ LIB }:
let
  PATH = ./flake.nix;
  DIR = DIR-OF PATH;
  FILES = BUILTINS.READ-DIR DIR;
  NAMES = LIB.ATTR-NAMES FILES;
in
{
  FILE = BASE-NAME-OF PATH;
  JSON = BUILTINS.TO-JSON NAMES;
  STR = BUILTINS.TO-FILE "p" (TO-STRING DIR);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>Train-Case (<code>To-Train-Case</code>, <code>Trainify-Attrs</code>, <code>Train-Import</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.Lib = lib;
{ Lib }:
let
  Path = ./flake.nix;
  Dir = Dir-Of Path;
  Files = builtins.Read-Dir Dir;
  Names = Lib.Attr-Names Files;
in
{
  File = Base-Name-Of Path;
  Json = builtins.To-Json Names;
  Str = builtins.To-File "p" (To-String Dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>Train-Case-keep-acronyms (<code>To-Train-Case-Keep-Acronyms</code>, <code>Trainify-Attrs-Keep-Acronyms</code>, <code>Train-Import-Keep-Acronyms</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.Lib = lib;
{ Lib }:
let
  Path = ./flake.nix;
  Dir = Dir-Of Path;
  Files = builtins.Read-Dir Dir;
  Names = Lib.Attr-Names Files;
in
{
  File = Base-Name-Of Path;
  Json = builtins.To-JSON Names;
  Str = builtins.To-File "p" (To-String Dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>flatcase (<code>toflatcase</code>, <code>flatifyattrs</code>, <code>flatimport</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirof path;
  files = builtins.readdir dir;
  names = lib.attrnames files;
in
{
  file = basenameof path;
  json = builtins.tojson names;
  str = builtins.tofile "p" (tostring dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>flatcasekeepacronyms (<code>toflatcasekeepacronyms</code>, <code>flatifyattrskeepacronyms</code>, <code>flatimportkeepacronyms</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirof path;
  files = builtins.readdir dir;
  names = lib.attrnames files;
in
{
  file = basenameof path;
  json = builtins.toJSON names;
  str = builtins.tofile "p" (tostring dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>UPPERFLATCASE (<code>TOUPPERFLATCASE</code>, <code>UPPERFLATIFYATTRS</code>, <code>UPPERFLATIMPORT</code>)</summary>

<table>
<tr><th>before</th><th>after</th></tr>
<tr>
<td><pre lang="nix"><code>{ lib }:
let
  path = ./flake.nix;
  dir = dirOf path;
  files = builtins.readDir dir;
  names = lib.attrNames files;
in
{
  file = baseNameOf path;
  json = builtins.toJSON names;
  str = builtins.toFile "p" (toString dir);
}</code></pre></td>
<td><pre lang="nix"><code># _module.args.LIB = lib;
{ LIB }:
let
  PATH = ./flake.nix;
  DIR = DIROF PATH;
  FILES = BUILTINS.READDIR DIR;
  NAMES = LIB.ATTRNAMES FILES;
in
{
  FILE = BASENAMEOF PATH;
  JSON = BUILTINS.TOJSON NAMES;
  STR = BUILTINS.TOFILE "p" (TOSTRING DIR);
}</code></pre></td>
</tr>
</table>
</details>

## Usage

Add the library to your flake inputs:

```nix
{
  inputs.nix_snake_case.url = "github:yunfachi/nix_snake_case";
}
```

There are basic usage examples in [`./templates`](./templates).

### Extend `nixpkgs.lib`

Extend `nixpkgs.lib` before using it. The original names are kept by default.

```nix
{
  outputs = inputs':
    let
      inputs = inputs' // {
        nixpkgs = inputs'.nixpkgs // {
          lib = inputs'.nixpkgs.lib.extend (_: prev:
            inputs'.nix_snake_case.lib.snakify_attrs {
              target = prev;
            }
          );
        };
      };
    in
    {
      nixosConfigurations.my-machine = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = map inputs.nix_snake_case.lib.snake_import [
          ./configuration.nix
          ./hardware-configuration.nix
        ];
      };
    };
}
```

NixOS modules can now use names such as `lib.mk_force` and `lib.strings.concat_strings_sep`.

### Use with flake-parts

For flake-parts, extend `inputs.nixpkgs.lib` before passing `inputs` to `mkFlake`:

```nix
{
  outputs = inputs':
    let
      inputs = inputs' // {
        nixpkgs = inputs'.nixpkgs // {
          lib = inputs'.nixpkgs.lib.extend (_: prev:
            inputs'.nix_snake_case.lib.snakify_attrs {
              target = prev;
            }
          );
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } ({ ... }: {
      systems = [ "x86_64-linux" ];

      perSystem = { lib, pkgs, ... }: {
        packages.default = lib.mk_force pkgs.hello;
      };

      imports = map inputs.nix_snake_case.lib.snake_import [
        ./module.nix
      ];
    });
}
```

### Use `snake_import` for builtins and top-level primops

`snake_import` evaluates a Nix expression file with `snake_case` aliases for builtins and top-level primops. Nested Nix-language `import` and `scopedImport` calls use the same scope.

```nix
{ inputs, ... }:
{
  imports = map inputs.nix_snake_case.lib.snake_import [
    ./module-one.nix
    ./module-two.nix
  ];
}
```

Inside an imported file:

```nix
{
  files = builtins.attr_names (builtins.read_dir ./.);
  json = to_string (builtins.from_json ''{"private_key": 4}'').private_key;
}
```

`import`, `scopedImport`, and `scoped_import` are provided through the modified scope, including under `builtins`, so nested imports keep using the same aliases. It does not intercept a module system's `imports` option automatically.

## Library

### `to_snake_case`

Converts a `camelCase` string to `snake_case`:

```nix
to_snake_case "parseJSONFile"
# "parse_json_file"
```

### `snakify_attrs`

Adds `snake_case` aliases to an attribute set recursively:

```nix
snakify_attrs {
  target = pkgs.lib;
  keepOriginal = true;
  depth = 0;
  skip = [ "systems" "maintainers" "platforms" "foo.barBaz" ];
}
```

Arguments:

- `target`: attribute set to transform.
- `keepOriginal`: keep original names alongside aliases. Defaults to `true`.
- `depth`: maximum number of levels to transform. `0` means unlimited; `1` transforms only the top-level names. Defaults to `0`.
- `skip`: dot-separated paths, relative to `target`, at which recursion stops. Defaults to `[ "systems" "maintainers" "platforms" ]`.

A matching `skip` path prevents recursion into its value, but the attribute itself is still renamed or aliased normally. For example, `foo.barBaz` skips processing the value of `barBaz`, but does not prevent the `bar_baz` alias from being created.

Attribute names pointing to sets containing `outPath` or `__functor` are still renamed or aliased normally. The sets themselves are left untouched: their attributes are neither renamed nor aliased, and their values are not traversed recursively.

### `snake_import`

Imports a Nix expression file using a scope with `snake_case` aliases for builtins and primops, and propagates that scope through nested imports.

### Other Naming Conventions

The following functions provide identical behavior for other naming conventions:

| Case Style | `to_snake_case` | `snakify_attrs` | `snake_import` |
| :--- | :--- | :--- | :--- |
| `PascalCase` | `ToPascalCase` | `PascalifyAttrs` | `PascalImport` |
| `PascalCase` (keep acronyms) | `ToPascalCaseKeepAcronyms` | `PascalifyAttrsKeepAcronyms` | `PascalImportKeepAcronyms` |
| `snake_case` (keep acronyms) | `to_snake_case_keep_acronyms` | `snakify_attrs_keep_acronyms` | `snake_import_keep_acronyms` |
| `SCREAMING_SNAKE_CASE` | `TO_SCREAMING_SNAKE_CASE` | `SCREAMING_SNAKIFY_ATTRS` | `SCREAMING_SNAKE_IMPORT` |
| `kebab-case` | `to-kebab-case` | `kebabify-attrs` | `kebab-import` |
| `kebab-case` (keep acronyms) | `to-kebab-case-keep-acronyms` | `kebabify-attrs-keep-acronyms` | `kebab-import-keep-acronyms` |
| `COBOL-CASE` | `TO-COBOL-CASE` | `COBOLIFY-ATTRS` | `COBOL-IMPORT` |
| `Train-Case` | `To-Train-Case` | `Trainify-Attrs` | `Train-Import` |
| `Train-Case` (keep acronyms) | `To-Train-Case-Keep-Acronyms` | `Trainify-Attrs-Keep-Acronyms` | `Train-Import-Keep-Acronyms` |
| `flatcase` | `toflatcase` | `flatifyattrs` | `flatimport` |
| `flatcase` (keep acronyms) | `toflatcasekeepacronyms` | `flatifyattrskeepacronyms` | `flatimportkeepacronyms` |
| `UPPERFLATCASE` | `TOUPPERFLATCASE` | `UPPERFLATIFYATTRS` | `UPPERFLATIMPORT` |
