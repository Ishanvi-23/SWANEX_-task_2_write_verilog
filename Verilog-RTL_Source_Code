module digital_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output reg output_y
);

always @(*) begin
    output_y = 1'b0;

    if (reset == 1'b0 && enable == 1'b1 &&
        input_a == 1'b1 && input_b == 1'b1)
        output_y = 1'b1;
end

endmodule
