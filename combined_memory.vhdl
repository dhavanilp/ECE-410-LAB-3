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
--        0 => x"83", 1 => x"23", 2 => x"00", 3 => x"10",     -- lw x7, 256(x0)
--        4 => x"03", 5 => x"24", 6 => x"40", 7 => x"10",     -- lw x8, 260(x0)
--        8 => x"FF", 9 => x"FF", 10 => x"FF", 11 => x"FF",   -- halt
--        12 => x"B3", 13 => x"14", 14 => x"74", 15 => x"00",   --sll x9, x8, x7 (0x007414b3)
----        12 => x"33", 13 => x"03", 14 => x"73", 15 => x"00",   -- add x6, x6, x7
--        16 => x"33", 17 => x"D5", 18 => x"74", 19 => x"00", --srl x10, x9, x8 (0x0074d533)   
--        20 => x"93", 21 => x"05", 22 => x"A5", 23 => x"00", --addi x11, x10, 10 (0x00a50593)
----        16 => x"23", 17 => x"24", 18 => x"60", 19 => x"10", -- sw x6, 264(x0)
--        24 => x"63", 25 => x"04", 26 => x"83", 27 => x"00", -- beq x6, x8, 8
--        28 => x"E3", 29 => x"0A", 30 => x"00", 31=> x"FE", -- beq x0, x0, -12
--        32 => x"03", 33 => x"25", 34 => x"80", 35 => x"10", -- lw x10, 264(x0)
        
        -- Modified Program (Part 3) use sim1
        0 => x"03", 1 => x"25", 2 => x"80", 3 => x"0F", --lw x10, 248(x0)(0x0f802503) load C
        4 => x"83", 5 => x"25", 6 => x"C0", 7 => x"0F", --lw x11, 252(x0) (0x0fc02583) load Seed
        8 => x"03", 9 => x"26", 10 => x"00", 11 => x"00",   --lw x12, x0 (0x00002603) load S1
        12 => x"83", 13 => x"26", 14 => x"00", 15 => x"0F", --lw x13, 240(x0)(0x0f002683) load S2
        16 => x"03", 17 => x"27", 18 => x"40", 19 => x"0F", --lw x14, 244(x0) (0x0f402703) load S3
        20 => x"83", 21 => x"27", 22 => x"C0", 23 => x"0F", --lw x15, 252(x0)(0x0fc02783) load Seed value as first Register value
        24 => x"33", 25 => x"98", 26 => x"C7", 27 => x"00", --sll x16, x15, x12 (0x00c79833) shift left 1
        28 => x"B3", 29 => x"78", 30 => x"F5", 31 => x"00", --and x17, x10, x15 (0x00f578b3) and c and Register
        32 => x"33", 33 => x"99", 34 => x"E8", 35 => x"00", --sll x18, x17, x14 (0x00e89933) shift left 3
        36 => x"B3", 37 => x"C9", 38 => x"07", 39 => x"01", --xor x19, x15, x16 (0x0107c9b3) xor register and output of shift 1
        40 => x"33", 41 => x"DA", 42 => x"D9", 43 => x"00", --srl x20, x19, x13 (0x00d9da33) shift right 2
        44 => x"B3", 45 => x"4A", 46 => x"2A", 47 => x"01", --xor x21, x20 x18 (0x012a4ab3)xor output of shift 2 and output of shift 3 (final output)
        48 => x"93", 49 => x"87", 50 => x"0A", 51 => x"00", --addi x15, x21, 0 (0x000a8793) copy the final output value into Register
        52 => x"E3", 53 => x"02", 54 => x"00", 55 => x"FE", --beq x0, x0, -28 (0xfe0002e3)
        -- 0xfe000ee3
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
       236 => x"0D", 237 => x"00", 238 => x"00", 239 => x"00", --S1 = 13
       240 => x"13", 241 => x"00", 242 => x"00", 243 => x"00", --S2 = 19
       244 => x"0C", 245 => x"00", 246 => x"00", 247 => x"00", --S3 = 12
       248 => x"FE", 249 => x"FF", 250 => x"FF", 251 => x"FF", --C = 0xFFFF FFFE
       252 => x"89", 253 => x"18", 254 => x"A5", 255 => x"A5",   --Seed = 0xA5A51889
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
