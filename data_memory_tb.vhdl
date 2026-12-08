----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/13/2026 02:43:07 PM
-- Design Name: 
-- Module Name: data_memory_tb - Behavioral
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


entity data_memory_tb is
--  Port ( );
end data_memory_tb;

architecture Behavioral of data_memory_tb is
    COMPONENT data_mem is 
        Port(
            address     : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            write_data  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
            write_en    : IN STD_LOGIC;
            clock       : IN STD_LOGIC;
            data        : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;

    -- SIGNALS AND CONSTS
    SIGNAL tb_address     : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL tb_write_data  : STD_LOGIC_VECTOR(31 DOWNTO 0) := (OTHERS => '0');
    SIGNAL tb_write_en    : STD_LOGIC := '0';
    SIGNAL tb_clock       : STD_LOGIC := '0';
    SIGNAL tb_data        : STD_LOGIC_VECTOR(31 DOWNTO 0);

    CONSTANT clk_period   : TIME := 10 ns;

begin

    dut: data_mem

    PORT MAP(
    address => tb_address, write_data => tb_write_data, write_en => tb_write_en, clock => tb_clock, data => tb_data
    );

    clk_proc : process
    begin
        tb_clock <= '0';
        wait for clk_period/2;
        tb_clock <= '1';
        wait for clk_period/2;
    end process;

    stim_proc : process
    begin
    -- ASYNCHRONUS READ TESTS
        -- asynch read of pre-loaded RAM at address 4
        tb_write_en <= '0';
        tb_address  <= x"00000004";
        wait for 2 ns; -- Less than clock period/2, read does not wait for clock
        ASSERT (tb_data = x"12345678")
            REPORT "Async read at address 4 failed" SEVERITY ERROR;
            REPORT "read at address 4 passed. Value: 0x12345678" SEVERITY NOTE; 
            
        -- read address 8 pre loaded value (should be 0xDEADBEEF)
        tb_write_en <= '0';
        tb_address <= x"00000008";
        wait for 2 ns;
        ASSERT (tb_data = x"DEADBEEF")
            REPORT "Async read at address 8 failed" SEVERITY ERROR;
            REPORT "read at address 8 passed. Value: 0xDEADBEEF" SEVERITY NOTE; 
        
        -- read address 12 pre loaded value (should be 0x11111111)
        tb_address <= x"0000000C";
        wait for 2 ns;
        ASSERT (tb_data = x"11111111")
            REPORT "Async read at address 12 failed" SEVERITY ERROR;
            REPORT "read at address 12 pass. Value: 0x11111111" SEVERITY NOTE;

-- SYNCHRONUS WRITE (to add. 16)
        tb_address <= x"00000010";
        tb_write_data <= x"ABCDABCD";
        tb_write_en <= '1';
        wait for 2 ns;
        ASSERT (tb_data = x"00000000")
            REPORT "ERROR data_mem wrote async before clock edge" SEVERITY ERROR;
            REPORT "data_mem wrote sync at clock edge" SEVERITY NOTE;
        
        wait until rising_edge(tb_clock);
        wait for 1 ns;
        ASSERT (tb_data = x"ABCDABCD")
            REPORT "Synch write to add. 16 fail" SEVERITY ERROR;

-- WRITE PROTECT CHECK
        tb_write_en <= '0';
        tb_write_data <= x"FFFFFFFF";
        wait until rising_edge(tb_clock);
        wait for 1 ns;
        ASSERT (tb_data = x"ABCDABCD")
            REPORT "write protect failed, mem overwritten when write_en is 0" SEVERITY ERROR;
            REPORT "write protect pass" SEVERITY NOTE;

    wait;
    end process;

end Behavioral;
