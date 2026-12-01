// Program Counter module
module PC #(
    localparam WIDTH = 64
)
(
    input logic clk, rst, ALU_zero, PC_src,
    input logic [WIDTH - 1:0] IMM_Offset,
    output logic [WIDTH - 1:0] addr
);

    always @(posedge clk, posedge rst) begin
        if (rst) begin // Reset PC
            addr <= WIDTH'('b0);
        end else if (ALU_zero && PC_src) begin // Branch/Jump taken.
            addr <= addr + IMM_Offset;
        end else begin  // Next instruction. PC += 4.
            addr <= addr + WIDTH'('d4);
        end
    end

endmodule
