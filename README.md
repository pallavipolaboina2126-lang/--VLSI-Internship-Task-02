# VLSI Internship – Task 02: Write Verilog

## Project purpose
Implement a small synthesizable combinational logic module based on the supplied fictional practice data.

## Input files
- `practice-data.csv` – original 16 practice records.
- `data-dictionary.csv` – supplied field descriptions.
- `validation-template.csv` – supplied validation format.

## Logic inferred from the practice data
The output is 1 only for T08, where reset=0, enable=1, input_a=1 and input_b=1.
The inferred expression is:

`output_y = (~reset) & enable & input_a & input_b`

Assumption: `reset` is active-high and forces the output low. This is inferred from the supplied truth table; the brief does not separately define reset polarity or timing.

## Files
- `digital_controller.v` – synthesizable Verilog module.
- `tb_digital_controller.v` – simulation testbench with normal, reset-priority and unknown-input checks.
- `practice-data.csv` – unchanged original input data.
- `data-dictionary.csv` – unchanged original data dictionary.
- `validation-template.csv` – validation record template; fill observed results and evidence after running the testbench.

## How to simulate
Using Icarus Verilog:
1. Open a terminal in this folder.
2. Run: `iverilog -o sim digital_controller.v tb_digital_controller.v`
3. Run: `vvp sim`
4. Save the terminal output as validation evidence (for example, a screenshot or `simulation-log.txt`).

You can also use an online Verilog simulator such as EDA Playground. Select a Verilog simulator, add both `.v` files, and run.

## Validation cases
1. Normal case T08: expected output 1.
2. Missing/unknown input: expected simulation output X. This demonstrates unknown propagation; it is not error recovery.
3. Reset-priority case: reset=1 with enable/input_a/input_b=1; expected output 0.

## Limitations
- The supplied dictionary gives only generic descriptions and does not specify signal widths, reset timing, or reset polarity. The assumptions above are documented.
- This is a combinational module; it has no clock or stored state.
- An X result is a four-state simulation value, not a physical hardware voltage.
- Do not claim validation is complete until the simulator has actually been run and its observed output has been recorded.
