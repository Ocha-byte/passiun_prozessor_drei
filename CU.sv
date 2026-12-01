// Control Unit module
`include "rvi_pkg.sv"

import rvi_pkg::opcode_t;
import rvi_pkg::ALU_t;
import rvi_pkg::IMM_t;

module CU (
    input opcode_t opcode, // input as instr[6:0]
    input logic [2:0] funct3, // input as instr[14:12]
    input logic funct7_bit5, // input as instr[30]
    input logic funct12_bit0, // input as instr[20]
    input logic funct12_bit4, // input as instr[24]
    input logic [24:0] instr, // input as instr[31:7]

    output logic RF_wr_en,
    output logic [1:0] wr_res,
    output logic mem_wr_en,
    output logic jump_en,
    output logic branch_en,
    output logic ALU_src,
    output ALU_t ALU_op,
    output logic [63:0] IMM_Offset
);

// Internal signals
IMM_t IMM_src;
ALU_t ALU_op_int;

// CU output
always_comb begin
	case (opcode)
	    rvi_pkg::LUI_OP: begin
			RF_wr_en = 1'b1;
			wr_res = 2'b10;
			mem_wr_en = 1'b0;
			jump_en = 1'b0;
			branch_en = 1'b0;
			ALU_src = 1'b1;
			ALU_op = rvi_pkg::LUI;
			IMM_src = rvi_pkg::U_type;
		end

		rvi_pkg::AUIPC_OP: begin
		    RF_wr_en = 1'b1;
    		wr_res = 2'b10;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b1;
    		branch_en = 1'b0;
    		ALU_src = 1'b1;
    		ALU_op = rvi_pkg::AUIPC;
    		IMM_src = rvi_pkg::U_type;
		end

		rvi_pkg::JAL_OP: begin
            RF_wr_en = 1'b0;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b1;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = rvi_pkg::JAL;
    		IMM_src = rvi_pkg::J_type;
		end

		rvi_pkg::JALR_OP: begin
		    RF_wr_en = 1'b1;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = rvi_pkg::JALR;
    		IMM_src = rvi_pkg::I_type;
		end

		rvi_pkg::BRANCH_OPS: begin
            RF_wr_en = 1'b1;
    		wr_res = 2'b00;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b0;
    		branch_en = 1'b1;
    		ALU_src = 1'b1;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::B_type;
		end

		rvi_pkg::LOAD_OPS: begin
            RF_wr_en = 1'b1;
    		wr_res = 2'b00;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b1;
    		branch_en = 1'b0;
    		ALU_src = 1'b1;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::I_type;
		end

		rvi_pkg::STORE_OPS: begin
            RF_wr_en = 1'b0;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b1;
    		branch_en = 1'b0;
    		ALU_src = 1'b1;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::S_type;
		end

		rvi_pkg::IMM_OPS: begin
            RF_wr_en = 1'b1;
    		wr_res = 1'b01;
    		mem_wr_en = 1'b1;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b1;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::I_type;
		end

		rvi_pkg::IMM64_OPS: begin
            RF_wr_en = 1'b1;
    		wr_res = 1'b01;
    		mem_wr_en = 1'b1;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b1;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::I_type;
		end

		rvi_pkg::REG_OPS: begin
            RF_wr_en = 1'b1;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b1;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::R_type;
		end

		rvi_pkg::REG64_OPS: begin
            RF_wr_en = 1'b1;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b1;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::R_type;
		end

		rvi_pkg::FENCE_OPS: begin
            RF_wr_en = 1'b0;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::I_type;
		end

		rvi_pkg::ENV_OPS: begin
            RF_wr_en = 1'b0;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = ALU_op_int; // ALU_op decided by ALU_DU.
    		IMM_src = rvi_pkg::I_type;
		end

		rvi_pkg::NOP: begin
            RF_wr_en = 1'b0;
    		wr_res = 2'b11;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = rvi_pkg::ALU_ZERO;
    		IMM_src = rvi_pkg::No_type;
		end

		default: begin
            RF_wr_en = 1'b0;
    		wr_res = 1'b00;
    		mem_wr_en = 1'b0;
    		jump_en = 1'b0;
    		branch_en = 1'b0;
    		ALU_src = 1'b0;
    		ALU_op = rvi_pkg::ALU_ZERO;
    		IMM_src = rvi_pkg::No_type;
		end

	endcase
end

// Internal components
IMM_Gen imm_gen(
    .instr(instr),
    .IMM_src(IMM_src),
    .IMM_Offset(IMM_Offset)
);

ALU_DU alu_du(
    .funct7_bit5(funct7_bit5),
    .funct3(funct3),
    .funct12_bit0(funct12_bit0),
    .funct12_bit4(funct12_bit4),
    .ALU_opcode(opcode),
    .ALU_op(ALU_op_int)
);

endmodule
