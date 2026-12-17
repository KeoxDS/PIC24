----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:22:46 01/09/2026 
-- Design Name: 
-- Module Name:    PCUpdate - Behavioral 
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

entity PCUpdate is
    Port ( PC : in  STD_LOGIC_VECTOR (5 downto 0);
           Offset : in  STD_LOGIC_VECTOR (4 downto 0);
           Branch : in  STD_LOGIC;
           BranchType : in  STD_LOGIC_VECTOR (2 downto 0);
           N : in  STD_LOGIC;
           C : in  STD_LOGIC;
           Z : in  STD_LOGIC;
           OV : in  STD_LOGIC;
           NewPC : out  STD_LOGIC_VECTOR (5 downto 0));
end PCUpdate;

architecture Behavioral of PCUpdate is
signal s_NewPC: STD_LOGIC_VECTOR (5 downto 0);
signal s_Depl: STD_LOGIC_VECTOR (5 downto 0);
begin

	s_NewPC <= PC + 2;
	s_Depl <= Offset & '0';
	NewPC <= s_NewPC + s_Depl when Branch = '1' and((BranchType = "000" and OV = '1') 
																	or (BranchType = "001" and C = '1')
																	or (BranchType = "010" and Z = '1')
																	or (BranchType = "011" and N = '1')
																	or (BranchType = "111")) else s_NewPC;
	

end Behavioral;

