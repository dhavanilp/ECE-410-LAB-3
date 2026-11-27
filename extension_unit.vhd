------------------------------------------------------------------------
-- University  : University of Alberta
-- Course      : ECE 410
-- Project     : Lab 3
-- File        : extension_unit.vhd
-- Authors     : Krish Patel
-- Date        : 12-Nov-2026
------------------------------------------------------------------------
-- Description  : Sign Extend Component
------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity extension_unit is
  Port (
    din : IN STD_LOGIC_VECTOR(31 DOWNTO 7);
    ctrl : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    dout : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
   );
end extension_unit;

architecture Behavioral of extension_unit is

begin

process(din, ctrl)
variable imm : STD_LOGIC_VECTOR(31 DOWNTO 0):= (others => '0'); --temp variable to hold value of immediate
variable extend : STD_LOGIC_VECTOR(31 DOWNTO 0) := (others => '0');  --variable to hold sign extend value

begin
    case ctrl is
        when "010" =>   --I-type, sign extend
            imm(11 DOWNTO 0) := din(31 DOWNTO 20);  --set immediate value imm[11:0]
            extend := (others => imm(11));  --set sign extend based on immediate value
            dout <= extend(31 DOWNTO 12) & imm(11 DOWNTO 0); 
            
        when "011" =>   --U-type, place in upper bit, fill rest with 0s
            imm(31 DOWNTO 12) := din(31 DOWNTO 12);
            extend := (others => '0'); --for U-type extend with 0s
            dout <= imm(31 DOWNTO 12) & extend(11 DOWNTO 0);
            
        when "100" =>   --S-type, combine and sign extend
            imm(11 DOWNTO 5) := din(31 DOWNTO 25);
            imm(4 DOWNTO 0) := din(11 DOWNTO 7);
            extend := (others => imm(11));
            dout <= extend(31 DOWNTO 12) & imm(11 DOWNTO 0);
            
        when "101" =>   --B-type, reorder and combine then sign extend (bit 0 is always 0)
            imm(12) := din(31);
            imm(11) := din(7);
            imm(10 DOWNTO 5) := din(30 DOWNTO 25);
            imm(4 DOWNTO 1) := din(11 DOWNTO 8);
            imm(0) := '0';
            extend := (others => imm(12));
            dout <= extend(31 DOWNTO 13) & imm(12 DOWNTO 0);
        
        when "110" =>   --J-type, reorder and combine then sign extend (bit 0 is always 0)
            imm(20) := din(31);
            imm(19 DOWNTO 12) := din(19 DOWNTO 12);
            imm(11) := din(20);
            imm(10 DOWNTO 1) := din(30 DOWNTO 21);
            imm(0) := '0';
            extend := (others => imm(20));
            dout <= extend(31 DOWNTO 21) & imm(20 DOWNTO 0);
        
        when others => --do nothing
        end case;

end process;

end Behavioral;
