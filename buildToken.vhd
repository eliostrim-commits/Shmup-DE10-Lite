-----------------------------------------
--BRUDER Thomas
--2023/2024
-- Permet de donner l'autorisation d'affichage au bon element
---------------------------------------

Library ieee;
Use ieee.std_logic_1164.all;
Use ieee.numeric_std.all;
Use ieee.std_logic_unsigned.all;

Entity buildToken is
	port(posX, posX0,posX1,posX2,posX3,posX4 : in std_logic_vector(9 downto 0);
			posY, posY0,posY1,posY2,posY3,posY4 : in std_logic_vector(9 downto 0);
			isMove : in std_logic;
			tokenShip,tokenPointu,tokenPoulp,tokenTir,tokenPlanette : out std_logic --tokenTir------
	);

end buildToken;

Architecture Arch_buildToken of buildToken is
begin

	tokenShip  <='1' when ((posX >= posX0 and posX <= posX0+16) and (posY >= posY0 and posY <= posY0+16)) else '0';
	tokenPointu<='1' when ((posX >= posX1 and posX <= posX1+16) and (posY >= posY1 and posY <= posY1+16)) else '0';
	tokenPoulp <='1' when ((posX >= posX2 and posX <= posX2+16) and (posY >= posY2 and posY <= posY2+16)) else '0';
	tokenTir   <='1' when ((posX >= posX3 and posX <= posX3+16) and (posY >= posY3 and posY <= posY3+16) and isMove = '1') else '0';
	tokenPlanette<='1' when ((posX >= posX4 and posX <= posX4+32) and (posY >= posY4 and posY <= posY4+32)) else '0';

end Arch_buildToken;