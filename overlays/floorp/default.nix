{ inputs, ... }:

_final: prev: { floorp = inputs.floorp.packages.${prev.system}.default; }
