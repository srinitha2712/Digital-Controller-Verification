# Digital Controller Simulation Project

## 1. Source files received
- `practice-data.csv`: 16 synthetic records, with fields `case_id`, `reset`, `enable`, `input_a`, `input_b`, and `expected_output`.
- `validation-template.csv`: three validation categories.
- `data-dictionary (3)(1).csv`: field descriptions.

The original practice data is preserved unchanged as `working_practice_data.csv`. The dictionary is copied as `data_dictionary.csv`. The original uploads are not overwritten.

## 2. Behavior inferred from the practice data
Across all 16 supplied records, `expected_output` is 1 only for:
`reset=0, enable=1, input_a=1, input_b=1`.
All other supplied combinations have expected output 0.

Boolean expression:
`output = NOT reset AND enable AND input_a AND input_b`

This is an inference from the dataset, not a separately supplied specification.

## 3. Truth table
The complete 16-row table is in `truth_table.csv`. It enumerates all binary combinations of the four inputs.

## 4. Clock and reset assumptions
The CSV files do not specify clock behavior, reset polarity, or whether the output is registered. For a runnable RTL example, this project assumes:
- `clk` is the controller clock.
- Inputs are sampled on the rising edge of `clk`.
- `reset` is active-high and synchronous.
- When reset is asserted, `output_y` is cleared to 0 on the next rising edge.
- When reset is deasserted, output is registered as `enable & input_a & input_b`.

These are implementation assumptions chosen to create a clocked simulation model; confirm them against the intended specification before treating this as production RTL.

## 5. Validation results
`validation_results.csv` completes the supplied three-row validation template:
- T01 normal valid input: accepted and produces 1 for the one asserted combination.
- T02 missing/empty input: blank `input_b` is rejected before simulation.
- T03 constraint violation: `input_a=2` is rejected because the input domain is binary.

Missing and out-of-range cases are validation-layer tests. The RTL ports are 1-bit signals and cannot represent an empty value or integer 2, so these checks must occur before driving the RTL.

## 6. RTL simulation
Files:
- `digital_controller.sv`: synthesizable SystemVerilog controller model.
- `tb_digital_controller.sv`: exhaustive 16-combination testbench.

Example QuestaSim commands (run in this directory):
```tcl
vlog digital_controller.sv tb_digital_controller.sv
vsim tb_digital_controller
run -all
```
Expected terminal ending: `ALL RTL TESTS PASSED`.

## 7. Results and evidence
- `practice_simulation_results.csv` compares all 16 supplied expected outputs with the inferred model output.
- `truth_table.csv` contains the exhaustive input/output table.
- `validation_results.csv` records expected behavior, observed behavior, pass/fail, and evidence for all three requested validation categories.

## 8. Limitations
- The source files do not define reset polarity/timing, clock frequency, setup/hold requirements, or output latency.
- No physical timing, synthesis, gate-level, CDC, or hardware validation is performed.
- Missing and invalid values are handled by the input-validation layer, not by the 1-bit RTL module.
- The inferred Boolean rule should be confirmed with the project owner/specification before use beyond this practice simulation.
