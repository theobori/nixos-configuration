{ inputs, ... }:

_final: prev: { lueur = inputs.lueur.packages.${prev.system}.default; }
