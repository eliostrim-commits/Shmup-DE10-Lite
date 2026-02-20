-----------------------------------------
--BRUDER Thomas
--2023/2024
-- TOP level
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

Entity Shmup is

port(Rs,Max10clk    : in std_logic;
		buttonFire    : in std_logic;
		GSENSOR_INT   : in std_logic_vector(2 downto 1);
		GSENSOR_SDO   : in std_logic;
		GSENSOR_CS_N  : out std_logic;
      GSENSOR_SCLK  : out std_logic;
      GSENSOR_SDI   : out std_logic;
		HEX0 			  : out std_logic_vector(6 downto 0);
		HEX4          : out std_logic_vector(6 downto 0);
		HEX5          : out std_logic_vector(6 downto 0);
		Rson 		     : out std_logic;
		R,G,B 	  	  : out std_logic_vector(3 downto 0);
		syncH,syncV   : out std_logic
		);

end Shmup;

Architecture Arch_Shmup of Shmup is

	component score_vie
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
	end component;
	
	--Controleur VGA
	component VGA
			port(Rs,clk : in std_logic;
			syncH,syncV : out std_logic;
			disp_ena    : out std_logic;
			col,row     : out std_logic_vector(9 downto 0)
			);
	end component;
	
	
	--Gestion de l'affichage à l'écran
	Component RGB
		Port (
		  clk,Rs     : in std_logic;
        col        : in STD_LOGIC_VECTOR(9 downto 0);
        row        : in STD_LOGIC_VECTOR(9 downto 0);
		  inRed      : in std_logic_vector(3 downto 0);
		  inGreen    : in std_logic_vector(3 downto 0);
		  inBlue     : in std_logic_vector(3 downto 0);
		  drawPointX : in std_logic_vector(9 downto 0);
		  drawPointY : in std_logic_vector(9 downto 0);
		  sizeX,sizeY : in std_logic_vector(7 downto 0);
		  disp_enab  : in std_logic;
        red        : out STD_LOGIC_VECTOR(3 downto 0);    -- 4-bit color output
        green      : out STD_LOGIC_VECTOR(3 downto 0);  -- 4-bit color output
        blue       : out STD_LOGIC_VECTOR(3 downto 0)   -- 4-bit color output
    );
	 end component;
	
	
	--Diviseur de frequence par deux
	Component divFreq
	port(clk,Rs : in std_logic;
			dClk  : out std_logic);
	end component;
	
	
--------------------------------
--Sprite vaisseau
--------------------------------	
	component ShipRGB
		port(
			clk,Rs          : in std_logic;
			row,col         : in std_logic_vector(9 downto 0);
			leftRight       : in std_logic_vector(1 downto 0);
			upDown          : in std_logic_vector(1 downto 0);
			S : out std_logic_vector(47 downto 0)
		);
	end component;
---------------------------------

---------------------------------
-- Monstre Pointu
---------------------------------
	Component pointuRGB
		port(
			clk,Rs          : in std_logic;
			row,col         : in std_logic_vector(9 downto 0);
			target          : in std_logic_vector(9 downto 0);
			isHit 			 : in std_logic;
			S 					 : out std_logic_vector(47 downto 0)
		);
	end component;
---------------------------------

---------------------------------
--Monstre poulp
---------------------------------
	Component poulpRGB
		port(
			clk,Rs          : in std_logic;
			row,col         : in std_logic_vector(9 downto 0);
			target          : in std_logic_vector(9 downto 0);
			isHit 			 : in std_logic;
			S 					 : out std_logic_vector(47 downto 0)
		);
	end component;
-------------------------------
---------------------------------
-- Decors planette
---------------------------------
	Component planetteRGB
		port(
			clk,Rs          : in std_logic;
			row,col         : in std_logic_vector(9 downto 0);
			S 					 : out std_logic_vector(47 downto 0)
		);
	end component;
---------------------------------

