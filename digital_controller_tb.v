
module digital_controller_tb;

reg reset, enable, input_a, input_b;
wire output_y;

integer i;
integer pass_count = 0;
integer fail_count = 0;
reg expected;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin
    $display("CASE | R E A B | EXPECTED | OBSERVED | RESULT");

    for (i = 0; i < 16; i = i + 1) begin
        {reset, enable, input_a, input_b} = i;
        expected = (i == 7) ? 1'b1 : 1'b0;
        #10;

        if (output_y === expected) begin
            $display("T%02d | %b %b %b %b | %b | %b | PASS",
                i+1, reset, enable, input_a, input_b,
                expected, output_y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("T%02d | %b %b %b %b | %b | %b | FAIL",
                i+1, reset, enable, input_a, input_b,
                expected, output_y);
            fail_count = fail_count + 1;
        end
    end

    $display("-------------------------------");
    $display("PASSED = %0d", pass_count);
    $display("FAILED = %0d", fail_count);
    $finish;
end

endmodule
