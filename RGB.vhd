-----------------------------------------
--BRUDER Thomas
--2023/2024
--Color attributing
---------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use ieee.numeric_std.all;

entity RGB is
    Port (
        -- VGA-related signals
		  clk,Rs : in std_logic;
        col : in STD_LOGIC_VECTOR(9 downto 0);
        row : in STD_LOGIC_VECTOR(9 downto 0);
		  inRed : in std_logic_vector(3 downto 0);
		  inGreen : in std_logic_vector(3 downto 0);
		  inBlue : in std_logic_vector(3 downto 0);
		  drawPointX : in std_logic_vector(9 downto 0);
		  drawPointY : in std_logic_vector(9 downto 0);
		  sizeX,sizeY : in std_logic_vector(7 downto 0);
		  disp_enab : in std_logic;
        red : out STD_LOGIC_VECTOR(3 downto 0);    -- 4-bit color output
        green : out STD_LOGIC_VECTOR(3 downto 0);  -- 4-bit color output
        blue : out STD_LOGIC_VECTOR(3 downto 0)   -- 4-bit color output
    );
end RGB;

architecture Arch_RGB of RGB is

	
	component starSystem
	port(
		clk,Rs : in std_logic;
		StL1x,StL2x,StL3x,StL4x,StL5x : out std_logic_vector(9 downto 0);
		StR1x,StR2x,StR3x,StR4x,StR5x : out std_logic_vector(9 downto 0)
		);
	end component;



signal StR1x,StR2x,StR3x,StR4x,StR5x : std_logic_vector(9 downto 0); -- STar rapid X x
signal StL1x,StL2x,StL3x,StL4x,StL5x : std_logic_vector(9 downto 0); -- STar lent X x


begin

	st1 : starSystem
	port map (
		clk=>clk,
		Rs => Rs,
		StR1x => StR1x,
		StR2x => StR2x,
		StR3x => StR3x,
		StR4x => StR4x,
		StR5x => StR5x,
		
		StL1x => StL1x,
		StL2x => StL2x,
		StL3x => StL3x,
		StL4x => StL4x,
		StL5x => StL5x
	);
	
	process(clk,Rs)
	begin
	if(Rs = '0')then
		red <= "0000";
		green <= "0000";
		blue <= "0000";
	elsif(rising_edge(clk) and Rs = '1')then
		if((row > drawPointY and row <= drawPointY+sizeY) and 
		   (col > drawPointX and col <= drawPointX+sizeX) and 
			 disp_enab = '1' and (row> 100 or row < 380))then
			red <= inRed;
			green <= inGreen;
			blue <= inBlue;
		elsif((col = StR1x and row = 240) or 
				(col = StR2x and row = 120) or 
				(col = StR3x and row = 360) or 
				(col = StR4x and row = 160) or 
				(col = StR5x and row = 270) or 
				(col = StL1x and row = 300) or 
				(col = StL2x and row = 220) or 
				(col = StL3x and row = 350) or
				(col = StL4x and row = 110) or
				(col = StL5x and row = 140))then
			red <= "1111";
			green <= "1111";
			blue <= "1111";
		elsif(disp_enab = '0' or (row< 100 or row > 380))then
			red <= "0000";
			green <= "0000";
			blue <= "0000";
		elsif(row= 100 or row = 380)then
			red <= "0111";
			green <= "0111";
			blue <= "0111";
		else
			red <= "0000";
			green <= "0000";
			blue <= "0010";			
		end if;
	end if;
	end process;
end Arch_RGB;