-------------------------------
--Tir
-------------------------------
	Component tirRGB
	port(
		clk,Rs          : in std_logic;
		fire            : in std_logic;
		row,col         : in std_logic_vector(9 downto 0);
		targetX,targetY : in std_logic_vector(9 downto 0);
		S 					 : out std_logic_vector(47 downto 0);
		outMove         : out std_logic
	);
	end component;
-------------------------------

--
--
--
	Component SORTIE_aleat
		 Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           aleat_output : out STD_LOGIC_VECTOR(9 downto 0)
         );
	
	end component;


----------------------------
--Distribution de l'affichage à l'écran
----------------------------
	Component selectSprite
	port(
	
		clk,Rs        : in std_logic;
		inPosX,inPosY : in std_logic_vector(9 downto 0); 
		In0,In1,In2,In3,In4 : in std_logic_vector(47 downto 0);
		tirMove       : in std_logic;
		R,G,B         : out std_logic_vector(3 downto 0);
		posX,posY     : out std_logic_vector(9 downto 0);
		sizeX : out std_logic_vector(7 downto 0);
		sizeY : out std_logic_vector(7 downto 0)
	);
	end component;
	
---------------------------------------------------
--Utilisation de l'acceleromètre pour contrôler le  joueur
---------------------------------------------------	
	
	component playerControl
	port(
		  CLK            :  in std_logic;
        ---------------------------------------------------------------
        nRst           :  in std_logic;
        ---------------------------------------------------------------
        GSENSOR_INT    :  in std_logic_vector(2 downto 1);
		  GSENSOR_SDO    :  in std_logic;
		  GSENSOR_CS_N   : out std_logic;
        GSENSOR_SCLK   : out std_logic;
        GSENSOR_SDI    : out std_logic;
		  
		  upDown         : out std_logic_vector(1 downto 0);
		  leftRight      : out std_logic_vector(1 downto 0)
        ---------------------------------------------------------------
    );
	end component;
	
----------------------------
	signal demiClk : std_logic;												--/2 max10 clk
	--============
	signal sigShip : std_logic_vector(47 downto 0);
	signal sigPointu : std_logic_vector(47 downto 0);
	signal sigPoulp : std_logic_vector(47 downto 0);
	signal sigTir : std_logic_vector(47 downto 0);
	signal sigPlanette : std_logic_vector(47 downto 0);
	--============
	signal spriteSizeX : std_logic_vector(7 downto 0);
	signal spriteSizeY : std_logic_vector(7 downto 0);
	
	--Sortie de la selection d'entitee à afficher
	signal muxR,muxG,muxB : std_logic_vector(3 downto 0);
	signal muxX,muxY : std_logic_vector(9 downto 0);
	--Element de comparaison pour laffichage de la bonne entitee
	signal sigCol,sigRow : std_logic_vector(9 downto 0);
	signal disp_ena : std_logic; 											--display enable
	signal sigMove : std_logic;											--1 = tir en mouvement 0 = a fini son trajet
	--direction prise par le joueur
	signal sigUpDown : std_logic_vector(1 downto 0);
	signal sigLeftRight : std_logic_vector(1 downto 0);
	
	
	signal sigRetour_poulp, sigRetour_pointu : std_logic;
	
	signal sigAleat : std_logic_vector(9 downto 0);
	
