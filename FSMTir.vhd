-----------------------------------------
--BRUDER Thomas
--2023/2024
--Finite state machine pour le tir
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

entity FSMTir is

PORT (
		clk,Rs : in std_logic;
		Btn,EOS : in std_logic;
		Move : out std_logic
		);

end FSMTir;

Architecture Arch_FSMTir of FSMTir is
Type state is (ATT,Moving);
signal etat,etat_f: state;

begin

P1 : process(clk, Rs)
begin
	if(Rs = '0')then
		etat<=ATT;
	elsif(rising_edge(clk) and Rs = '1')then
		etat <= etat_f;
	end if;
end process P1;

P2 : process(etat)
begin
	if(etat = ATT)then
		Move <= '0';
	elsif(etat = Moving)then
		Move <= '1';
	else
		Move <= '0';
	end if;

end process P2;

P3 : process(etat,etat_f,Btn,EOS)
begin
	case etat is
		when ATT =>
			if(Btn = '0')then
				etat_f <= Moving;
			elsif(Btn = '1')then
				etat_f <= etat;
			else
				etat_f <= etat;
			end if;
		when Moving =>
			if(EOS = '0')then
				etat_f <= etat;
			elsif(EOS = '1')then
				etat_f <= ATT;
			else
				etat_f <= etat;
			end if;
		when others =>
			etat_f<= ATT;
	end case;
end process P3;

end Arch_FSMTir;