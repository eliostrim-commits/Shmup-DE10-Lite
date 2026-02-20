-----------------------------------------
--BRUDER Thomas
--2023/2024
--Score & life player(Work In Progress)
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

entity score_vie is
PORT (
   reset,clk : in std_logic;
   posXTir, posYTir : in std_logic_vector (9 downto 0);
   posXShip, posYShip : in std_logic_vector (9 downto 0);
   posXPoulp, posYPoulp : in std_logic_vector (9 downto 0);
   posXPointu, posYPointu : in std_logic_vector (9 downto 0);
	
	score : out std_logic_vector (7 downto 0);
	vie : out std_logic_vector (3 downto 0);
	retour_poulp, retour_pointu : out std_logic; --les variables qui permette de ramener les monstres a leur position de début 
	                                             --lorsqu'ils sont touch0és
	
	HEX0 : out std_logic_vector(6 downto 0);
	HEX4 : out std_logic_vector(6 downto 0);    
	HEX5 : out std_logic_vector(6 downto 0)

	);
end score_vie ;

architecture comportemental of score_vie  is

signal s_score: std_logic_vector (7 downto 0);
signal s_vie: std_logic_vector (3 downto 0);

component score_vieShip
PORT (
	reset,clk : in std_logic;
	posXShip,posYShip : in std_logic_vector(9 downto 0);
	posXPointu,posYPointu : in std_logic_vector(9 downto 0);
	posXPoulp,posYPoulp : in std_logic_vector(9 downto 0);
	vie : out std_logic_vector(3 downto 0);
	retour_poulp,retour_pointu : out std_logic
);

end component;

component score_vieMonster

PORT (
	reset,clk : in std_logic;
	posXTir,posYTir : in std_logic_vector(9 downto 0);
	posXPointu,posYPointu : in std_logic_vector(9 downto 0);
	posXPoulp,posYPoulp : in std_logic_vector(9 downto 0);
	score : out std_logic_vector(7 downto 0);
	retour_poulp,retour_pointu : out std_logic
);

end component;

component decodeur_7seg
    port ( input  : in  std_logic_vector(3 downto 0); 
	        output : out std_logic_vector(6 downto 0) );
end component;

signal sigRet_poulp1,sigRet_poulp2 : std_logic;
signal sigRet_pointu1,sigRet_pointu2 : std_logic;

signal sigVie : std_logic_vector(3 downto 0);
signal sigScore : std_logic_vector(7 downto 0);

begin

	svS : score_vieShip
	port map(
		reset=>reset,
		clk=>clk,
		posXShip=>posXShip,
		posYShip=>posYShip,
		
		
		posXPointu=>posXPointu,
		posYPointu=>posYpointu,
		
		posXPoulp=>posXPoulp,
		posYPoulp=>posYPoulp,
		
		vie => sigVie,
		retour_poulp=>sigRet_poulp1,
		retour_pointu=>sigRet_pointu1
	
	);
	
	svM : score_vieMonster
	port map(
		reset  =>reset,
		clk=>clk,
		
		posXTir=>posXTir,
		posYTir=>posYTir,
		
		posXPointu=>posXPointu,
		posYPointu=>posYpointu,
		
		posXPoulp=>posXPoulp,
		posYPoulp=>posYPoulp,
		
		score => sigScore,
		
		retour_poulp=>sigRet_poulp2,
		retour_pointu=>sigRet_pointu2
	
	);
	
vie <= sigVie;
score <= sigScore;

retour_poulp <= sigRet_poulp1 or sigRet_poulp2;
retour_pointu <= sigRet_pointu1 or sigRet_pointu2;

-- les 4 premiers bit du score sont afffiché sur l'afficheur 1 et les 4 suivant sur l'afficheur 2

afficheur0: decodeur_7seg port map 
				( 
					input=>sigVie, 
					output=>HEX0
				);
afficheur4: decodeur_7seg port map ( 
					input=> sigScore(3 downto 0), 
					output=>HEX4
				);
				
afficheur5: decodeur_7seg port map ( 
					input => sigScore(7 downto 4), 
					output => HEX5	
				);
	

end comportemental;