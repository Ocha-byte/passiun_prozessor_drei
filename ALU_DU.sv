// ALU Decode Unit module
`include "rvi_pkg.sv"
import rvi_pkg::ALU_t;
import rvi_pkg::opcode_t;

module ALU_DU (
    input logic funct7_bit5,
    input logic [2:0] funct3,
    input logic funct12_bit0,
    input logic funct12_bit4,
    input opcode_t ALU_opcode,
    output ALU_t ALU_op
);

always_comb begin
	case (ALU_opcode)
        rvi_pkg::LUI_OP: ALU_op = rvi_pkg::LUI;
        rvi_pkg::AUIPC_OP: ALU_op = rvi_pkg::AUIPC;
        rvi_pkg::JAL_OP: ALU_op = rvi_pkg::JAL;
        rvi_pkg::JALR_OP: ALU_op = rvi_pkg::JALR;

		rvi_pkg::BRANCH_OPS: begin
		    case (funct3)
				3'b000: ALU_op = rvi_pkg::BEQ;
                3'b001: ALU_op = rvi_pkg::BNE;
                3'b100: ALU_op = rvi_pkg::BLT;
                3'b101: ALU_op = rvi_pkg::BGE;
                3'b110: ALU_op = rvi_pkg::BLTU;
                3'b111: ALU_op = rvi_pkg::BGEU;
                default: ALU_op = rvi_pkg::ALU_ZERO;
            endcase
		end

		rvi_pkg::LOAD_OPS: ALU_op = rvi_pkg::LOAD;
		rvi_pkg::STORE_OPS: ALU_op = rvi_pkg::STORE;

		rvi_pkg::IMM_OPS: begin
		    case (funct3)
				3'b000: ALU_op = rvi_pkg::ADDI;
                3'b010: ALU_op = rvi_pkg::SLTI;
                3'b011: ALU_op = rvi_pkg::SLTIU;
                3'b100: ALU_op = rvi_pkg::XORI;
                3'b110: ALU_op = rvi_pkg::ORI;
                3'b111: ALU_op = rvi_pkg::ANDI;
                3'b001: ALU_op = rvi_pkg::SLLI;
                3'b101: ALU_op = (funct7_bit5 == 1'b1) ? rvi_pkg::SRAI : rvi_pkg::SRLI;
                default: ALU_op = rvi_pkg::ALU_ZERO;
            endcase
        end

        rvi_pkg::IMM64_OPS: begin
            case (funct3)
                3'b000: ALU_op = rvi_pkg::ADDIW;
                3'b001: ALU_op = rvi_pkg::SLLIW;
                3'b101: ALU_op = (funct7_bit5 == 1'b1) ? rvi_pkg::SRAIW : rvi_pkg::SRLIW;
                default: ALU_op = rvi_pkg::ALU_ZERO;
            endcase
        end

        rvi_pkg::REG_OPS: begin
            case (funct3)
                3'b000: ALU_op = (funct7_bit5 == 1'b1) ? rvi_pkg::SUB : rvi_pkg::ADD;
                3'b001: ALU_op = rvi_pkg::SLL;
                3'b010: ALU_op = rvi_pkg::SLT;
                3'b011: ALU_op = rvi_pkg::SLTU;
                3'b100: ALU_op = rvi_pkg::XOR;
                3'b101: ALU_op = (funct7_bit5 == 1'b1) ? rvi_pkg::SRA : rvi_pkg::SRL;
                3'b110: ALU_op = rvi_pkg::OR;
                3'b111: ALU_op = rvi_pkg::AND;
                default: ALU_op = rvi_pkg::ALU_ZERO;
            endcase
        end

        rvi_pkg::REG64_OPS: begin
            case (funct3)
                3'b000: ALU_op = (funct7_bit5 == 1'b1) ? rvi_pkg::SUBW : rvi_pkg::ADDW;
                3'b001: ALU_op = rvi_pkg::SLLW;
                3'b101: ALU_op = (funct7_bit5 == 1'b1) ? rvi_pkg::SRAW : rvi_pkg::SRLW;
                default: ALU_op = rvi_pkg::ALU_ZERO;
            endcase
        end

        rvi_pkg::FENCE_OPS: ALU_op = (funct12_bit4 == 1'b1) ? rvi_pkg::PAUSE : rvi_pkg::FENCE;
        rvi_pkg::ENV_OPS: ALU_op = (funct12_bit0 == 1'b1) ? rvi_pkg::EBREAK : rvi_pkg::ECALL;

        rvi_pkg::NOP: ALU_op = rvi_pkg::ALU_ZERO;
        default: ALU_op = rvi_pkg::ALU_ZERO;

	endcase
end

endmodule
