----------------------------------------------------------------------------------
-- Company: joe
-- Engineer: mama
-- 
-- Create Date: 11/13/2026 02:43:07 PM
-- Design Name: 
-- Module Name: tb_template - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity single_cycle_controller_tb is
--  Port ( );
end single_cycle_controller_tb;

architecture Behavioral of single_cycle_controller_tb is

COMPONENT controller is
Port(
    opcode              : IN STD_LOGIC_VECTOR(6 DOWNTO 0);
    funct3              : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    bit30               : IN STD_LOGIC;
    zero_flag           : IN STD_LOGIC;
    alu_mux_ctl         : OUT STD_LOGIC;
    result_mux_ctl      : OUT STD_LOGIC;
    data_mem_ctl        : OUT STD_LOGIC;
    reg_write_ctl       : OUT STD_LOGIC;
    output_buffer_ctl   : OUT STD_LOGIC;
    sign_extend_ctl     : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
    alu_ctl             : OUT STD_LOGIC_VECTOR(2 DOWNTO 0)
);
END COMPONENT;

-- TB Singals
SIGNAL tb_opcode            : STD_LOGIC_VECTOR(6 DOWNTO 0) := (OTHERS => '0');
SIGNAL tb_funct3            : STD_LOGIC_VECTOR(2 DOWNTO 0) := (OTHERS => '0');
SIGNAL tb_bit30             : STD_LOGIC := '0';
SIGNAL tb_zero_flag         : STD_LOGIC := '0';
SIGNAL tb_alu_mux_ctl       : STD_LOGIC;
SIGNAL tb_result_mux_ctl    : STD_LOGIC;
SIGNAL tb_data_mem_ctl      : STD_LOGIC;
SIGNAL tb_reg_write_ctl     : STD_LOGIC;
SIGNAL tb_output_buffer_ctl : STD_LOGIC;
SIGNAL tb_sign_extend_ctl   : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL tb_alu_ctl           : STD_LOGIC_VECTOR(2 DOWNTO 0);

begin
-- design under test
dut: controller 

PORT MAP(
opcode => tb_opcode, funct3 => tb_funct3, bit30 => tb_bit30, zero_flag => tb_zero_flag, alu_mux_ctl => tb_alu_mux_ctl, result_mux_ctl => tb_result_mux_ctl, 
data_mem_ctl => tb_data_mem_ctl, reg_write_ctl => tb_reg_write_ctl, output_buffer_ctl => tb_output_buffer_ctl, sign_extend_ctl => tb_sign_extend_ctl, alu_ctl => tb_alu_ctl
);

sitm_proc: process

begin
-- TEST CASE 1: LW (opcode is 0000011, func3 is 010, bit30 is 0)
-- OUTPUT EXPECTED: alu_mux is 1, result_mux is 1, reg_write is 1, and data_mem is 0
    tb_opcode <= "0000011";
    tb_funct3 <= "010";
    tb_bit30 <= '0';
    wait for 20 ns;
    ASSERT (tb_alu_mux_ctl = '1' AND tb_result_mux_ctl = '1' AND tb_reg_write_ctl = '1' AND tb_data_mem_ctl = '0')
    REPORT "LW ctrl signal mistmatch" SEVERITY ERROR;
    REPORT "LW ctrl signal pass" SEVERITY NOTE;

-- TEST CASE 2: SW (opcode is 0100011, func3 is 010, bit30 is 0)
-- OUTPUT EXPECTED: alu_mux is 1, result_mux is 1, reg_write is 0, and data_mem is 1
    tb_opcode <= "0100011";
    tb_funct3 <= "010";
    tb_bit30 <= '0';
    wait for 20 ns;
    ASSERT (tb_alu_mux_ctl = '1' AND tb_result_mux_ctl = '1' AND tb_reg_write_ctl = '0' AND tb_data_mem_ctl = '1')
    REPORT "SW ctrl signal mistmatch" SEVERITY ERROR;
    REPORT "SW ctrl signal pass" SEVERITY NOTE;


-- TEST CASE 3: ADD (opcode is 0110011, funct3 is 000, bit30 is 0)
-- OUTPUT EXPECTED: alu_mux is 0, result_mux is 0, reg_write is 1, and data_mem is 0
    tb_opcode <= "0110011";
    tb_funct3 <= "000";
    tb_bit30 <= '0';
    wait for 20 ns;
    ASSERT (tb_alu_mux_ctl = '0' AND tb_result_mux_ctl = '0' AND tb_reg_write_ctl = '1' AND tb_data_mem_ctl = '0')
    REPORT "ADD ctrl signal mistmatch" SEVERITY ERROR;
    REPORT "ADD ctrl signal pass" SEVERITY NOTE;



-- TEST CASE 4: INVALID r-type instr. (opcode is 0110011, bit30 is 1)
-- OUTPUT EXPECTED: alu_mux is 0, result_mux is 0, reg_write is 0, and data_mem is 0
    tb_opcode <= "0110011";
    tb_bit30 <= '1';
    wait for 20 ns;
    ASSERT (tb_alu_mux_ctl = '0' AND tb_result_mux_ctl = '0' AND tb_reg_write_ctl = '0' AND tb_data_mem_ctl = '0')
    REPORT "INVALID r-type instr. ctrl signal mistmatch" SEVERITY ERROR;
    REPORT "INVALID r-type instr. ctrl signal pass" SEVERITY NOTE;

-- TEST CASE 5: INVALID opcode (opcode is 1111111)
-- OUTPUT EXPECTED: alu_mux is 0, result_mux is 0, reg_write is 0, and data_mem is 0
    tb_opcode <= "1111111";
    tb_funct3 <= "010";
    tb_bit30 <= '0';
    wait for 20 ns;
    ASSERT (tb_alu_mux_ctl = '0' AND tb_result_mux_ctl = '0' AND tb_reg_write_ctl = '0' AND tb_data_mem_ctl = '0')
    REPORT "INVALID opcode ctrl signal mistmatch" SEVERITY ERROR;
    REPORT "INVALID opcode ctrl signal pass" SEVERITY NOTE;

wait;

END process;
end Behavioral;
