package rvi_pkg;

    // ALU - Operations
    parameter ALU_OP_NUM = 6; // 2^6 = 64 operations.
    parameter CU_OP_NUM = 7; // CU Opcodes.

    typedef enum logic [CU_OP_NUM - 1:0] {
        LUI_OP = 7'b011_0111,
        AUIPC_OP = 7'b001_0111,
        JAL_OP = 7'b110_1111,
        JALR_OP = 7'b110_0111,
        BRANCH_OPS = 7'b110_0011,
        LOAD_OPS = 7'b000_0011,
        STORE_OPS  = 7'b010_0011,
        IMM_OPS = 7'b001_0011,
        IMM64_OPS = 7'b001_1011,
        REG_OPS  = 7'b011_0011,
        REG64_OPS = 7'b011_1011,
        FENCE_OPS = 7'b000_1111,
        ENV_OPS = 7'b111_0011,
        NOP = 7'b0_000_000
    } opcode_t;

    typedef enum logic [2:0] {
        No_type = 3'b000,
        R_type = 3'b001,
        I_type = 3'b010,
        S_type = 3'b011,
        B_type = 3'b100,
        U_type = 3'b101,
        J_type = 3'b110
    } IMM_t;

    typedef enum logic [ALU_OP_NUM-1:0] {

        // 32-bit instructions
        LUI =           ALU_OP_NUM'('d0),
        AUIPC =         ALU_OP_NUM'('d1),
        JAL =           ALU_OP_NUM'('d2),
        JALR =          ALU_OP_NUM'('d3),
        BEQ =           ALU_OP_NUM'('d4),
        BNE =           ALU_OP_NUM'('d5),
        BLT =           ALU_OP_NUM'('d6),
        BGE =           ALU_OP_NUM'('d7),
        BLTU =          ALU_OP_NUM'('d8),
        BGEU =          ALU_OP_NUM'('d9),
        LOAD =          ALU_OP_NUM'('d10), // includes 64-bit variant
        STORE =         ALU_OP_NUM'('d11), // includes 64-bit variant
        ADDI =          ALU_OP_NUM'('d12),
        SLTI =          ALU_OP_NUM'('d13),
        SLTIU =         ALU_OP_NUM'('d14),
        XORI =          ALU_OP_NUM'('d15),
        ORI =           ALU_OP_NUM'('d16),
        ANDI =          ALU_OP_NUM'('d17),
        SLLI =          ALU_OP_NUM'('d18),
        SRLI =          ALU_OP_NUM'('d19),
        SRAI =          ALU_OP_NUM'('d20),
        ADD =           ALU_OP_NUM'('d21),
        SUB =           ALU_OP_NUM'('d22),
        SLL =           ALU_OP_NUM'('d23),
        SLT =           ALU_OP_NUM'('d24),
        SLTU =          ALU_OP_NUM'('d25),
        XOR =           ALU_OP_NUM'('d26),
        SRL =           ALU_OP_NUM'('d27),
        SRA =           ALU_OP_NUM'('d28),
        OR =            ALU_OP_NUM'('d29),
        AND =           ALU_OP_NUM'('d30),
        FENCE =         ALU_OP_NUM'('d31),
        PAUSE =         ALU_OP_NUM'('d32),
        ECALL =         ALU_OP_NUM'('d33),
        EBREAK =        ALU_OP_NUM'('d34),

        // 64-bit instructions
        LWU =           ALU_OP_NUM'('d35),
        LD =            ALU_OP_NUM'('d36),
        ADDIW =         ALU_OP_NUM'('d37),
        SLLIW =         ALU_OP_NUM'('d38),
        SRLIW =         ALU_OP_NUM'('d39),
        SRAIW =         ALU_OP_NUM'('d40),
        ADDW =          ALU_OP_NUM'('d41),
        SUBW =          ALU_OP_NUM'('d42),
        SLLW =          ALU_OP_NUM'('d43),
        SRLW =          ALU_OP_NUM'('d44),
        SRAW =          ALU_OP_NUM'('d45),

        ALU_ZERO =      ALU_OP_NUM'('d46)

    } ALU_t;

endpackage
