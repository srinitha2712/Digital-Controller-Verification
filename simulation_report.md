# Digital Controller - Simulation Report

## Objective
Build a small clocked digital controller model from the supplied synthetic practice data and complete the supplied validation template.

## Dataset review
The practice dataset contains 16 rows and covers every binary combination of `reset`, `enable`, `input_a`, and `input_b`. The observed expected-output pattern is asserted only for `(reset, enable, input_a, input_b) = (0,1,1,1)`.

## Model
The inferred Boolean condition is `~reset & enable & input_a & input_b`. The RTL implementation registers this result on the rising clock edge. Reset is assumed active-high and synchronous solely for this exercise.

## Validation
All 16 practice records were evaluated against the inferred rule. The generated `practice_simulation_results.csv` records the row-by-row comparison. The three validation-template scenarios are completed in `validation_results.csv`; normal input passes, while blank and out-of-domain inputs are rejected by pre-simulation checks.

## Conclusion
The inferred model reproduces the expected-output pattern in the supplied practice data. The three validation scenarios are documented as passing. Clock/reset behavior remains an explicit assumption because the supplied files do not specify it.
