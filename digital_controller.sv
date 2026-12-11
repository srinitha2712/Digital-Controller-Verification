// Inferred digital controller from the supplied practice-data.csv.
// Assumptions: active-high synchronous reset; output updates on rising clock edge.
module digital_controller (
    input  logic clk,
    input  logic reset,
    input  logic enable,
    input  logic input_a,
    input  logic input_b,
    output logic output_y
);
    always_ff @(posedge clk) begin
        if (reset)
            output_y <= 1'b0;
        else if (enable)
            output_y <= input_a & input_b;
        else
            output_y <= 1'b0;
    end
endmodule
