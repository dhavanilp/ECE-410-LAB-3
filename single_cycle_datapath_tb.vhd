----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/13/2026 06:11:42 PM
-- Design Name: 
-- Module Name: single_cycle_datapath_tb - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity single_cycle_datapath_tb is
  -- Port ( );
end single_cycle_datapath_tb;

architecture Behavioral of single_cycle_datapath_tb is

SIGNAL clock : STD_LOGIC := '1';
SIGNAL tb_data_mem_ctl : STD_LOGIC := '0';
SIGNAL tb_reg_write_ctl : STD_LOGIC := '0';
SIGNAL tb_alu_mux_ctl : STD_LOGIC := '0';
SIGNAL tb_result_mux_ctl : STD_LOGIC := '0';
SIGNAL tb_output_buffer_ctl : STD_LOGIC := '1';
SIGNAL tb_sign_extend_ctl : STD_LOGIC_VECTOR(2 DOWNTO 0) := "000";
SIGNAl tb_alu_ctl : STD_LOGIC_VECTOR(2 DOWNTO 0) := "000";
SIGNAL tb_opcode : STD_LOGIC_VECTOR(6 DOWNTO 0);
SIGNAL tb_funct3 : STD_LOGIC_VECTOR(2 DOWNTO 0);
SIGNAL tb_bit30  : STD_LOGIC;
SIGNAL tb_zero_flag : STD_LOGIC;
SIGNAL tb_out_data : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

dut : ENTITY WORK.lw_sw_datapath(Structural)
    PORT MAP(
        clock => clock,
        data_mem_ctl => tb_data_mem_ctl,
        reg_write_ctl => tb_reg_write_ctl,
        alu_mux_ctl => tb_alu_mux_ctl,
        result_mux_ctl => tb_result_mux_ctl,
        output_buffer_ctl => tb_output_buffer_ctl,
        sign_extend_ctl => tb_sign_extend_ctl,
        alu_ctl => tb_alu_ctl,
        opcode => tb_opcode,
        funct3 => tb_funct3,
        bit30 => tb_bit30,
        zero_flag => tb_zero_flag,
        out_data => tb_out_data
    );
 
    
 stimulus: process
 
  procedure run_test(
    instruction : string(1 TO 17);
    data_mem_ctl : STD_LOGIC;
    reg_write_ctl : STD_LOGIC;
    alu_mux_ctl : STD_LOGIC;
    result_mux_ctl : STD_LOGIC;
    sign_extend_ctl: STD_LOGIC_VECTOR(2 DOWNTO 0);
    alu_ctl : STD_LOGIC_VECTOR(2 DOWNTO 0);
    
    opcode : STD_LOGIC_VECTOR(6 DOWNTO 0);
    funct3 : STD_LOGIC_VECTOR(2 DOWNTO 0);
    bit30 : STD_LOGIC;
    zero_flag : STD_LOGIC;
    out_data : STD_LOGIC_VECTOR(31 DOWNTO 0)
 ) is
 begin
    tb_data_mem_ctl <= data_mem_ctl;
    tb_reg_write_ctl <= reg_write_ctl;
    tb_alu_mux_ctl <= alu_mux_ctl;
    tb_result_mux_ctl <= result_mux_ctl;
    tb_sign_extend_ctl <= sign_extend_ctl;
    tb_alu_ctl <= alu_ctl;
    
    wait for 10ns;
    clock <= NOT clock; -- clk low
    
    assert (tb_opcode = opcode AND tb_funct3 = funct3 AND tb_bit30 = bit30 AND tb_zero_flag = zero_flag AND tb_out_data = out_data) 
    report instruction & " FAILED!" severity error;
    report instruction & " PASSED!" severity note;
    
    wait for 10ns;
    clock <= NOT clock; -- clk high
     
 end procedure;
 
 begin
 -- TEST CASE 1: lw x11, 4(x10) 
 run_test(
    "lw x11, 4(x10)   ",
    '0','1','1','1',
    "010","100",
    "0000011",
    "010",
    '0', '0',
    x"12345678"
 );
 
 --TEST CASE 2: sw x11, 8(x10)
 run_test(
    "sw x11, 8(x10)   ",
    '1', '0', '1', '1',
    "100", "100",
    "0100011",
    "010",
    '0', '0',
    x"deadbeef" 
 );
 
 --TEST CASE 3: lw x12, 12(x0)
 run_test(
    "lw x12, 12(x0)   ",
    '0', '1', '1', '1',
    "100", "100",
    "0000011",
    "010",
    '0', '0',
    x"11111111"
 );
 
 --TEST CASE 4: add x13, x12, x11
 run_test(
    "add x13, x12, x11",
    '0', '1', '0', '0',
    "011", "100",
    "0110011",
    "000", 
    '0', '0',
    x"11111111"
 );
 
 wait;
 end process;


end Behavioral;
