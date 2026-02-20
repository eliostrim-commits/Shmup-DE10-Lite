-----------------------------------------
--BRUDER Thomas
--2023/2024
--Block RAM
---------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
library work;
use work.my_package.all;

entity generic_RO_BlockRam is
    generic(
        aw : integer := 8;
        dw : integer := 4;
        mt : mem_type
    );
    port(
        clk   : in    std_logic;
        raddr : in    std_logic_vector(aw-1 downto 0);
        rdata : out   std_logic_vector(dw-1 downto 0) 
    );
end generic_RO_BlockRam;

architecture behavioral of generic_RO_BlockRam is
    signal block_ram : mem_type := mt;
begin
    process(clk)
    begin
        if rising_edge(clk) then
           rdata <= block_ram(to_integer(unsigned(raddr)));
        end if;
    end process;
end architecture;
---------------------------------------------------------------------------------------------------
