-----------------------------------------
--BRUDER Thomas
--2023/2024
--Permet de d'afficher les bonnes couleurs aux bon endroit en fonction de la selection
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;


Entity selectSprite is
	port(
	
		clk,Rs : in std_logic;
		inPosX,inPosY : in std_logic_vector(9 downto 0); 
		In0,In1,In2,In3,In4 : in std_logic_vector(47 downto 0);
		tirMove : in std_logic;
		R,G,B : out std_logic_vector(3 downto 0);
		posX,posY : out std_logic_vector(9 downto 0);
		sizeX : out std_logic_vector(7 downto 0);
		sizeY : out std_logic_vector(7 downto 0)
	);


end selectSprite;

Architecture Arch_SelectSprite of selectSprite is
	signal R0,G0,B0 : std_logic_vector(3 downto 0);
	signal posX0, posY0 : std_logic_vector(9 downto 0);
	signal sizeX0 : std_logic_vector(7 downto 0);
	signal sizeY0 : std_logic_vector(7 downto 0);
	
	signal R1,G1,B1 : std_logic_vector(3 downto 0);
	signal posX1, posY1 : std_logic_vector(9 downto 0);
	signal sizeX1 : std_logic_vector(7 downto 0);
	signal sizeY1 : std_logic_vector(7 downto 0);
	
	signal R2,G2,B2 : std_logic_vector(3 downto 0);
	signal posX2, posY2 : std_logic_vector(9 downto 0);
	signal sizeX2 : std_logic_vector(7 downto 0);
	signal sizeY2 : std_logic_vector(7 downto 0);
	
	signal R3,G3,B3 : std_logic_vector(3 downto 0);
	signal posX3, posY3 : std_logic_vector(9 downto 0);
	signal sizeX3 : std_logic_vector(7 downto 0);
	signal sizeY3 : std_logic_vector(7 downto 0);
	
	signal R4,G4,B4 : std_logic_vector(3 downto 0);
	signal posX4, posY4 : std_logic_vector(9 downto 0);
	signal sizeX4 : std_logic_vector(7 downto 0);
	signal sizeY4 : std_logic_vector(7 downto 0);

	Component buildToken
		port(posX, posX0,posX1,posX2,posX3,posX4 : in std_logic_vector(9 downto 0);
				posY, posY0,posY1,posY2,posY3,posY4 : in std_logic_vector(9 downto 0);
				isMove : in std_logic;
				tokenShip,tokenPointu,tokenPoulp,tokenTir,tokenPlanette : out std_logic --tokenTir------
	);
	end component;
	
	Component selectEntity
		PORT (
			clk,Reset : in std_logic;
			tokenShip,tokenPointu,tokenPoulp,tokenTir,tokenPlanette: in std_logic; --tokenTir
			selection: out std_logic_vector(2 downto 0)
		);

	
	end component;

	signal sigSelect : std_logic_vector(2 downto 0);
	signal sigTokenShip,sigTokenPointu,sigTokenPoulp ,sigTokenTir, sigTokenPlanette: std_logic; --sigtokenTir

begin

R0<=In0(3 downto 0);
G0<=In0(7 downto 4);
B0<=In0(11 downto 8);
posX0<=In0(21 downto 12);
posY0<=In0(31 downto 22);
sizeX0<=In0(39 downto 32);
sizeY0<=In0(47 downto 40);

R1<=In1(3 downto 0);
G1<=In1(7 downto 4);
B1<=In1(11 downto 8);
posX1<=In1(21 downto 12);
posY1<=In1(31 downto 22);
sizeX1<=In1(39 downto 32);
sizeY1<=In1(47 downto 40);

R2<=In2(3 downto 0);
G2<=In2(7 downto 4);
B2<=In2(11 downto 8);
posX2<=In2(21 downto 12);
posY2<=In2(31 downto 22);
sizeX2<=In2(39 downto 32);
sizeY2<=In2(47 downto 40);

R3<=In3(3 downto 0);
G3<=In3(7 downto 4);
B3<=In3(11 downto 8);
posX3<=In3(21 downto 12);
posY3<=In3(31 downto 22);
sizeX3<=In3(39 downto 32);
sizeY3<=In3(47 downto 40);

R4<=In4(3 downto 0);
G4<=In4(7 downto 4);
B4<=In4(11 downto 8);
posX4<=In4(21 downto 12);
posY4<=In4(31 downto 22);
sizeX4<=In4(39 downto 32);
sizeY4<=In4(47 downto 40);

bt : buildToken
	port map(
		posX=>inPosX,
		posX0=>posX0,
		posX1=>posX1,
		posX2=>posX2,
		posX3=>posX3,
		posX4=>posX4,
		
		posY=>inPosY,
		posY0=>posY0,
		posY1=>posY1,
	   posY2=>posY2,
		posY3=>posY3,
		posY4=>posY4,
		
		isMove => tirMove,
		
		tokenShip=>sigTokenShip, 
		tokenPointu=>sigTokenPointu,
		tokenTir=>sigTokenTir,
		tokenPoulp=>sigTokenPoulp,
		tokenPlanette=>sigTokenPlanette
		
	);

makeSelect : selectEntity
	port map(
		clk=>clk,
		Reset=>Rs,
		tokenShip=>sigTokenShip,
		tokenPointu=>sigTokenPointu,
		tokenPoulp=>sigTokenPoulp,
		tokenTir=>sigTokenTir,
		tokenPlanette=>sigTokenPlanette,
		
		selection=> sigSelect
	);

	process(clk,Rs)
	begin
	if(Rs = '0')then
			R <= (others=>'0');
			G <= (others=>'0');
			B <= (others=>'0');
			posX <= (others=>'0');
			posY <= (others=>'0');
			sizeX <= (others=>'0');
			sizeY <= (others=>'0');
	
	elsif(rising_edge(clk) and Rs = '1')then
		if(sigSelect = "000")then
			R <= R0;
			G <= G0;
			B <= B0;
			posX <= posX0;
			posY <= posY0;
			sizeX <= sizeX0;
			sizeY <= sizeY0;
			
		elsif(sigSelect = "001")then
			R <= R1;
			G <= G1;
			B <= B1;
			posX <= posX1;
			posY <= posY1;
			sizeX <= sizeX1;
			sizeY <= sizeY1;
			
			
		elsif(sigSelect = "010")then
			R <= R2; 
			G <= G2; 
			B <= B2; 
			posX <= posX2;
			posY <= posY2;
			sizeX <= sizeX2;
			sizeY <= sizeY2;
			
		elsif(sigSelect = "011")then
			R <= R3; 
			G <= G3; 
			B <= B3; 
			posX <= posX3;
			posY <= posY3;
			sizeX <= sizeX3;
			sizeY <= sizeY3;
		elsif(sigSelect = "100")then
			R <= R4; 
			G <= G4; 
			B <= B4; 
			posX <= posX4;
			posY <= posY4;
			sizeX <= sizeX4;
			sizeY <= sizeY4;
			
			
		else
			R <= (others=>'0');
			G <= (others=>'0');
			B <= (others=>'0');
			posX <= (others=>'0');
			posY <= (others=>'0');
			sizeX <= (others=>'0');
			sizeY <= (others=>'0');
		end if;
	end if;
end process;

end Arch_SelectSprite;
