-----------------------------------------
--BRUDER Thomas
--2023/2024
--FSM triangle patern
---------------------------------------
library ieee;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use ieee.numeric_std.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

Entity  trianglePatern is
		port(Rs,clk : in std_logic;
			isHit : in std_logic;
			target : in std_logic_vector(9 downto 0);
			posX,posY : out std_logic_vector(9 downto 0));

end entity;


Architecture Arch_trianglePatern of trianglePatern is
	
	component compteur
		generic (taille : integer;
					maxCmt : integer);
		port(
			RESET, CLOCK, LOAD, UP, E: in std_logic;
			DATA : in std_logic_vector (taille-1 downto 0);
			Q : out std_logic_vector (taille-1 downto 0);
			c0 : out std_logic);
	end component;
	
	
	signal sigPosX, sigPosY : std_logic_vector(9 downto 0);
	signal sigUp : std_logic;
	signal addy : std_logic_vector(9 downto 0);
	
	Type state is(Up,Down);
	signal etat: state;
	
begin
	
	decCMT : compteur
	generic map(taille => 10, maxCmt => 640)
	port map(
		RESET=>Rs,
		CLOCK=>clk,
		LOAD=>isHit,
		UP=>'0',
		E=>'1',
		DATA=>std_logic_vector(to_unsigned(640,10)),
		Q=>sigPosX
	);
		
	upDown : compteur
	generic map(taille => 10, maxCmt => 480)
	port map(
		RESET=>Rs,
		CLOCK=>clk,
		LOAD => '0',
		UP=>sigUp,
		E=>'1',
		DATA=>"0000101000",
		Q=> addY
	);
	--sigUpTmp <= sigUp;
	
	
	process(clk,Rs)
	begin
		if(Rs = '0')then
			etat <= Up;
		elsif(rising_edge(clk))then
		case etat is

			when Up => sigUp<='1';
				if(addY >= target+75 or addy>379)then
					etat <= Down;
				else
					etat <= etat;
				end if;
			
			when Down => sigUp <= '0';
				if(addY <= target-75 or addy < 101)then
					etat <= Up;
				else
					etat <= etat;
				end if;
				
			when others=>
				etat <= Up;
		end case;
		end if;
	end process;
	sigPosY <= addY; ---------------- cette ligne est à changer
	--###################################################
	
	process(clk,Rs)
	begin
		if(Rs = '0')then
			posY <= std_logic_vector(to_unsigned(240,10));
		elsif(rising_edge(clk))then
			posX <= sigPosX;
			posY <= sigPosY;
		end if;
	
	end process;

end Arch_trianglePatern;