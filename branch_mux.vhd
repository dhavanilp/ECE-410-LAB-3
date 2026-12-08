----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/14/2026 04:32:23 PM
-- Design Name: 
-- Module Name: branch_mux - Behavioral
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

entity branch_mux is
  Port ( 
    pc : IN STD_LOGIC_VECTOR(31 DOWNTO 0) := (others => '0');  --current pc, not next pc
    imm : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
--    zero_flag : IN STD_LOGIC;
    alu_result : IN STD_LOGIC_VECTOR(31 DOWNTO 0);    --only checking for BEQ for now, will need this if other branch functions needed
    pc_4: IN STD_LOGIC_VECTOR(31 DOWNTO 0); --pc + 4, next pc if branch condition fails
    pc_next : OUT STD_LOGIC_VECTOR(31 DOWNTO 0) --pc +4 or branch pc
  );
end branch_mux;

architecture Behavioral of branch_mux is

SIGNAL pc_branch : STD_LOGIC_VECTOR(31 DOWNTO 0) := pc_4;
SIGNAL pc_next_sig : STD_LOGIC_VECTOR(31 DOWNTO 0) := pc_4;

begin
        
    branch_pc : ENTITY WORK.adder_32(behavioral)
        PORT MAP(
            op_a => pc,
            op_b => imm,
            sum => pc_branch
        );
        
    pc_next <= pc_next_sig;

    pc_next_sig <=
        pc_branch when alu_result = x"00000000" else
        pc_4;

end Behavioral;
