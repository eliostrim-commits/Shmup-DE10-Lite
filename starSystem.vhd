-----------------------------------------
--BRUDER Thomas
--2023/2024
--Star managing
---------------------------------------
Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;


entity starSystem is

port(
		clk,Rs : in std_logic;
		StL1x,StL2x,StL3x,StL4x,StL5x : out std_logic_vector(9 downto 0);
		StR1x,StR2x,StR3x,StR4x,StR5x : out std_logic_vector(9 downto 0)
		);
end starSystem;

Architecture rtl of starSystem is



	component compteur
		generic (taille : integer := 10;
					maxCmt : integer := 640);
		PORT (
				RESET, CLOCK, LOAD, UP, E: in std_logic;
				DATA : in std_logic_vector (taille-1 downto 0);
				Q : out std_logic_vector (taille-1 downto 0);
				c0 : out std_logic
		);
	end component;

	component Fdivider
		generic(taille : integer);
		port(Rs,clk: IN std_logic;
			speed : in std_logic_vector(taille-1 downto 0);
			trigControl : Out std_logic);
	end component;
	
	signal sigLENT,sigRAPID : std_logic;
	
	signal sigLoad,EnCmt : std_logic;
	Type state is(init,waiting, LoadR,LoadL, finish);
	signal etat: state;
	signal retard : std_logic_vector(9 downto 0);
	
begin

	cmtRetard : compteur
	port map(RESET=>Rs,CLOCK=>clk,LOAD=>'0',UP =>'1',E=>EnCmt,DATA=>(others=>'0'),Q => retard
			--c0=>sigStarL
		);

	process(clk,Rs)
	begin
		if(Rs = '0')then
			etat <= init;
		elsif(rising_edge(clk))then
		case etat is
			when init => sigLOAD <= '1'; EnCmt <= '1';
					etat <= waiting;
			when waiting=> sigLOAD <= '0'; EnCmt <= '1';
				if(retard >= 500)then
					etat <= LoadR;
				else
					etat <= etat;
				end if;
			
			when LoadR => sigLOAD <= '1'; EnCmt <= '0';
				if(sigRAPID = '1')then
					etat <= LoadL;
				else
					etat <= etat;
				end if;
				
			when LoadL => sigLOAD <= '1'; EnCmt <= '0';
				if(sigLENT = '1')then
					etat <= finish;
				else
					etat <= etat;
				end if;
				
			when finish => sigLOAD <= '0'; EnCmt <= '0';
					etat <= etat;
			when others=>
				etat <= init;
		end case;
		end if;
	end process;

	fDL : Fdivider
	generic map(taille => 20)
	port map (
		Rs=>Rs,
		clk=>clk,
		speed => "01000000000000000000",
		trigControl => sigLENT
	);
	
	fDR : Fdivider
	generic map(taille => 20)
	port map (
		Rs=>Rs,
		clk=>clk,
		speed => "00100000000000000000",
		trigControl => sigRAPID
	);
	--std_logic_vector(to_unsigned(10,10));
	st1L : compteur
	port map(RESET=>Rs,CLOCK=>sigLENT,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(10,10)),Q=>StL1x
			--c0=>sigStarL
		);
	st2L : compteur
	port map(RESET=>Rs,CLOCK=>sigLENT,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(138,10)),Q=>StL2x
			--c0=>sigStarL
		);
	st3L : compteur
	port map(RESET=>Rs,CLOCK=>sigLENT,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(266,10)),Q=>StL3x
			--c0=>sigStarL
		);
	st4L : compteur
	port map(RESET=>Rs,CLOCK=>sigLENT,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(394,10)),Q=>StL4x
			--c0=>sigStarL
		);
	st5L : compteur
	port map(RESET=>Rs,CLOCK=>sigLENT,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(522,10)),Q=>StL5x
			--c0=>sigStarL
		);
----------------------------------------------------------------------------------------------------------
	st1R : compteur
	port map(RESET=>Rs,CLOCK=>sigRAPID,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(153,10)),Q=>StR1x
			--c0=>sigStarR
		);
	st2R : compteur
	port map(RESET=>Rs,CLOCK=>sigRAPID,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(281,10)),Q=>StR2x
			--c0=>sigStarR
		);
	st3R : compteur
	port map(RESET=>Rs,CLOCK=>sigRAPID,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(409,10)),Q=>StR3x
			--c0=>sigStarR
		);
	st4R : compteur
	port map(RESET=>Rs,CLOCK=>sigRAPID,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(537,10)),Q=>StR4x
			--c0=>sigStarR
		);
	st5R : compteur
	port map(RESET=>Rs,CLOCK=>sigRAPID,LOAD=>sigLOAD,UP =>'0',E=>'1',DATA=>std_logic_vector(to_unsigned(640,10)),Q=>StR5x
			--c0=>sigStarR
		);

end rtl;