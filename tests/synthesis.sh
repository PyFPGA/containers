#!/bin/bash

set -e

DOCKER="docker run --rm -v $HOME:$HOME -w $PWD --user $(id -u):$(id -g) ghcr.io/pyfpga/synthesis"

mkdir -p results

$DOCKER ghdl --version
$DOCKER yosys -m ghdl -V
$DOCKER yosys -V
$DOCKER sby --version
$DOCKER yices-smt2 --version
$DOCKER z3 --version

$DOCKER ghdl synth --workdir=results hdl/counter.vhdl -e counter > results/ghdl.vhdl
$DOCKER ghdl synth --workdir=results --out=verilog hdl/counter.vhdl -e counter > results/ghdl.v

$DOCKER yosys -Q -p '
plugin -i ghdl
ghdl hdl/counter.vhdl -e counter
write_verilog -noattr results/yosys-ghdl.v
'

$DOCKER yosys -Q -p '
read_verilog -sv hdl/counter.sv
hierarchy -top counter
write_verilog -noattr results/yosys.v
'

$DOCKER yosys -Q -p '
read_slang hdl/counter.sv -top counter
write_verilog -noattr results/yosys-slang.v
'

$DOCKER sby -f --prefix results/formal hdl/formal.sby

echo "Test passed"
