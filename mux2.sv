// 2-input, 1-output multiplexor module
module mux2 #(
 localparam WIDTH = 64
)
(
    input logic [WIDTH - 1:0] input_a,
    input logic [WIDTH - 1:0] input_b,
    input logic sel,
    output logic [WIDTH - 1:0] out
);

    assign out = (sel) ? input_b : input_a;

endmodule
