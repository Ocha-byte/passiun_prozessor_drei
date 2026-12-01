// Arithmetic Logic Unit module
module ALU #(
    localparam WIDTH = 64
)
(
    input logic [WIDTH - 1:0] rs1,
    input logic [WIDTH - 1:0] rs2,
    input rvi_pkg::ALU_t ALU_op,
    output logic ALU_Zero,
    output logic [WIDTH - 1:0] ALU_res,
    logic [31:12] instr_upper,
    logic [4:0] shamt
);

    assign instr_upper = rs2[31:12];
    assign shamt = rs2[4:0]; // shift amount, lower 5 bits of rs2.

    always_comb begin
        case (ALU_op)

            // LUI_OP
            rvi_pkg::LUI: ALU_res = {instr_upper, 12'b0, 32'b0}; // 20-bit imm, 12'b0, 32'b0 = 64-bits

            // AUIPC_OP
            //rvi_pkg::AUIPC: ALU_res = PC + {instr_upper, 12'b0, 32'b0}; // PC + 20-bit imm, 12'b0, 32'b0 = 64-bits
            rvi_pkg::AUIPC: ALU_res = rs1 + {instr_upper, 12'b0, 32'b0}; // PC + 20-bit imm, 12'b0, 32'b0 = 64-bits

            // JAL_OP
            rvi_pkg::JAL: ALU_res = WIDTH'('b0);

            // JALR_OP
            rvi_pkg::JALR: ALU_res = WIDTH'('b0);

            // BRANCH_OPS, IMM_OPS
            rvi_pkg::BEQ: ALU_res = (rs1 == rs2) ? WIDTH'('b1) : WIDTH'('b0);
            rvi_pkg::BNE: ALU_res = (rs1 != rs2) ? WIDTH'('b1) : WIDTH'('b0);

            rvi_pkg::BLT, rvi_pkg::SLTI, rvi_pkg::SLT: ALU_res = ($signed(rs1) < $signed(rs2)) ? WIDTH'('b1) : WIDTH'('b0); // Less than operations.

            rvi_pkg::BGE: ALU_res = ($signed(rs1) > $signed(rs2)) ? WIDTH'('b1) : WIDTH'('b0);

            rvi_pkg::BLTU , rvi_pkg::SLTIU , rvi_pkg::SLTU: ALU_res = (rs1 < rs2) ? WIDTH'('b1) : WIDTH'('b0);

            rvi_pkg::BGEU: ALU_res = (rs1 > rs2) ? WIDTH'('b1) : WIDTH'('b0);

            // LOAD_OP, STORE_OP, and Addition operations - 32-bit and 64-bit.
            rvi_pkg::LOAD, rvi_pkg::ADDI, rvi_pkg::ADD, rvi_pkg::ADDIW, rvi_pkg::ADDW: ALU_res = rs1 + rs2;
            rvi_pkg::STORE: ALU_res = rs2;

            // IMM_OPS, IMM64_OPS - 32-bit and 64-bit Logical and Shifts.
            rvi_pkg::XORI, rvi_pkg::XOR: ALU_res = rs1 ^ rs2;
            rvi_pkg::ORI, rvi_pkg::OR: ALU_res = rs1 | rs2;
            rvi_pkg::ANDI, rvi_pkg::AND: ALU_res = rs1 & rs2;

            rvi_pkg::SLLI, rvi_pkg::SLL, rvi_pkg::SLLIW, rvi_pkg::SLLW: ALU_res = rs1 << rs2;
            rvi_pkg::SRLI, rvi_pkg::SRL, rvi_pkg::SRLIW, rvi_pkg::SRLW: ALU_res = rs1 >> rs2;

            rvi_pkg::SRAI, rvi_pkg::SRA, rvi_pkg::SRAIW, rvi_pkg::SRAW: ALU_res = $signed(rs1) >>> shamt;

            // REG_OPS
            rvi_pkg::SUB, rvi_pkg::SUBW: ALU_res = rs1 - rs2;

            // FENCE - Temp 64'b0;
            rvi_pkg::FENCE: begin // Memory ordering
                ALU_res = WIDTH'('b0);
            end

            rvi_pkg::PAUSE: begin // Memory ordering
                ALU_res = WIDTH'('b0);
            end

            // ENV - Temp 64'b0;
            rvi_pkg::ECALL: begin
                ALU_res = WIDTH'('b0);
            end

            rvi_pkg::EBREAK: begin
                ALU_res = WIDTH'('b0);
            end

            rvi_pkg::ALU_ZERO: ALU_res = WIDTH'('b0);

            // Default - 64'b0;
            default: ALU_res = WIDTH'('b0);

        endcase

        // Based on ALU_res, output zero?
        ALU_Zero = (ALU_res == WIDTH'('b0)) ? 1'b1 : 1'b0;

    end

endmodule
