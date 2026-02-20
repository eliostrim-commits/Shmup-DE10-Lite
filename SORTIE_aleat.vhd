-----------------------------------------
--BRUDER Thomas
--2023/2024
--Mob randomizer
---------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity SORTIE_aleat is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           aleat_output : out STD_LOGIC_VECTOR(9 downto 0)
         );
end SORTIE_aleat;

architecture Behavioral of SORTIE_aleat is
    signal shift_register : STD_LOGIC_VECTOR(7 downto 0) := "10011010";
	 signal shift_reg_sig: std_logic;
	 signal shift_60: std_logic;
begin
    process(clk, reset)
    begin
        if reset = '0' then
            shift_register(6 downto 0) <= "1111001";
				
        elsif rising_edge(clk) then
            
            
            -- Shift to the right
            shift_register(6 downto 0) <= shift_register(7 downto 1);
				shift_register(7) <= shift_register(4) xor shift_register(3) xor shift_register(2) xor shift_register(0);
				
			   
		
        end if;
		  
    end process;
	 
	 -- Feedback XOR
--	 shift_60 <= shift_register(6) xor shift_register(0);
--	 --shift_register(7) <= '0' when reset = '0' else shift_reg_sig;
--	 shift_register(7) <= shift_reg_sig;
--	 shift_reg_sig <= '1' when shift_register(6 downto 0) < "1100101" else shift_60;
    

    aleat_output(6 downto 0) <= shift_register(6 downto 0);
	 aleat_output(7) <= '1';
	 aleat_output(9 downto 8) <= "00";
end Behavioral;