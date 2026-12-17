----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:41:21 01/09/2026 
-- Design Name: 
-- Module Name:    ControlBlock - Behavioral 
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

entity ControlBlock is
    Port ( OPCODE : in  STD_LOGIC_VECTOR (4 downto 0);
           ALUOP : out  STD_LOGIC_VECTOR (2 downto 0);
           MemWr : out  STD_LOGIC;
           Mem2Reg : out  STD_LOGIC;
           RegWr : out  STD_LOGIC;
           RegDest : out  STD_LOGIC;
			  RegBase : out  STD_LOGIC;
           Branch : out  STD_LOGIC;
           CE_N : out  STD_LOGIC;
           CE_OV : out  STD_LOGIC;
           CE_Z : out  STD_LOGIC;
           CE_C : out  STD_LOGIC);
end ControlBlock;

architecture Behavioral of ControlBlock is

begin
	ALUOP <= "000" when OPCODE = "01000"  --ADD
			else "001" when OPCODE = "01010" --SUB
			else "010" when OPCODE = "01100" --AND
			else "011" when OPCODE = "01110" --IOR
			else "100" when OPCODE = "11011" -- LSR
			else "101" when OPCODE = "00011" -- SUBBR
			else "110" when OPCODE = "01001" -- ADDC
			else "111" when OPCODE = "10110"; -- XOR
			
	MemWr <= '1' when OPCODE = "10001"  --MOV Wns, f
			else '0';
			
	Mem2Reg <= '1' when OPCODE = "10000" -- Mov f,Wnd
			else '0';
			
	RegWr <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '1' when OPCODE = "01100" --AND
			else '1' when OPCODE = "01110" --IOR
			else '1' when OPCODE = "10000" -- Mov f,Wnd
			else '0' when OPCODE = "10001"  --MOV Wns, f
			else '0' when OPCODE = "00110" -- BRA
			else '1' when OPCODE = "11011" -- LSR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '1' when OPCODE = "10110" -- XOR
			else '0';
			
	RegDest <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '1' when OPCODE = "01100" --AND
			else '1' when OPCODE = "01110" --IOR
			else '0' when OPCODE = "10000" -- Mov f,Wnd
			else '1' when OPCODE = "11011" -- LSR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '0' when OPCODE = "10110" -- XOR
			else '0';
	
	RegBase <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '1' when OPCODE = "01100" --AND
			else '1' when OPCODE = "01110" --IOR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '0';
	
	Branch <= '1' when OPCODE = "00110" -- BRA
			else '0';
			
	CE_N <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '1' when OPCODE = "01100" --AND
			else '1' when OPCODE = "01110" --IOR
			else '0' when OPCODE = "10000" -- Mov f,Wnd
			else '0' when OPCODE = "10001"  --MOV Wns, f
			else '0' when OPCODE = "00110" -- BRA
			else '1' when OPCODE = "11011" -- LSR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '1' when OPCODE = "10110" -- XOR
			else '0';
			
	CE_OV <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '0' when OPCODE = "01100" --AND
			else '0' when OPCODE = "01110" --IOR
			else '0' when OPCODE = "10000" -- Mov f,Wnd
			else '0' when OPCODE = "10001"  --MOV Wns, f
			else '0' when OPCODE = "00110" -- BRA
			else '0' when OPCODE = "11011" -- LSR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '0' when OPCODE = "10110" -- XOR
			else '0';
			
	CE_Z <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '1' when OPCODE = "01100" --AND
			else '1' when OPCODE = "01110" --IOR
			else '0' when OPCODE = "10000" -- Mov f,Wnd
			else '0' when OPCODE = "10001"  --MOV Wns, f
			else '0' when OPCODE = "00110" -- BRA
			else '1' when OPCODE = "11011" -- LSR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '1' when OPCODE = "10110" -- XOR
			else '0';
			
	CE_C <= '1' when OPCODE = "01000"  --ADD
			else '1' when OPCODE = "01010" --SUB
			else '0' when OPCODE = "01100" --AND
			else '0' when OPCODE = "01110" --IOR
			else '0' when OPCODE = "10000" -- Mov f,Wnd
			else '0' when OPCODE = "10001"  --MOV Wns, f
			else '0' when OPCODE = "00110" -- BRA
			else '0' when OPCODE = "11011" -- LSR
			else '1' when OPCODE = "00011" -- SUBBR
			else '1' when OPCODE = "01001" -- ADDC
			else '0' when OPCODE = "10110" -- XOR
			else '0';
end Behavioral;

