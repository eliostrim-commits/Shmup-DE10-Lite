-----------------------------------------
--BRUDER Thomas
--2023/2024
-- Compteur et decompteur pour patern
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

entity compteur is
generic (taille : integer;
			 maxCmt : integer);
PORT (
	RESET, CLOCK, LOAD, UP, E: in std_logic;
	DATA : in std_logic_vector (taille-1 downto 0);
	Q : out std_logic_vector (taille-1 downto 0);
	c0 : out std_logic
	);
end compteur ;


Architecture DESCRIPTION of compteur  is
signal CMP: std_logic_vector (taille-1 downto 0);
begin
	process (RESET,CLOCK)
		begin
		if RESET ='0' then
			CMP <= (others => '0'); -- Remise à zero asynchrone du compteur
		elsif (CLOCK ='1' and CLOCK'event) then
			if (E = '1') then
				if (LOAD ='1') then
					CMP <= DATA; -- Préchargement synchrone
				else
					if (UP ='1') then
						if(CMP = maxCmt-1)then
							CMP <= (others => '0');
						else
							CMP <= CMP + 1 ; -- Incrémentation synchrone
						end if;
					else
					if(CMP = 0)then
							CMP <= std_logic_vector(to_unsigned(maxCmt-1,10));
						else
							cmp <= cmp - 1; -- décrémentation 
						end if;
					end if;
				end if;
			end if;
		end if;
	end process;
	c0<='1' when CMP = maxCmt-1 else '0';
	Q <= CMP;
end DESCRIPTION;