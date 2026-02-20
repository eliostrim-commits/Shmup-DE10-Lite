library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package my_package is
  type mem_type is array (0 to 255) of std_logic_vector(3 downto 0);
  type mem_type_long is array (0 to 1023) of std_logic_vector(3 downto 0);
end package my_package;