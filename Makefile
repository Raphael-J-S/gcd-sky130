SHELL := /bin/bash
.RECIPEPREFIX = >

ORFS   ?= $(HOME)/eda/tools/orfs-20261122
RUN    ?= baseline
PROJ   := $(abspath .)
RUNDIR := $(PROJ)/runs/$(RUN)

.PHONY: pnr report

pnr:
> mkdir -p $(PROJ)/runs
> set -o pipefail; cd $(ORFS) && source ./env.sh && make -C flow DESIGN_CONFIG=$(PROJ)/pnr/config.mk WORK_HOME=$(RUNDIR) 2>&1 | tee $(PROJ)/runs/$(RUN).log | tail -5

report:
> @grep -rE "wns|tns|period_min" $(RUNDIR)/reports --include=6_finish.rpt | grep -E "max|period_min" | sed 's|.*/||'
> @grep -h "DRT-0199" $(RUNDIR)/logs/*/*/base/5_2_route.log | tail -1
