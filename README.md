<div align="center">

<img src="./assets/banner.svg" alt="nix-casino" width="476">

<hr />

**C**ase **A**liases for **S**tandard **I**nternals & **N**ix **O**perations<br>
*as well as*<br>
*«**C**ode **A**gainst **S**yntax **I**mperialism & **N**aming **O**ppression»*

<hr />

</div>

> Have you ever wanted to use snake_case in Nix? No? Neither do I. Anyway, here it is.

## Showcase

Here is an example for snake_case:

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
<summary>snake_case (keep acronyms)</summary>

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
<summary>kebab-case</summary>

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
<summary>kebab-case (keep acronyms)</summary>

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
<summary>SCREAMING_SNAKE_CASE</summary>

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
  path = ./flake.nix;
  dir = DIR_OF path;
  files = BUILTINS.READ_DIR dir;
  names = LIB.ATTR_NAMES files;
in
{
  file = BASE_NAME_OF path;
  json = BUILTINS.TO_JSON names;
  str = BUILTINS.TO_FILE "p" (TO_STRING dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>PascalCase</summary>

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
  path = ./flake.nix;
  dir = DirOf path;
  files = Builtins.ReadDir dir;
  names = Lib.AttrNames files;
in
{
  file = BaseNameOf path;
  json = Builtins.ToJson names;
  str = Builtins.ToFile "p" (ToString dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>PascalCase (keep acronyms)</summary>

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
  path = ./flake.nix;
  dir = DirOf path;
  files = Builtins.ReadDir dir;
  names = Lib.AttrNames files;
in
{
  file = BaseNameOf path;
  json = Builtins.ToJSON names;
  str = Builtins.ToFile "p" (ToString dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>Train-Case</summary>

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
  path = ./flake.nix;
  dir = Dir-Of path;
  files = Builtins.Read-Dir dir;
  names = Lib.Attr-Names files;
in
{
  file = Base-Name-Of path;
  json = Builtins.To-Json names;
  str = Builtins.To-File "p" (To-String dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>Train-Case (keep acronyms)</summary>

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
  path = ./flake.nix;
  dir = Dir-Of path;
  files = Builtins.Read-Dir dir;
  names = Lib.Attr-Names files;
in
{
  file = Base-Name-Of path;
  json = Builtins.To-JSON names;
  str = Builtins.To-File "p" (To-String dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>COBOL-CASE</summary>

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
  path = ./flake.nix;
  dir = DIR-OF path;
  files = BUILTINS.READ-DIR dir;
  names = LIB.ATTR-NAMES files;
in
{
  file = BASE-NAME-OF path;
  json = BUILTINS.TO-JSON names;
  str = BUILTINS.TO-FILE "p" (TO-STRING dir);
}</code></pre></td>
</tr>
</table>
</details>

<details>
<summary>flatcase</summary>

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
<summary>flatcase (keep acronyms)</summary>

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
<summary>UPPERFLATCASE</summary>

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
  path = ./flake.nix;
  dir = DIROF path;
  files = BUILTINS.READDIR dir;
  names = LIB.ATTRNAMES files;
in
{
  file = BASENAMEOF path;
  json = BUILTINS.TOJSON names;
  str = BUILTINS.TOFILE "p" (TOSTRING dir);
}</code></pre></td>
</tr>
</table>
</details>

## Usage

Add the library to your flake inputs:

```nix
{
  inputs.nix-casino.url = "github:yunfachi/nix-casino";
}
```

There are basic usage examples in [`./templates`](./templates).

The examples below use `snake_case`. Replace the style functions with any convention from the [naming table](#naming-conventions).

### Extend `nixpkgs.lib`

Extend `nixpkgs.lib` before using it. The original names are kept by default.

```nix
{
  outputs = inputs':
    let
      inputs = inputs' // {
        nixpkgs = inputs'.nixpkgs // {
          lib = inputs'.nixpkgs.lib.extend (_: prev:
            inputs'.nix-casino.lib.snakify_attrs {
              target = prev;
            }
          );
        };
      };
    in
    {
      nixosConfigurations.my-machine = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = map inputs.nix-casino.lib.snake_import [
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
            inputs'.nix-casino.lib.snakify_attrs {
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

      imports = map inputs.nix-casino.lib.snake_import [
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
  imports = map inputs.nix-casino.lib.snake_import [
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

The library exposes three generic primitives. Style-specific functions are thin wrappers around them, see the [naming table](#naming-conventions).

### `toCase`

Converts a camelCase string using explicit style arguments.

```nix
inputs.nix-casino.lib.toCase {
  uppercase = false;
  keepAcronyms = false;
  capitalizeWords = false;
  separator = "_";
} "parseJSONFile"
# "parse_json_file"
```

### `casifyAttrs`

Adds aliases to an attribute set recursively.

```nix
inputs.nix-casino.lib.casifyAttrs {
  uppercase = false;
  keepAcronyms = false;
  capitalizeWords = false;
  separator = "_";
} {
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

### `caseImport`

Imports a Nix expression file using a scope with aliases for builtins and primops, and propagates that scope through nested imports.

```nix
inputs.nix-casino.lib.caseImport {
  uppercase = false;
  keepAcronyms = false;
  capitalizeWords = false;
  separator = "_";
} ./module.nix
```

### Naming Conventions

The following functions provide identical behavior for all naming conventions:

| Case Style | `toCase` wrapper | `casifyAttrs` wrapper | `caseImport` wrapper |
| :--- | :--- | :--- | :--- |
| `snake_case` | `to_snake_case` | `snakify_attrs` | `snake_import` |
| `snake_case` (keep acronyms) | `to_snake_case_keep_acronyms` | `snakify_attrs_keep_acronyms` | `snake_import_keep_acronyms` |
| `kebab-case` | `to-kebab-case` | `kebabify-attrs` | `kebab-import` |
| `kebab-case` (keep acronyms) | `to-kebab-case-keep-acronyms` | `kebabify-attrs-keep-acronyms` | `kebab-import-keep-acronyms` |
| `SCREAMING_SNAKE_CASE` | `TO_SCREAMING_SNAKE_CASE` | `SCREAMING_SNAKIFY_ATTRS` | `SCREAMING_SNAKE_IMPORT` |
| `PascalCase` | `ToPascalCase` | `PascalifyAttrs` | `PascalImport` |
| `PascalCase` (keep acronyms) | `ToPascalCaseKeepAcronyms` | `PascalifyAttrsKeepAcronyms` | `PascalImportKeepAcronyms` |
| `Train-Case` | `To-Train-Case` | `Trainify-Attrs` | `Train-Import` |
| `Train-Case` (keep acronyms) | `To-Train-Case-Keep-Acronyms` | `Trainify-Attrs-Keep-Acronyms` | `Train-Import-Keep-Acronyms` |
| `COBOL-CASE` | `TO-COBOL-CASE` | `COBOLIFY-ATTRS` | `COBOL-IMPORT` |
| `flatcase` | `toflatcase` | `flatifyattrs` | `flatimport` |
| `flatcase` (keep acronyms) | `toflatcasekeepacronyms` | `flatifyattrskeepacronyms` | `flatimportkeepacronyms` |
| `UPPERFLATCASE` | `TOUPPERFLATCASE` | `UPPERFLATIFYATTRS` | `UPPERFLATIMPORT` |
