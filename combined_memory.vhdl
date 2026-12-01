------------------------------------------------------------------------
-- University  : University of Alberta
-- Course      : ECE 410
-- Project     : Lab 3
-- File        : data_memory.vhdl
-- Authors     : Antonio Alejandro Andara Lara
-- Date        : 23-Oct-2025
------------------------------------------------------------------------
-- Description  : 1 KB data memory with 32-bit read/write interface.
--                Supports synchronous writes and asynchronous reads.
------------------------------------------------------------------------

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY combined_mem IS
    PORT (
        clock      : IN STD_LOGIC;
        write_en   : IN STD_LOGIC;
        address    : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        write_data : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
        data       : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END ENTITY;

ARCHITECTURE rtl OF combined_mem IS

    -- Byte-addressable RAM
    TYPE memory_data IS ARRAY (0 TO 1023) OF STD_LOGIC_VECTOR(7 DOWNTO 0);

    SIGNAL RAM : memory_data := (
        --------------------------------------------------
        -- PROGRAM
        --------------------------------------------------
--        0 => x"83", 1 => x"23", 2 => x"00", 3 => x"10",     -- lw x7, 256(x0)
--        4 => x"03", 5 => x"24", 6 => x"40", 7 => x"10",     -- lw x8, 260(x0)
--        8 => x"33", 9 => x"03", 10 => x"73", 11 => x"00",   -- add x6, x6, x7
--        12 => x"23", 13 => x"24", 14 => x"60", 15 => x"10", -- sw x6, 264(x0)
--        16 => x"63", 17 => x"04", 18 => x"83", 19 => x"00", -- beq x6, x8, 8
--        20 => x"E3", 21 => x"0A", 22 => x"00", 23 => x"FE", -- beq x0, x0, -12
--        24 => x"03", 25 => x"25", 26 => x"80", 27 => x"10", -- lw x10, 264(x0)
        
        
        -- Modified Program (Part 2) use sim2
        0 => x"83", 1 => x"23", 2 => x"00", 3 => x"10",     -- lw x7, 256(x0)
        4 => x"03", 5 => x"24", 6 => x"40", 7 => x"10",     -- lw x8, 260(x0)
        8 => x"FF", 9 => x"FF", 10 => x"FF", 11 => x"FF",   -- halt
        12 => x"B3", 13 => x"14", 14 => x"74", 15 => x"00",   --sll x9, x8, x7 (0x007414b3)
--        12 => x"33", 13 => x"03", 14 => x"73", 15 => x"00",   -- add x6, x6, x7
        16 => x"33", 17 => x"D5", 18 => x"74", 19 => x"00", --srl x10, x9, x8 (0x0074d533)   
        20 => x"93", 21 => x"05", 22 => x"A5", 23 => x"00", --addi x11, x10, 10 (0x00a50593)
--        16 => x"23", 17 => x"24", 18 => x"60", 19 => x"10", -- sw x6, 264(x0)
        24 => x"63", 25 => x"04", 26 => x"83", 27 => x"00", -- beq x6, x8, 8
        28 => x"E3", 29 => x"0A", 30 => x"00", 31=> x"FE", -- beq x0, x0, -12
        32 => x"03", 33 => x"25", 34 => x"80", 35 => x"10", -- lw x10, 264(x0)
        
        -- Modified Program (Part 3) use sim1
--        0 => x"", 1 => x"", 2 => x"", 3 => x"",

--lw x10, 12(x0) load C
--lw x11, 16(x0) load Seed
--lw x12, x0 load S1
--lw x13, 4(x0) load S2
--lw x14, 8(x0) load S3
--lw x15, 16(x0) load Seed value as first Register value
--sll x16, x15, x12 shift left 1
--and x17, x10, x15 and c and Register
--sll x18, x17, x14 shift left 3
--xor x19, x15, x16 xor register and output of shift 1
--slr x20, x19, x13 shift right 2
--xor x21, x20 x18 xor output of shift 2 and output of shift 3 (final output)
--addi x15, x21, 0 copy the final output value into Register
--beq x0, x0, -28
--Register Values:
--x10 = C value
--x11 = Seed value
--x12 = Shift 1 by (13)
--x13 = Shift 2 by (19)
--x14 = Shift 3 by (12)
--x15 = Register / Shift 1 in
--x16 = Shift 1 out
--x17 = AND out / Shift 3 in
--x18 = Shift 3 out / XOR2 first in
--x19 = XOR1 out / Shift 2 in
--x20 = Shift 2 out / XOR2 second in
--x21 = XOR2 out / Final Scrambled value

        
        -- Modified Data (Part 3)
--        0 => x"0D", 1 => x"00", 2 => x"00", 3 => x"00", --S1 = 13
--        4 => x"13", 5 => x"00", 6 => x"00", 7 => x"00", --S2 = 19
--        8 => x"0C", 9 => x"00", 10 => x"00", 11 => x"00", --S3 = 12
--        12 => x"FE", 13 => x"FF", 14 => x"FF", 15 => x"FF", --C = 0xFFFF FFFE
--        16 => x"", 17 => x"", 18 => x"", 19 => x"",   --Seed
        --------------------------------------------------
        -- DATA
        --------------------------------------------------
        256 => x"01", 257 => x"00", 258 => x"00", 259 => x"00", -- x"00000001"
        260 => x"05", 261 => x"00", 262 => x"00", 263 => x"00", -- x"00000005"
        OTHERS => (OTHERS => '0')
    );
    SIGNAL addr_int : INTEGER := 0;

BEGIN
    addr_int <= to_integer(unsigned(address(9 DOWNTO 0))); -- Address conversion fits 1 KB

    PROCESS (clock)
    BEGIN
        IF rising_edge(clock) AND write_en = '1' THEN
            RAM(addr_int)     <= write_data(7 DOWNTO 0);
            RAM(addr_int + 1) <= write_data(15 DOWNTO 8);
            RAM(addr_int + 2) <= write_data(23 DOWNTO 16);
            RAM(addr_int + 3) <= write_data(31 DOWNTO 24);
        END IF;
    END PROCESS;

    -- read 4 consecutive bytes form one 32-bit word
    data <= RAM(addr_int + 3) &
            RAM(addr_int + 2) &
            RAM(addr_int + 1) &
            RAM(addr_int);

END ARCHITECTURE rtl;
