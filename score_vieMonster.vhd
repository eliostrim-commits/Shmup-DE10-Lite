-----------------------------------------
--BRUDER Thomas
--2023/2024
--Score & life monster (Work In Progress)
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;
use IEEE.STD_LOGIC_ARITH.ALL;

entity score_vieMonster is
PORT (
	reset,clk : in std_logic;
	posXTir,posYTir : in std_logic_vector(9 downto 0);
	posXPointu,posYPointu : in std_logic_vector(9 downto 0);
	posXPoulp,posYPoulp : in std_logic_vector(9 downto 0);
	score : out std_logic_vector(7 downto 0);
	retour_poulp,retour_pointu : out std_logic
);
end score_vieMonster;

Architecture behavioral of score_vieMonster is

signal s_score: std_logic_vector (7 downto 0);
signal s_touche1: std_logic;
signal s_touche2: std_logic;


begin

process(reset,clk)
begin
	if(reset = '0')then
		--s_score <= (others => '0');
		s_touche1 <= '0';
		s_touche2 <= '0';
		retour_poulp <= '0';
		retour_pointu <= '0';
		
	elsif(reset = '1' and rising_edge(clk))then
	
		if  ((posXTir >= posXPoulp and posXTir <= posXPoulp+16) and (posYTir >= posYPoulp and posYTir <= posYPoulp+16)) then
		      
				--if(s_score(3 downto 0) = 9)then
					--s_score(3 downto 0) <= (others =>'0');
					--s_score(7 downto 4) <= s_score(7 downto 4) + 1;
				--else
				--	s_score(3 downto 0) <= s_score(3 downto 0) + 1;
				--end if;
				
				s_touche1 <= '1';
				
				retour_poulp <= '1'; 
				retour_pointu <= '0';
		  elsif  ((posXTir >= posXPointu and posXTir <= posXPointu+16) and (posYTir >= posYPointu and posYTir <= posYPointu+16)) then
		  
				--if(s_score(3 downto 0) = 9)then
				--	s_score(3 downto 0) <= (others =>'0');
				--	s_score(7 downto 4) <= s_score(7 downto 4) + 1;
				--else
				--	s_score(3 downto 0) <= s_score(3 downto 0) + 1;
				--end if;
				
            s_touche2 <= '1';
				
				
				retour_poulp <= '0';
				retour_pointu <= '1';
		  else
				--s_score <= s_score;
				s_touche1 <= '0';
				s_touche2 <= '0';
				
				retour_poulp <= '0';
				retour_pointu <= '0';
		  end if;
		  
		  
   end if;
end process;

process(s_touche1,s_touche2,reset, clk)
	begin
	
	if(reset = '0')then
		s_score <= (others => '0');
		
	elsif(reset = '1' and rising_edge(clk))then
	
		if(s_touche1 = '1')then
		  s_score(3 downto 0) <= s_score(3 downto 0) + 1;
		  
		elsif(s_touche2 = '1')then
		  s_score(3 downto 0) <= s_score(3 downto 0) + 1;
		else
			s_score(3 downto 0) <= s_score(3 downto 0);
		end if;
	 else
		s_score <= s_score;
	 end if;
end process;

score <= s_score;

end behavioral;