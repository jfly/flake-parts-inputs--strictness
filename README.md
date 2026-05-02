# Surprising strictness with `inputs'` from flake-parts

This repo is a minimal reproducer for upstream issue:
<https://github.com/hercules-ci/flake-parts/issues/348>.

This demonstrates that using `inputs'` triggers more evaluation than the
corresponding `inputs.[...].${system}` expression.

Note the lack of traces or warnings here:

```console
$ nix eval ./flake-b-inputs-dot-system
«derivation /nix/store/rd86bi6mw84brmj6yxdf4ihd1x7qhri6-hello-2.12.3.drv»
```

Note the traces and warnings here:

```
$ nix eval ./flake-b-inputs-prime
trace: Evaluating formatter.aarch64-darwin
trace: Evaluating formatter.aarch64-linux
trace: Evaluating formatter.x86_64-darwin
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
trace: Evaluating formatter.x86_64-linux
«derivation /nix/store/rd86bi6mw84brmj6yxdf4ihd1x7qhri6-hello-2.12.3.drv»
```

The only difference between these 2 flakes is the use of `inputs` vs `inputs'`:

```diff
$ diff --unified ./flake-b-inputs-dot-system/flake.nix ./flake-b-inputs-prime/flake.nix
--- ./flake-b-inputs-dot-system/flake.nix	2026-05-02 00:17:34.919881726 -0700
+++ ./flake-b-inputs-prime/flake.nix	2026-05-02 00:26:58.809052535 -0700
@@ -14,9 +14,9 @@
         "x86_64-darwin"
       ];
       perSystem =
-        { system, ... }:
+        { inputs', ... }:
         {
-          packages.default = inputs.flake-a.packages.${system}.default;
+          packages.default = inputs'.flake-a.packages.default;
         };
     };
 }
```
