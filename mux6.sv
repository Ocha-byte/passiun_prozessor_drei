// 6-input, 1-output multiplexor module
module mux6 #(
 localparam WIDTH = 64,
 localparam bits = 3
)
(
    input logic [WIDTH - 1:0] input1, input2, input3, input4, input5, input6,
    input logic [bits - 1:0] sel,
    output logic [WIDTH - 1:0] out
);

    always_comb begin
        case (sel)
            bits'('b0): out = input1;
            bits'('b1): out = input2;
            bits'('b10): out = input3;
            bits'('b11): out = input4;
            bits'('b100): out = input5;
            bits'('b101): out = input6;
            bits'('b110), bits'('b111): out = WIDTH'('b0);
            default: out = WIDTH'('b0);
        endcase
    end

endmodule
