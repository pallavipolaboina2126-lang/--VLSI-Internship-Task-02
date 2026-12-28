`timescale 1ns/1ps

module tb_digital_controller;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;

    integer errors;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        errors = 0;

        // Normal case: T08 expects output 1.
        reset = 0; enable = 1; input_a = 1; input_b = 1;
        #10;
        if (output_y !== 1'b1) begin
            $display("FAIL T08: expected 1, observed %b", output_y);
            errors = errors + 1;
        end else $display("PASS T08: expected 1, observed %b", output_y);

        // Reset-priority case: reset asserted, all other controls high.
        reset = 1; enable = 1; input_a = 1; input_b = 1;
        #10;
        if (output_y !== 1'b0) begin
            $display("FAIL RESET_PRIORITY: expected 0, observed %b", output_y);
            errors = errors + 1;
        end else $display("PASS RESET_PRIORITY: expected 0, observed %b", output_y);

        // Missing/unknown input simulation case.
        // The simple combinational logic propagates X; it does not repair missing data.
        reset = 0; enable = 1; input_a = 1'bx; input_b = 1;
        #10;
        if (output_y !== 1'bx) begin
            $display("FAIL MISSING_INPUT: expected x, observed %b", output_y);
            errors = errors + 1;
        end else $display("PASS MISSING_INPUT: expected x, observed %b", output_y);

        if (errors == 0)
            $display("ALL TESTBENCH CHECKS PASSED");
        else
            $display("TESTBENCH FINISHED WITH %0d ERROR(S)", errors);

        $finish;
    end

endmodule
