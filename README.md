# GCD through OpenROAD-flow-scripts on SkyWater Sky130

The `gcd` example design taken from RTL to a finished layout (GDSII) with
OpenROAD-flow-scripts (ORFS) on the open SkyWater 130 nm process (`sky130hd`),
on Rocky Linux 9 with a native, from-source build of the tools.

## Result (clock target 1.10 ns)

| Check | Result |
|---|---|
| Setup timing | **Fails**: WNS -1.26 ns, TNS -56.04 ns |
| Fastest clock the design reaches | 2.36 ns (about 424 MHz) |
| Hold timing | No violations |
| Routing DRC | 0 violations |
| Equivalence check (LEC) | Passed |

The flow finishes and writes a layout, but the 1.10 ns target is too aggressive
for this design on Sky130. The timing-repair step reports it could not fix all
setup violations (RSZ-0062). The shipped example also selects an experimental
repair policy (RSZ-2024). Lesson: a clock target is a request, and the design
decides what it can deliver.

My project copy reproduces the shipped example's timing numbers exactly.

## Tool versions

| Tool | Version |
|---|---|
| OpenROAD-flow-scripts | commit `a9adcf481395d3b1355afda40df1c8bde10a0e40` |
| OpenROAD | `26Q4-2390-g1df36bc6d5` |
| Yosys | 0.68+ (`a5af9d690`) |

Built natively on Rocky Linux 9 on 2026-11-23.

## Layout

```
rtl/        gcd.v, the design
pnr/        flow settings (config.mk) and timing constraints (constraint.sdc)
docs/       results log
Makefile    one command per job
```

## Run it

Needs an ORFS build (path set by `ORFS` in the Makefile).

```bash
make pnr RUN=baseline      # run the full flow into runs/baseline
make report RUN=baseline   # print WNS, TNS, minimum period and DRC count
```

Generated output (`runs/`) is not committed.

## Credits

The `gcd` RTL and the Sky130 example settings come from the
[OpenROAD-flow-scripts](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts)
project. See that repository for its licenses.
