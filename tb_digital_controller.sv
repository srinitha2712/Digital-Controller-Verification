`timescale 1ns/1ps
module tb_digital_controller;
    logic clk = 0;
    logic reset, enable, input_a, input_b;
    logic output_y;
    integer errors = 0;

    digital_controller dut (
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    always #5 clk = ~clk;

    task automatic check(input logic r, e, a, b, expected);
        begin
            @(negedge clk);
            reset = r; enable = e; input_a = a; input_b = b;
            @(posedge clk);
            #1;
            if (output_y !== expected) begin
                $display("FAIL reset=%0b enable=%0b a=%0b b=%0b expected=%0b got=%0b",
                         r,e,a,b,expected,output_y);
                errors++;
            end else begin
                $display("PASS reset=%0b enable=%0b a=%0b b=%0b output=%0b",
                         r,e,a,b,output_y);
            end
        end
    endtask

    initial begin
        reset=0; enable=0; input_a=0; input_b=0;
        // Exhaustive 16-row truth table.
        check(0,0,0,0,0); check(0,0,0,1,0);
        check(0,0,1,0,0); check(0,0,1,1,0);
        check(0,1,0,0,0); check(0,1,0,1,0);
        check(0,1,1,0,0); check(0,1,1,1,1);
        check(1,0,0,0,0); check(1,0,0,1,0);
        check(1,0,1,0,0); check(1,0,1,1,0);
        check(1,1,0,0,0); check(1,1,0,1,0);
        check(1,1,1,0,0); check(1,1,1,1,0);

        if (errors == 0) $display("ALL RTL TESTS PASSED");
        else $display("RTL TESTS FAILED: %0d errors", errors);
        $finish;
    end
endmodule
