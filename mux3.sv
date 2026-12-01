// 3-input, 1-output multiplexor module
module mux3 #(
 localparam WIDTH = 64
)
(
    input logic [WIDTH - 1:0] input_a,
    input logic [WIDTH - 1:0] input_b,
    input logic [WIDTH - 1:0] input_c,
    input logic [1:0] sel,
    output logic [WIDTH - 1:0] out
);

    always_comb begin
        case (sel)
            2'b00: out = input_a;
            2'b01: out = input_b;
            2'b10: out = input_c;
            2'b11: out = WIDTH'('b0);
            default: out = WIDTH'('b0);
        endcase
    end

endmodule
