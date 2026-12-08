------------------------------------------------------------------------
-- University  : University of Alberta
-- Course      : ECE 410
-- Project     : Lab 3
-- File        : single_cycle_riscv.vhdl
-- Authors     : Antonio Alejandro Andara Lara
-- Date        : 23-Oct-2025
------------------------------------------------------------------------
-- Description  : Top-level RISC-V CPU combining single-cycle datapath and control logic.
--                Executes basic load, store, and arithmetic instructions.
------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY single_cycle_riscv IS
    PORT (
        clock     : IN STD_LOGIC;
        out_data : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END ENTITY;

ARCHITECTURE Structural OF single_cycle_riscv IS
    SIGNAL zero_flag                       : STD_LOGIC                     := '0';
    SIGNAL pc, pc_next                     : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL instruction, sign_extend_out, alu_result : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL rs1_data, rs2_data, rd_data     : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL data_mem_ctl                    : STD_LOGIC;
    SIGNAL reg_write_ctl                   : STD_LOGIC;
    SIGNAL bit30                           : STD_LOGIC;
    SIGNAL alu_mux_ctl, result_mux_ctl     : STD_LOGIC;
    SIGNAL funct3                          : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL sign_extend_ctl                 : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL alu_ctl                         : STD_LOGIC_VECTOR(2 DOWNTO 0);
    SIGNAL opcode                          : STD_LOGIC_VECTOR(6 DOWNTO 0);
    SIGNAL output_buffer_ctl               : STD_LOGIC := '1'; --added this

BEGIN

    datapath : ENTITY work.lw_sw_datapath(structural)
        PORT MAP(
            clock       => clock,
            -- TODO: complete datapath port connections
            data_mem_ctl => data_mem_ctl,
            reg_write_ctl => reg_write_ctl,
            alu_mux_ctl => alu_mux_ctl,
            result_mux_ctl => result_mux_ctl,
            output_buffer_ctl => output_buffer_ctl,   --set to 1 to always see output
            sign_extend_ctl => sign_extend_ctl,
            alu_ctl => alu_ctl,
            opcode => opcode,
            funct3 => funct3,
            bit30 => bit30,
            zero_flag => zero_flag,
            out_data   => out_data
        );

    control_unit : ENTITY work.controller(behavioral)
        PORT MAP(
            zero_flag   => zero_flag,
            -- TODO: complete controller port connections
            opcode => opcode,
            funct3 => funct3,
            bit30 => bit30,
            alu_mux_ctl => alu_mux_ctl,
            result_mux_ctl => result_mux_ctl,
            data_mem_ctl => data_mem_ctl,
            reg_write_ctl => reg_write_ctl,
            output_buffer_ctl => output_buffer_ctl,
            sign_extend_ctl => sign_extend_ctl,
            alu_ctl => alu_ctl
        );
END Structural;
