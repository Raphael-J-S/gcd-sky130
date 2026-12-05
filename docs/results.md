# gcd on sky130hd: results log

Tools: ORFS a9adcf48 / OpenROAD 1df36bc6d5 / Yosys a5af9d690 (built 2026-11-23)

| Run | Clock (ns) | WNS | TNS | period_min (ns) | Notes |
|---|---|---|---|---|---|
| sky130hd_orig | 1.10 | -1.26 | -56.04 | 2.36 | shipped example; repair gave up (RSZ-0062) |
| sky130hd_mine | 1.10 | -1.26 | -56.04 | 2.36 | project copy; matches shipped |
