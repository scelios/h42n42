#!/bin/bash
set -e

eval "$(opam env)"
dune build

if [ "$#" -eq 0 ]; then
  make test.opt
else
  exec "$@"
fi
