-----------------------------------------
--BRUDER Thomas
--2023/2024
--Diviseur de frequence modulable
---------------------------------------

library ieee;
USE ieee.std_logic_1164.ALL;
use IEEE.numeric_std.all;


Entity Fdivider is
	generic(taille : integer);
	port(Rs,clk: IN std_logic;
			speed : in std_logic_vector(taille-1 downto 0);
			trigControl : Out std_logic);
end Fdivider;


Architecture Arch_Fdivider of Fdivider is
	signal count_int : unsigned(23 downto 0);
	Begin
		PROCESS (clk,Rs)
		BEGIN
			IF (clk'EVENT AND clk = '1') THEN
				IF (count_int = unsigned(speed))THEN --010011000110000000000000 5m
					trigControl <='1';
					count_int <= (others=>'0');
				ELSE
					trigControl <= '0';
					count_int <= count_int + 1;
				END IF;
			END IF;
			IF(Rs = '0') THEN
				count_int <= (others=>'0');
			END IF;
	END PROCESS;

end Arch_Fdivider;