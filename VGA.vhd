-----------------------------------------
--BRUDER Thomas
--2023/2024
-- Controlleur VGA
---------------------------------------
library ieee;
USE ieee.std_logic_1164.ALL;
use ieee.numeric_std.all;


Entity VGA is

	port(Rs,clk : in std_logic;
			disp_ena : out std_logic;
			syncH,syncV : out std_logic;
			col,row : out std_logic_vector(9 downto 0)
			);
END VGA;

Architecture Arch_VGA of VGA is
	
	
	constant taille : integer := 10;
	
	Component compteur
		generic (taille : integer;
			 maxCmt : integer);
		PORT (
			RESET, CLOCK, LOAD, UP, E: in std_logic;
			DATA : in std_logic_vector (taille-1 downto 0);
			Q : out std_logic_vector (taille-1 downto 0);
			c0 : out std_logic
	);
	end component;
	
	--Generateur de signaux de synchro
	Component comparateur
			generic(taille : integer;
						AV : std_logic_vector(9 downto 0);
						FP : std_logic_vector(4 downto 0);
						SP : std_logic_vector(6 downto 0);
						BP : std_logic_vector(5 downto 0));
			port(inCmt: IN std_logic_vector(taille-1 downto 0);
					dispEn : out std_logic;
					sigSync : OUT std_logic);
	end component;
	
	signal cmtVToComV,cmtHToComH : std_logic_vector(taille-1 downto 0);
	signal dispEnV,dispEnH : std_logic;
	signal carryOut : std_logic;
	signal outSigH,outSigV : std_logic;
	
	
BEGIN

	disp_ena <= dispEnH and dispEnV;

	cmtH : compteur
	generic map (taille => 10, maxCmt => 795)
	port map(
		RESET=>Rs,
		CLOCK=>clk,
		LOAD=>'0',
		Up=>'1',
		E=>'1',
		DATA=>(others=>'0'),
		Q=>cmtHToComH,
		c0=>carryOut
	);
	
	
	
	compH : comparateur 
	generic map (taille => 10, 
				AV=>std_logic_vector(to_unsigned(640,10)), 
				FP=>std_logic_vector(to_unsigned(14,5)) ,
				SP=>std_logic_vector(to_unsigned(96,7)), 
				BP=>std_logic_vector(to_unsigned(45,6))) --640 16 96 48
	PORT MAP
	(
		inCmt=> cmtHToComH,
		dispEn=>dispEnH,
		sigSync=> outSigH
	
	);

	cmtV : compteur
	generic map (taille => 10, maxCmt => 524)
	port map(
		RESET=>Rs,
		CLOCK=>clk,
		LOAD=>'0',
		Up=>'1',
		E=>carryOut,
		DATA=>(others=>'0'),
		Q=>cmtVToComV
	);
	
	compV : comparateur 
	generic map (taille => 10, 
				AV=> std_logic_vector(to_unsigned(480,10)), 
				FP=>std_logic_vector(to_unsigned(11,5)), 
				SP=> std_logic_vector(to_unsigned(2,7)), 
				BP=>std_logic_vector(to_unsigned(31,6))) --480 11 2 31
	PORT MAP
	(
		inCmt=> cmtVToComV,
		dispEn=>dispEnV,
		sigSync=> outSigV
	
	);
	
	process(clk)
    begin
        if (rising_edge(clk)) then
				col <= cmtHToComH;
				row <= cmtVToComV;
            syncH <= outSigH;
            syncV <= outSigV;
        end if;
    end process;


end Arch_VGA;