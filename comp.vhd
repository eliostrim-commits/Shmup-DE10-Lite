-----------------------------------------
--BRUDER Thomas
--2023/2024
--Gestion des sygnaux de sychronisation
---------------------------------------

library ieee;
USE ieee.std_logic_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


Entity comparateur is
	generic(taille : integer;
				AV : std_logic_vector(9 downto 0); --Active video
				FP : std_logic_vector(4 downto 0); --Front porch
				SP : std_logic_vector(6 downto 0); --Sync pulse
				BP : std_logic_vector(5 downto 0));--Back porch
	port(inCmt: IN std_logic_vector(taille-1 downto 0);
			dispEn : out std_logic;
			sigSync : OUT std_logic);
END comparateur;

Architecture cmt of comparateur is
begin
	sigSync<='1' when inCmt <= (AV+FP) or inCmt >= (AV+FP+SP) else '0';
	dispEn<='1' when inCmt<=AV else '0';
END cmt;