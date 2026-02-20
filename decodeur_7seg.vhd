-----------------------------------------
--BRUDER Thomas
--2023/2024
--decodeur 7 segment
---------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity decodeur_7seg is
    port (
        input  : in  std_logic_vector(3 downto 0);
        output : out std_logic_vector(6 downto 0));
end decodeur_7seg;

architecture BHV of decodeur_7seg is

begin

	process(input)
		begin
		
			case input is
				when "0000" =>  output <= "1000000"; --"1000000";
				when "0001" =>  output <= "1111001"; --"1111001";--"1001111";
				when "0010" =>  output <= "0100100"; --"0100100";--"0010010";
				when "0011" =>  output <= "0110000"; --"0110000";--"0000110";
				when "0100" =>  output <= "0011001"; --"0011001";--"1001100";
				when "0101" =>  output <= "0010010"; --"0010010";--"0100100";
				when "0110" =>  output <= "0000010"; --"0000010";--"0100000";
				when "0111" =>  output <= "1111000"; --"1111000";--"0001111";
				when "1000" =>  output <= "0000000"; --"0000000";--"0000000";
				when "1001" =>  output <= "0010000"; --"0011000";--"0001100";
				when others =>  output <= (others=>'0');
			end case;
		end process;

end BHV;