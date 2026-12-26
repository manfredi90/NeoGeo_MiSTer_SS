#!/bin/sh
# Savestate regression, run by the CI before a release: the 68000 with the controller (save,
# load, empty slot, save file) and the Z80 registers. Needs verilator, ghdl, z80asm and
# binutils-m68k-linux-gnu.
set -e
cd "$(dirname "$0")"
sh build_sim.sh > build.log 2>&1 || { tail -30 build.log; exit 1; }
echo "== 68000 and controller"
./obj_dir/simv
echo "== Z80"
{ bash ../z80test/run.sh; HALTCAP=1 bash ../z80test/run.sh 3000; } | tee z80.log
[ "$(grep -c OK z80.log)" = 5 ]
