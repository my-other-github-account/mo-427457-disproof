#!/bin/sh
set -eu
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
mkdir -p OMAStatements
cp Statement.lean OMAStatements/S_mo_427457.lean
lean -o OMAStatements/S_mo_427457.olean OMAStatements/S_mo_427457.lean
lean -o Proof.olean mo-427457.lean
lean Audit.lean
