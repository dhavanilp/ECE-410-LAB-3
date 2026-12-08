------------------------------------------------------------------------
-- University  : University of Alberta
-- Course      : ECE 410
-- Project     : Lab 3
-- File        : single_cycle_controller.vhdl
-- Authors     : Antonio Alejandro Andara Lara
-- Date        : 23-Oct-2025
------------------------------------------------------------------------
-- Description  : Single-cycle control unit for a simple RISC-V processor.
--                Decodes opcode, funct3, and funct7 fields to generate
--                ALU, memory, and register control signals.
------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY controller IS
    PORT (
        opcode    : IN STD_LOGIC_VECTOR(6 DOWNTO 0); --<dp_1>
        funct3    : IN STD_LOGIC_VECTOR(2 DOWNTO 0); --<dp_2>
        bit30    : IN STD_LOGIC;   --<dp_3>
        zero_flag : IN STD_LOGIC;
        alu_mux_ctl   : OUT STD_LOGIC;  --<dp_11>
        result_mux_ctl   : OUT STD_LOGIC;  --<dp_14>
        data_mem_ctl   : OUT STD_LOGIC;  --<dp_13>
        reg_write_ctl   : OUT STD_LOGIC;  --<dp_10>
        output_buffer_ctl   : OUT STD_LOGIC;  --<dp_15>
        sign_extend_ctl    : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);   --<dp_8>
        alu_ctl   : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)    --<dp_12>
        
    );
END controller;

ARCHITECTURE Behavioral OF controller IS
    -- "controls" is a compact control word encoding all the main control signals.
    -- Bit mapping (from MSB to LSB):
    --   [9]   - Selects ALU B operand source (0 = register, 1 = immediate)
    --   [8]   - Selects write-back data source (0 = ALU result, 1 = memory read)
    --   [7]   - Enables register file write
    --   [6]   - Enables data memory write
    --   [5:3] - Selects immediate format depending on the instruction type (I, S, etc.)
    --   [2:0] - ALU control operation code
    --
    -- Each instruction assigns a 10-bit pattern to "controls" that defines its full
    -- control behavior in a single line using the WITH-SELECT statement below.
    SIGNAL controls     : STD_LOGIC_VECTOR(9 DOWNTO 0);

    -- added for visibility in simulation
    TYPE instruction IS (LW, SW, ADD, NOP, BR);
    SIGNAL instr : instruction := NOP;
    SIGNAL aux          : STD_LOGIC_VECTOR(10 DOWNTO 0);

    -- Instruction opcodes. add new values for each instruction
    CONSTANT OPCODE_LW  : STD_LOGIC_VECTOR(6 DOWNTO 0)  := "0000011";
    CONSTANT OPCODE_SW  : STD_LOGIC_VECTOR(6 DOWNTO 0)  := "0100011";
    CONSTANT OPCODE_ADD : STD_LOGIC_VECTOR(6 DOWNTO 0)  := "0110011";
    CONSTANT OPCODE_BR  : STD_LOGIC_VECTOR(6 DOWNTO 0)  := "1100011";

    -- Control signals per instruction
    CONSTANT CTRL_LW  : STD_LOGIC_VECTOR(9 DOWNTO 0) := "1110010100";
    CONSTANT CTRL_SW  : STD_LOGIC_VECTOR(9 DOWNTO 0) := "1101100100";
    CONSTANT CTRL_ADD : STD_LOGIC_VECTOR(9 DOWNTO 0) := "0010011100";
    CONSTANT CTRL_NOP : STD_LOGIC_VECTOR(9 DOWNTO 0) := "0000000000";
    CONSTANT CTRL_BEQ : STD_LOGIC_VECTOR(9 DOWNTO 0) := "0000101101";
--    CONSTANT CTRL_BNE : STD_LOGIC_VECTOR(9 DOWNTO 0) := "";
--    CONSTANT CTRL_BLT : STD_LOGIC_VECTOR(9 DOWNTO 0) := "";
--    CONSTANT CTRL_BGE : STD_LOGIC_VECTOR(9 DOWNTO 0) := "";
--    CONSTANT CTRL_BLTU : STD_LOGIC_VECTOR(9 DOWNTO 0) := "";
--    CONSTANT CTRL_BGEU : STD_LOGIC_VECTOR(9 DOWNTO 0) := "";

    
    
BEGIN
    output_buffer_ctl <= '1';
    aux <= bit30 & funct3 & opcode;

    decode : PROCESS (opcode, funct3, bit30)
    BEGIN
        controls <= CTRL_NOP; -- default assignment

        CASE opcode IS
            WHEN OPCODE_LW =>
                instr <= LW;
                controls <= CTRL_LW;
            WHEN OPCODE_SW =>
                instr <= SW;
                controls <= CTRL_SW;
            WHEN OPCODE_ADD =>
                IF funct3 = "000" AND bit30 = '0' THEN
                    instr <= ADD;
                    controls <= CTRL_ADD;
                END IF;
            WHEN OPCODE_BR =>
                IF funct3 = "000" THEN
                    instr <= BR;
                    controls <= CTRL_BEQ;
                END IF;
            WHEN OTHERS =>
                instr <= NOP;
                controls <= CTRL_NOP;
        END CASE;
    END PROCESS;

    -- controller output assignments
    alu_mux_ctl <= controls(9);
    result_mux_ctl <= controls(8);
    reg_write_ctl <= controls(7);
    data_mem_ctl <= controls(6);
    sign_extend_ctl  <= controls(5 DOWNTO 3);
    alu_ctl <= controls(2 DOWNTO 0);

END Behavioral;
