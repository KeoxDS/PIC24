----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:38:50 01/09/2026 
-- Design Name: 
-- Module Name:    ALU - Behavioral 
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

entity ALU is
    Port ( CLK : in  STD_LOGIC;
           RdData1 : in  STD_LOGIC_VECTOR (15 downto 0);
           RdData2 : in  STD_LOGIC_VECTOR (15 downto 0);
           CE_N : in  STD_LOGIC;
           CE_OV : in  STD_LOGIC;
           CE_Z : in  STD_LOGIC;
           CE_C : in  STD_LOGIC;
           lit5 : in  STD_LOGIC_VECTOR (4 downto 0);
           lit10 : in  STD_LOGIC_VECTOR (9 downto 0);
           Rezultat : out  STD_LOGIC_VECTOR (15 downto 0);
           N : out  STD_LOGIC;
           OV : out  STD_LOGIC;
           Z : out  STD_LOGIC;
           C : out  STD_LOGIC;
           CarryIn : in  STD_LOGIC;
			  ALUOP: in STD_LOGIC_VECTOR(2 downto 0));
end ALU;

architecture Behavioral of ALU is
	signal s_Rezultat : STD_LOGIC_VECTOR(16 downto 0);
	signal OP1, OP2 : STD_LOGIC_VECTOR(16 downto 0);
	signal s_LSR : STD_LOGIC_VECTOR(16 downto 0);
	signal s_N, s_C, s_OV, s_Z : STD_LOGIC;

begin
	s_LSR <= "00000000000000000" when RdData2(4) = '1' else
				  ("00000000000000000" + RdData1(15 downto conv_integer(RdData2(4 downto 0))));
	OP1 <= '0' & RdData1;
	OP2 <= '0' & RdData2;
	with ALUOP select 
		s_Rezultat <= OP1 + OP2 when "000", --ADD
						  OP1 + ('0' & (NOT RdData2) + 1) when "001", --SUB
						  OP1 AND OP2 when "010", -- AND
						  OP1 OR OP2 when "011", -- IOR
						  s_LSR when "100", -- LSR
						  ("000000000000" & lit5) + ('0' & (NOT RdData1)) + CarryIn when "101",-- SUBBR
						  ('0' & RdData1) + ("000000000000" & lit5) + CarryIn when "110", --ADDC
						  OP2 XOR ("0000000" & lit10) when "111", --XOR
						  x"0000"&b"0" when others;
						  
	Rezultat <= s_Rezultat(15 downto 0);
	s_C <= s_Rezultat(16);
	s_Z <= '1' when (s_Rezultat(15 downto 0) = x"0000") else '0';  
	
	-- Overflow Flag Logic
	with ALUOP select
		s_OV <= -- ADD: Overflow if (Pos + Pos = Neg) OR (Neg + Neg = Pos)
				(RdData1(15) AND RdData2(15) AND NOT s_Rezultat(15)) OR 
				(NOT RdData1(15) AND NOT RdData2(15) AND s_Rezultat(15)) when "000",
				
				-- SUB: Overflow if (Pos - Neg = Neg) OR (Neg - Pos = Pos)
				(NOT RdData1(15) AND RdData2(15) AND s_Rezultat(15)) OR 
				(RdData1(15) AND NOT RdData2(15) AND NOT s_Rezultat(15)) when "001",
				
				-- SUBBR: lit5(Pos) - Wb(Neg) If Result is Neg -> Overflow.
				(RdData1(15) AND s_Rezultat(15)) when "101",
				
				-- ADDC: Wb(Pos) + lit5(Pos) If Result is Neg -> Overflow.
				(NOT RdData1(15) AND s_Rezultat(15)) when "110",
				
				-- Logical operations (AND, OR, LSR, XOR) clear Overflow
				'0' when others;

	s_N <= s_Rezultat(15);
	
	N <= s_N when (rising_edge(CLK) and CE_N = '1');
	Z <= s_Z when (rising_edge(CLK) and CE_Z = '1');
	OV <= s_OV when (rising_edge(CLK) and CE_OV = '1');
	C <= s_C when (rising_edge(CLK) and CE_C = '1');

end Behavioral;