begin
--------------------------------------------------------------

 --Port ( clk : in STD_LOGIC;
  --         reset : in STD_LOGIC;
   --        aleat_output : out STD_LOGIC_VECTOR(9 downto 0)
    --     );
	 
	aleatGen : SORTIE_aleat
	port map(
		clk => Max10clk,
		reset =>Rs,
		aleat_output => sigAleat
	);
	

	sc : score_vie
	port map(
		reset=>Rs,
		clk=>demiClk,
		posXTir=>sigTir(21 downto 12),
		posYTir=>sigTir(31 downto 22),
		
		posXShip=>sigShip(21 downto 12),
		posYShip=>sigShip(31 downto 22),
		
		posXPoulp=>sigPoulp(21 downto 12),
		posYPoulp=>sigPoulp(31 downto 22),
		
		posXPointu=>sigPointu(21 downto 12),
		posYPointu=>sigPointu(31 downto 22),
		--score=>,
		--vie=>,
		retour_poulp=>sigRetour_poulp,
		retour_pointu=>sigRetour_pointu,
		
		HEX0=>HEX0,
		HEX4=>HEX4,
		HEX5=>HEX5
	);

	pC:playerControl
	port map(
		CLK=>Max10clk,
		nRst =>Rs,
		GSENSOR_INT =>GSENSOR_INT,
		GSENSOR_SDO =>GSENSOR_SDO,  
		GSENSOR_CS_N =>GSENSOR_CS_N,
      GSENSOR_SCLK =>GSENSOR_SCLK,
      GSENSOR_SDI =>GSENSOR_SDI,
		
		upDown => sigUpDown,
		leftRight => sigLeftRight
	);
--===========================================================
	choixSprite : selectSprite
	port map(
		clk => demiClk,
		Rs=> Rs,
		
		inPosX =>sigCol,
		inPosY =>sigRow,
		
		In0 => sigShip,
		In1 => sigPointu,
		In2 => sigPoulp,
		In3 => sigTir,
		In4 => sigPlanette,
		
		tirMove=> sigMove,
		
		R => muxR,
		G => muxG,
		B => muxB,
		posX => muxX,
		posY => muxY,
		sizeX => spriteSizeX,
		sizeY => spriteSizeY
	
	);

--=============================================================
	spritePlanette : planetteRGB
	port map(
		clk=> demiClk,
		Rs=> Rs,
		row=>sigRow,
		col=>sigCol,
		S => sigPlanette
	);
	
	spritePointu : pointuRGB
	port map(
		clk=> demiClk,
		Rs=> Rs,
		row=>sigRow,
		col=>sigCol,
		isHit=>sigRetour_pointu,
		target => sigAleat,--sigShip(31 downto 22),
		S => sigPointu
	);
--------------------------------------------------------------
	spritePoulp : poulpRGB
	port map(
		clk=> demiClk,
		Rs=> Rs,
		row=>sigRow,
		col=>sigCol,
		isHit=>sigRetour_poulp,
		target => sigShip(31 downto 22),
		S => sigPoulp
	);
--------------------------------------------------------------

	spriteShip: ShipRGB
	port map(
		clk=>demiClk,
		Rs => Rs,
		row=>sigRow,
		col=>sigCol,
		upDown=>sigUpDown,
		leftRight=>sigLeftRight,
		S => sigShip
	);
--------------------------------------------------------------
	spriteTir: tirRGB
	port map(
		clk=>demiClk,
		Rs=>Rs,
		fire=> buttonFire,
		row=>sigRow,
		col=>sigCol,
		targetX => sigShip(21 downto 12),
		targetY => sigShip(31 downto 22),
		S=> sigTir, 
		outMove=> sigMove
	);
--============================================================
	df : divFreq
	port map(
		clk=>Max10clk,
		Rs=> Rs,
		dClk=> demiClk
	);
--------------------------------------------------------------
	VGAcontroller : VGA
	port map(
		Rs=>Rs,
		clk=>demiClk,
		disp_ena => disp_ena,
		syncH=>SyncH,
		syncV=>SyncV,
		col=>sigCol,
		row=>sigRow
		);
--------------------------------------------------------------		
	color : RGB
	PORT MAP
	(
		clk=>demiClk,
		Rs=>Rs,
		col=>sigCol,
		row=>sigRow,
		drawPointX=>muxX,
		drawPointY=>muxY,
		sizeX => spriteSizeX,
		sizeY => spriteSizeY,
		inRed=>muxR,
		inGreen=>muxG,
		inBlue=>muxB,
		disp_enab=>disp_ena,
		red=>R,
		green=>G,
		blue=>B
	);
	
	Rson <= Rs;

end Arch_Shmup;