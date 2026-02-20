-----------------------------------------
--BRUDER Thomas
--2023/2024
--Score & life player (Work In Progress)
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

entity score_vieShip is
PORT (
	reset,clk : in std_logic;
	posXShip,posYShip : in std_logic_vector(9 downto 0);
	posXPointu,posYPointu : in std_logic_vector(9 downto 0);
	posXPoulp,posYPoulp : in std_logic_vector(9 downto 0);
	vie : out std_logic_vector(3 downto 0);
	retour_poulp,retour_pointu : out std_logic
);
end score_vieShip;

Architecture behavioral of score_vieShip is

signal s_vie: std_logic_vector (3 downto 0);

begin

process(reset,clk)
begin
	if(reset = '0')then
		s_vie <= "1000";
		retour_poulp <= '0';
		retour_pointu <= '0';
		
	elsif(reset = '1' and rising_edge(clk))then
		if  ((posXship >= posXpoulp and posXship <= posXpoulp+16) and (posYship >= posYpoulp and posYship <= posYpoulp+16)) then
		      if(s_vie = "0001")then
					s_vie <= "1000";
				else
					s_vie <= s_vie - 1;
				end if;
				retour_poulp <= '1'; 
				retour_pointu <= '0';
		  elsif  ((posXship >= posXPointu and posXship <= posXPointu+16) and (posYship >= posYPointu and posYship <= posYPointu+16)) then
				if(s_vie = "0001")then
					s_vie <= "1000";
				else
					s_vie <= s_vie - 1;
				end if;
				
				retour_poulp <= '0';
				retour_pointu <= '1';
		  else
				s_vie <= s_vie;
				retour_poulp <= '0';
				retour_pointu <= '0';
		  end if;
		  
   end if;
end process;

vie <= s_vie;

end behavioral;