#!/bin/bash
os="versados"
src="$HOME/oregon_software_compilers/regression/src"
pasdir="$HOME/oregon_software_compilers/fpc_hosted/aarch64"
pas68dir="$HOME/oregon_software_compilers/fpc_hosted/mc68000"
if [ ! -d "$os" ]; then
  mkdir $os
fi
