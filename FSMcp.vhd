-----------------------------------------
--BRUDER Thomas
--2023/2024
--Finite state machine for controling player
---------------------------------------
Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

entity FSMcp is -- control player

PORT (
	clk, Rs : in std_logic;
	upDown : in std_logic_vector(1 downto 0);
	En,UpCmt,init : out std_logic
);

end FSMcp;


Architecture Arch_FSMcp of FSMcp  is

	type state is (Up,Stop,Down,INI);
	signal etat,etat_f : state;
begin
	
	P1 : process(clk,Rs)
	begin
		if(Rs = '0')then
			etat<= INI;
		elsif(rising_edge(clk) and Rs = '1')then
			etat <= etat_f;
		end if;
	
	end process P1;
	
	P2 : process(etat)
	begin
		if(etat = Up)then
			En <= '1';
			UpCmt <= '0' ; --0 le compteur augmente donc ça dessend sur l'ecran
			init <= '0';
		elsif(etat = Stop)then
			En <= '0';
			UpCmt <= '0' ;
			init <= '0';
		elsif(etat = Down)then
			En <= '1';
			UpCmt <= '1'; --1 le compteur decremente donc ça monte sur l'ecran
			init <= '0';
		elsif(etat = INI)then
			En <= '1';
			UpCmt <= '0';
			init <= '1';
		else
			En <= '1';
			UpCmt <= '0';
			init <= '1';
		end if;
	end process P2;
	
	P3 : process(etat,etat_f,Rs,upDown)
	begin
		case etat is
			when Up=>
				if(upDown = "01")then
					etat_f <= etat;
				elsif(upDown = "00")then
					etat_f <= Stop;
				elsif(upDown = "10")then
					etat_f <= Down;
				elsif(Rs = '0')then
					etat_f <= INI;
				else
					etat_f <= etat;
				end if;
				
			when Stop=>
				if(upDown = "01")then
					etat_f <= Up;
				elsif(upDown = "00")then
					etat_f <= etat;
				elsif(upDown = "10")then
					etat_f <= Down;
				elsif(Rs = '0')then
					etat_f <= INI;
				else
					etat_f <= etat;
				end if;
				
			when Down=>
				if(upDown = "01")then
					etat_f <= Up;
				elsif(upDown = "00")then
					etat_f <= Stop;
				elsif(upDown = "10")then
					etat_f <= etat;
				elsif(Rs = '0')then
					etat_f <= INI;
				else
					etat_f <= etat;
				end if;
				
			when INI=>
				etat_f <= Stop;
				--if(upDown = "01")then
				--	etat_f <= Up;
				--elsif(upDown = "00")then
					
				--elsif(upDown = "10")then
				--	etat_f <= Down;
				--elsif(Rs = '0')then
				--	etat_f <= etat;
				--else
				--	etat_f <= etat;
				--end if;	
			when others =>
				etat_f<= etat;
			end case;
			
	end process P3;
end Arch_FSMcp;