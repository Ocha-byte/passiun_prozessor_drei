// Data Memory module
module DMEM #(
 localparam WIDTH = 32,
 localparam ADDR_WIDTH = 10,
 localparam MEM_DEPTH = 2**(ADDR_WIDTH) // 2^10 = 1024 entries
)
(
    input logic clk, rst,
    input logic mem_wr_en,

    input logic [WIDTH - 1:0] addr, mem_wr_data,
    output logic [WIDTH - 1:0] mem_rd_data
);

    // Declare memory
    logic [WIDTH - 1:0] DMEM_Store[MEM_DEPTH - 1:0];

    // Asynchronous read logic.
    assign mem_rd_data = DMEM_Store[addr[WIDTH - 1:2]]; // Word-aligned.

    // Synchronous write logic.
    always_ff @(posedge clk, posedge rst) begin
        if (rst) begin
            for (int i = 0; i < MEM_DEPTH; i = i + 1) begin
                DMEM_Store[i] <= 32'b0; // Fill memory with zeros.
            end
        end else if (mem_wr_en) begin
            DMEM_Store[addr[WIDTH - 1:2]] <= mem_wr_data; // Word-aligned.
        end
    end

endmodule
