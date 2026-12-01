// Instruction Memory module
module IMEM #(
    localparam WIDTH = 32,
    localparam ADDR_WIDTH = 10,
    localparam MEM_DEPTH = 2**(ADDR_WIDTH) // 2^10 = 1024 entries
)
(
    input logic [WIDTH - 1:0] addr,
    output logic [WIDTH - 1:0] instr
);

    // Declare Memory
    logic [WIDTH - 1:0] IMEM_Store[MEM_DEPTH - 1:0];

    // Load instructions.
    initial begin
        $readmemh("test_instr.txt", IMEM_Store);
    end

    // Set output
    assign instr = IMEM_Store[addr[WIDTH - 1:2]]; // Word-aligned.

endmodule
