-----------------------------------------
--BRUDER Thomas
--2023/2024
--Finite state machine (for MUX entity)
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

entity selectEntity is

PORT (
		clk,Reset : in std_logic;
		tokenShip,tokenPointu,tokenPoulp,tokenTir,tokenPlanette: in std_logic; --tokenTir
		selection: out std_logic_vector(2 downto 0)
		);

end selectEntity ;

Architecture Arch_selectEntity of selectEntity  is
	Type state is (Ship,Pointu,Poulp,Tir,Planette); --Tir
	signal etat,etat_f: state;

begin
P1:process(clk,Reset)
	begin
		if(Reset = '0')then
			etat <= Ship;
		elsif(clk'event and clk ='1')then
			etat <= etat_f;
		end if;
end process P1;

P2:process(etat)
	begin
		if(etat = Ship)then
			selection <= "000";
		elsif(etat = Pointu)then
			selection <= "001";
		elsif(etat = Poulp)then
			selection <= "010";
		elsif(etat = Tir)then
			selection <= "011";
		elsif(etat = Planette)then
			selection <= "100";
		else
			selection <= "000";
		end if;
end process P2;

P3:process(etat,etat_f,tokenShip,tokenPointu,tokenPoulp,tokenTir,tokenPlanette)
	begin
		case etat is
			when Ship =>
				if(tokenShip = '0' and tokenPointu = '1' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '0')then 
					etat_f <= Pointu;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '1' and tokenTir = '0' and tokenPlanette = '0')then 
					etat_f <= Poulp;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '1' and tokenPlanette = '0')then 
					etat_f <= Tir;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '1')then 
					etat_f <= Planette;
				elsif(tokenShip = '1' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '0')then 
					etat_f <= etat;
				else
					etat_f <= etat;
				end if;
				
				
			when Pointu =>
				if(tokenShip = '1' and tokenPointu = '0'and tokenPoulp = '0'and tokenTir = '0'and tokenPlanette = '0')then
					etat_f <= Ship;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '1'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Poulp;
				elsif(tokenShip = '0' and tokenPointu = '1' and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= etat;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0'and tokenTir = '1' and tokenPlanette = '0')then -- and tokenTir = '1'
					etat_f <= Tir;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '1')then 
					etat_f <= Planette;
				else
					etat_f <= etat;
				end if;
				
			when Poulp =>
				if(tokenShip = '1' and tokenPointu = '0'and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Ship;
				elsif(tokenShip = '0' and tokenPointu = '1' and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Pointu;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '1'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= etat;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0'and tokenTir = '1' and tokenPlanette = '0')then -- and tokenTir = '1'
					etat_f <= Tir;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '1')then 
					etat_f <= Planette;
				else
					etat_f <= etat;
				end if;
				
			when Tir=>
				if(tokenShip = '1' and tokenPointu = '0'and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Ship;
				elsif(tokenShip = '0' and tokenPointu = '1' and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Pointu;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '1'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Poulp;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0'and tokenTir = '1' and tokenPlanette = '0')then -- and tokenTir = '1'
					etat_f <= etat;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '1')then 
					etat_f <= Planette;
				else
					etat_f <= etat;
				end if;
				
			when Planette=>
				if(tokenShip = '1' and tokenPointu = '0'and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Ship;
				elsif(tokenShip = '0' and tokenPointu = '1' and tokenPoulp = '0'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Pointu;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '1'and tokenTir = '0' and tokenPlanette = '0')then
					etat_f <= Poulp;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0'and tokenTir = '1' and tokenPlanette = '0')then -- and tokenTir = '1'
					etat_f <= etat;
				elsif(tokenShip = '0' and tokenPointu = '0' and tokenPoulp = '0' and tokenTir = '0' and tokenPlanette = '1')then 
					etat_f <= Planette;
				else
					etat_f <= etat;
				end if;
			when others =>
				etat_f<= etat;
			end case;
end process P3;

end Arch_selectEntity;