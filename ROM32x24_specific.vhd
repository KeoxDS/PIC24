----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    20:53:32 01/09/2026 
-- Design Name: 
-- Module Name:    ROM32x24_specifics - Behavioral 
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
						x"808100", -- MOV 0x1020, W0 ; INW0 = 0Xffff
						x"808111", -- MOV 0x1022, W1 ; INW1 = 0x0001
						x"400280", -- ADD W0, W0, W5 for carry
						x"DE0101", -- LSR W0, W1, W2 ; Shift ffff right by 1, W2 = 7fff
						x"808100", -- MOV 0x1020, W0 ; INW0 = 0x0002
						x"1800E5", -- SUBBR W0, #0x5, W1 ; Calc 5 - 2 - (NOT C).  C=1, 5 - 2 - 0 = 3. Result positive, C stays 1
						x"808110", -- MOV 0x1022, W0 ; INW1 = 0x0010
						x"4800E5", -- ADDC W0, #0x5, W1 ; 10 + 5 + C. C=1, 10 + 5 + 1 = 16. No overflow, C becomes 0
						x"808100", -- MOV 0x1020, W0 ; INW0 = 0x000F
						x"B28100", -- XOR #0x10, W0 ; XOR 15 with 10 (1010), Result in W0 is 5 (0101)                           
						x"37FFF5", -- BRA Loop
						x"000000", -- 11                                                                    
						x"000000", -- 12
						x"000000", -- 13
						x"000000", -- 14
						x"000000", -- 15
						x"000000", -- 16
						x"000000", -- 17
						x"000000", -- 18
						x"000000", -- 19
						x"000000", -- 20
						x"000000", -- 21
						x"000000", -- 22
						x"000000", -- 23
						x"000000", -- 24
						x"000000", -- 25
						x"000000", -- 26
						x"000000", -- 27
						x"000000", -- 28
						x"000000", -- 29
						x"000000", -- 30
						x"000000"  -- 31
						);
begin
	Data <= ROM(conv_integer(Addr));

end Behavioral;

