-----------------------------------------
--BRUDER Thomas
--2023/2024
--Diviseur de frequence d'horloge par  2
---------------------------------------

library ieee;
USE ieee.std_logic_1164.ALL;

Entity divFreq is

	port(clk,Rs : in std_logic;
			dClk : out std_logic);
			
END divFreq;

Architecture Arch_divFreq of divFreq is
	signal outdiv : std_logic;
begin

	P1 : process(Rs,clk)
	Begin
		if(Rs = '0') then
			outdiv <= '0';
		elsif(rising_edge(clk) and Rs = '1') then
			outdiv <= not outdiv;
		end if;
	end process P1;
	dClk <= outdiv;
end Arch_divFreq;