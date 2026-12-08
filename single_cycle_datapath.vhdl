------------------------------------------------------------------------
-- University  : University of Alberta
-- Course      : ECE 410
-- Project     : Lab 3
-- File        : single_cycle_datapath.vhdl
-- Authors     : Antonio Alejandro Andara Lara
-- Date        : 23-Oct-2025
------------------------------------------------------------------------
-- Description  : Structural implementation of a single-cycle RISC-V datapath.
--                Includes PC, instruction fetch, decode, ALU, memory, and write-back.
------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY lw_sw_datapath IS
    PORT (
        clock       : IN STD_LOGIC;
        data_mem_ctl     : IN STD_LOGIC; --<dp_13>
        reg_write_ctl     : IN STD_LOGIC; --<dp_10>
        alu_mux_ctl     : IN STD_LOGIC; --<dp_11>
        result_mux_ctl     : IN STD_LOGIC; --<dp_14>
        output_buffer_ctl    : IN STD_LOGIC; --<dp_15>
        sign_extend_ctl      : IN STD_LOGIC_VECTOR(2 DOWNTO 0);  --<dp_8>
        alu_ctl     : IN STD_LOGIC_VECTOR(2 DOWNTO 0);  --<dp-12>
        opcode      : OUT STD_LOGIC_VECTOR(6 DOWNTO 0); --<dp_1>
        funct3      : OUT STD_LOGIC_VECTOR(2 DOWNTO 0); --<dp_2>
        bit30      : OUT STD_LOGIC;    --<dp_3>
        zero_flag   : OUT STD_LOGIC;
        out_data   : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END ENTITY;

ARCHITECTURE structural OF lw_sw_datapath IS

    SIGNAL pc, pc_next, pc_4                : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL instruction, imm_ext, alu_result : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL rs1_data, rs2_data, rd_data      : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL result_mux_o                     : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL alu_mux_o                        : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');

BEGIN
    opcode   <= instruction(6 DOWNTO 0);
    funct3   <= instruction(14 DOWNTO 12);
    bit30   <= instruction(30);

------------------------------------------------------------------------
-- FETCH BLOCK
------------------------------------------------------------------------
    dp_pc_adder : ENTITY work.adder_32(behavioral)  --changed to behavioral
        PORT MAP(
            op_a => pc,
            op_b => x"00000004",
            sum    => pc_4
--            sum => pc_next
        );
        
    dp_branch_mux : ENTITY work.branch_mux(Behavioral)
        PORT MAP(
            pc => pc,
            imm => imm_ext,
            alu_result => alu_result,
            pc_4 => pc_4,
            pc_next => pc_next
        );
    
    dp_pc : ENTITY work.program_counter(Behavioral)
        PORT MAP(
            clock   => clock,
            pc_out  => pc,
            pc_next => pc_next
        );

    dp_instr_mem : ENTITY work.instr_mem(rtl)
        PORT MAP(
            address => pc,
            data    => instruction
        );

------------------------------------------------------------------------
-- DECODE BLOCK
------------------------------------------------------------------------
    dp_regfile : ENTITY work.register_file(behavioral)
        PORT MAP(
            clock    => clock,
            rs1_addr => instruction(19 DOWNTO 15),
            rs2_addr => instruction(24 DOWNTO 20),
            rd_addr  => instruction(11 DOWNTO 7),
            rd_data  => result_mux_o,
            rs1_data => rs1_data,
            rs2_data => rs2_data,
            rd_we    => reg_write_ctl
        );

    -- TODO: Instantiate your immediate extension unit here.
    --       Connect it to the <dp_7> 'instruction[31:7]' input,
    --       the <dp_8> 'imm_sel' control signal, and drive
    --       the <dp_9> 'imm_ext' output.

    dp_sign_extend : ENTITY work.extension_unit(behavioral)
        PORT MAP(
            din => instruction(31 DOWNTO 7),
            ctrl => sign_extend_ctl,
            dout => imm_ext
        );
------------------------------------------------------------------------
-- EXECUTE & MEMORY BLOCK
------------------------------------------------------------------------
    dp_alu_src : ENTITY work.mux_2to1(behavioral)
        PORT MAP(
            in0   => rs2_data,
            in1   => imm_ext,
            out_y => alu_mux_o,
            sel   => alu_mux_ctl
        );

    dp_alu : ENTITY work.alu(behavioral)
        PORT MAP(
            src_a     => rs1_data,
            src_b     => alu_mux_o,
            alu_ctrl  => alu_ctl,
            result    => alu_result,
            zero_flag => zero_flag
        );

    dp_data_mem : ENTITY work.data_mem(rtl)
        PORT MAP(
            clock      => clock,
            address    => alu_result,
            write_data => rs2_data,
            data       => rd_data,
            write_en   => data_mem_ctl
        );

------------------------------------------------------------------------
-- WRITE-BACK BLOCK
------------------------------------------------------------------------
    dp_result_src : ENTITY work.mux_2to1(behavioral)
        PORT MAP(
            in0   => alu_result,
            in1   => rd_data,
            out_y => result_mux_o,
            sel   => result_mux_ctl
        );

    dp_tri_state_buffer: ENTITY work.tri_state_buffer(Behavioral)
        PORT MAP(
            output_en => output_buffer_ctl,
            buffer_input => result_mux_o,
            buffer_output=> out_data
        );

END structural;
