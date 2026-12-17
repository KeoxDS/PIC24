----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    20:28:36 01/09/2026 
-- Design Name: 
-- Module Name:    ROM32x24_branches - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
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
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

---- Uncomment the following library declaration if instantiating
---- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ROM32x24 is
    Port ( Addr : in  STD_LOGIC_VECTOR (4 downto 0);
           Data : out  STD_LOGIC_VECTOR (23 downto 0));
end ROM32x24;

architecture Behavioral of ROM32x24 is
	type tROM is array (0 to 31) of STD_LOGIC_VECTOR(23 downto 0);
	
	constant ROM : tROM := (
								-- LOOP:
						x"808100", -- mov 0x1020, w0 ;INW0=0001
						x"400000", -- add w0, w0, w0 ;w0=2 => Z = 0
						x"320018", -- bra z, ERROR ;should not jump to ERROR 
						x"500000", -- sub w0, w0, w0 ;w0=0 => Z = 1  
						x"320001", -- bra z, TEST_CARRY ;should jump to TEST_CARRY 
						x"370015", -- bra ERROR ;fails to jump to TEST_CARRY 
								-- TEST_CARRY:
						x"808100", -- mov 0x1020, w0 ;INW0=0001
						x"400000", -- add w0, w0, w0 ;w0=2 => C = 0
						x"310012", -- bra c, ERROR ;should not jump to ERROR
						x"808100", -- mov 0x1020, w0 ;INW0=0001
						x"808111", -- mov 0x1022, w1 ;INW1=FFFF
						x"400001", -- add w0, w1, w0 ;carry => C = 1
						x"310001", -- bra c, TEST_OVERFLOW ;should jump to TEST_OVERFLOW
						x"37000D", -- bra ERROR ;fails to jump to TEST_OVERFLOW
								-- TEST_OVERFLOW:
						x"808100", -- mov 0x1020, w0 ;INW0=0001
						x"400000", -- add w0, w0, w0 ;w0=2 => OV = 0
						x"30000A", -- bra ov, ERROR ;should not jump to ERROR
						x"808111", -- mov 0x1022, w1 ;INW1=7FFF
						x"400001", -- add w0, w1, w0 ;w0=1 and OV => OV = 1
						x"300001", -- bra ov, TEST_NEGATIVE ;should jump to TEST_NEGATIVE
						x"370006", -- bra ERROR ;fails to jump to TEST_OVERFLOW
								-- TEST_NEGATIVE:
						x"400000", -- add w0, w0, w0 ;w0=2 => N = 0
						x"330004", -- bra n, ERROR ;should not jump to ERROR
						x"808101", -- mov 0x1020, w1 ;INW0=0001
						x"508000", -- sub w1, w0, w0 ;1-2 = -1 => N = 1
						x"33FFE6", -- bra n, LOOP ;should jump to LOOP
						x"370000", -- bra ERROR ;fails to jump to LOOP
								-- ERROR:
						x"808120", -- mov 0x1024, w0 ;send anything to OUTW0
						x"000000",  -- 28
						x"000000", -- 29
						x"000000", -- 30
						x"000000"  -- 31
						);
begin
	Data <= ROM(conv_integer(Addr));

end Behavioral;



