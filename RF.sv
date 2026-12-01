// Register File module
module RF #(
 localparam WIDTH = 64,
 localparam RF_ADDR_WIDTH = 5,
 localparam RF_NUM = 32
)
(
    input logic clk, rst, reg_wr_en,
    input logic [RF_ADDR_WIDTH - 1:0] rs1_in, rs2_in, rd_in,
    input logic [WIDTH - 1:0] reg_wr_data,

    output logic [WIDTH - 1:0] rs1_out, rs2_out
);

    // Declare file with 32 entries, 64-bit registers.
    logic [WIDTH - 1:0] RF_Store[RF_NUM - 1:0];

    // Synchronous write logic
    always_ff @(posedge clk, posedge rst) begin
        if (rst) begin
            for (int i = 0; i < 32; i = i + 1) begin
                RF_Store[i] <= WIDTH'('b0);
            end
        end else begin
            if (reg_wr_en) begin
                RF_Store[rd_in] <= reg_wr_data;
            end
        end
    end

    // Asynchronous read logic.
    assign rs1_out = RF_Store[rs1_in];
    assign rs2_out = RF_Store[rs2_in];

endmodule
