------------------------------------------------------------------------------------
-- Project : adxl345
-- Author  : Theodor Fragner (theodor[at]fragner.org) Modifié par : BRUDER Thomas
-- Date    : 09.11.2020
-- File    : playerControl.vhd
-- Design  : Terasic DE10 Board
------------------------------------------------------------------------------------
-- Description: communicate with accelerometer on de10-lite board
------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;

--=======================================================================================================
entity playerControl is
  port (
        CLK :  in std_logic;
        ---------------------------------------------------------------
        nRst           :  in std_logic;
        
        ---------------------------------------------------------------
        GSENSOR_INT   :  in std_logic_vector(2 downto 1);
		  GSENSOR_SDO   :  in std_logic;
		  GSENSOR_CS_N  : out std_logic;
        GSENSOR_SCLK  : out std_logic;
        GSENSOR_SDI   : out std_logic;
		  
		  upDown : out std_logic_vector(1 downto 0);
		  leftRight : out std_logic_vector(1 downto 0)
        ---------------------------------------------------------------
       );
end playerControl;
--=======================================================================================================

architecture rtl of playerControl is
  --=====================================================================================================

  type adxl_state_type is (s_startup, s_samplingX,s_samplingY, s_pause);

  -- write register power_ctl (0x2d) <= 0x08 (reverse bit order)
  constant spi_cmd_write: std_logic_vector(7 downto 0) := "10110100";
  constant spi_dat_write: std_logic_vector(7 downto 0) := "00010000";

  -- read register datax0 (0x32) (reverse bit order)
  constant spi_cmd_readY0:    std_logic_vector(7 downto 0) := "01001111";
  constant spi_cmd_readX0:    std_logic_vector(7 downto 0) := "00101111";
  --Axe Y : 01001111
  --Axe X : 00101111
  
  
  constant idle_count_max:  integer := 1000;

  signal spi_start:     std_logic;
  signal spi_fin:       std_logic;
  signal spi_cmd:       std_logic_vector(7 downto 0);
  signal spi_dat_in:    std_logic_vector(7 downto 0);
  signal spi_dat_out:   std_logic_vector(15 downto 0);

  signal adxl_state: adxl_state_type;
  signal idle_counter:  integer range 0 to idle_count_max;
  signal tmp_adxl_datX:  std_logic_vector(3 downto 0);
  signal tmp_adxl_datY:  std_logic_vector(3 downto 0);
  --signal tmp_adxl_datY0: std_logic_vector(3 downto 0);
  
  signal token : std_logic := '0';
  
  component spi
    port (
        CLK           :  in std_logic;
        nRST          :  in std_logic;
        ----------------------------------------------------
        CS_N          : out std_logic;
        SCLK          : out std_logic;
        MOSI          : out std_logic;
        MISO          :  in std_logic;
        ----------------------------------------------------
        spi_start     :  in std_logic;
        spi_fin       : out std_logic;
        spi_cmd       :  in std_logic_vector(7 downto 0);
        spi_dat_in    :  in std_logic_vector(7 downto 0);
        spi_dat_out   : out std_logic_vector(15 downto 0)
       );
  end component;

  --=====================================================================================================
begin
  --=====================================================================================================
  I_SPI:spi 
  port map (
    CLK=> CLK,
    nRST => nRST,
    CS_N => GSENSOR_CS_N,
    SCLK => GSENSOR_SCLK,
    MOSI => GSENSOR_SDI,
    MISO => GSENSOR_SDO,
    spi_start => spi_start,
    spi_fin => spi_fin,
    spi_cmd => spi_cmd,
    spi_dat_in => spi_dat_in,
    spi_dat_out => spi_dat_out
  );

  -- display the accelerometer readings graphically
  WRITE_LED: process(CLK, nRST)
  begin
    if(nRST = '0') then
    elsif(rising_edge(CLK)) then
      if(spi_fin = '1' and token = '0') then
        tmp_adxl_datX <= (
          0 => spi_dat_out(2),
          1 => spi_dat_out(1),
          2 => spi_dat_out(0),
          3 => spi_dat_out(15)
        );
		elsif(spi_fin = '1' and token = '1') then
			tmp_adxl_datY <= (
          0 => spi_dat_out(2),
          1 => spi_dat_out(1),
          2 => spi_dat_out(0),
          3 => spi_dat_out(15)
        );
      end if;
		case tmp_adxl_datX is
        when "1000" => --8 -8
		    upDown <= "01";
			 --HEX <= "1000000";    --- 1
        when "1001" => --9 -7
		    upDown <= "01";
			 --HEX <= "1111001";    --- 2
        when "1011" => --11 -5
		    upDown <= "01";
			 --HEX <= "0110000";    --- 3
        when "1100" => --12 -4
			 upDown <= "01";
			 --HEX <= "0011001";    --- 4
        when "1110" => --13 -2
			 upDown <= "01";
			 --HEX <= "0010010"; ---    5
        when "0000" => -- 0
			 upDown <= "00";
			 --HEX <= "0000010"; -- 6
        when "0010" => --2
			 upDown <= "10";
			 --HEX <= "1111000";
        when "0011" => --3
			 upDown <= "10";
			 --HEX <= "0000000";
        when "0101" => --5
		    upDown <= "10";
			 --HEX <= "0010000";
        when "0110" => --6
		    upDown <= "10";
			 --HEX <= "0010000";
        when others =>
          null;
      end case;


		case tmp_adxl_datY is
        when "1000" => --8 -8
		    leftRight <= "10"; --  leftRight <= "01";
			 --HEX1 <= "1000000";    --- 1
        when "1001" => --9 -7
		    leftRight <= "10";
			 --HEX1 <= "1111001";    --- 2
        when "1011" => --11 -5
		    leftRight <= "10";
			 --HEX1 <= "0110000";    --- 3
        when "1100" => --12 -4
			 leftRight <= "10";
			 --HEX1 <= "0011001";    --- 4
        when "1110" => --13 -2
			 leftRight <= "10";
			 --HEX1 <= "0010010"; ---    5
        when "0000" => -- 0
			 leftRight <= "00";
			 --HEX1 <= "0000010"; -- 6
        when "0010" => --2
			 leftRight <= "01";
			 --HEX1 <= "1111000";
        when "0011" => --3
			 leftRight <= "01";
			 --HEX1 <= "0000000";
        when "0101" => --5
		    leftRight <= "01";
			 --HEX1 <= "0010000";
        when "0110" => --6
		    leftRight <= "01";
			 --HEX1 <= "0010000";
        when others =>
          null;
      end case;
    end if;
  end process;

  -- initializes and then reads data from adxl345
  READ_ADXL: process(CLK, nRST)
  begin
    if(nRST = '0') then
      spi_start <= '1';
      adxl_state <= s_startup;
      idle_counter <= 0;
    elsif(rising_edge(CLK)) then
      case adxl_state is

        when s_startup =>
          spi_start   <= '0';
          spi_cmd     <= spi_cmd_write;
          spi_dat_in  <= spi_dat_write;

          if(spi_fin = '1') then
            adxl_state <= s_pause;
          end if;

        when s_samplingX =>
          spi_start <= '0';
			 --------------------------------------------------------------------
				spi_cmd <= spi_cmd_readX0;
				--spi_cmd <= spi_cmd_readY0;
			-----------------------------------------------------------------------
          if(spi_fin = '1') then
            adxl_state <= s_pause;
          end if;
			 token <= not token;
			 
		  when s_samplingY =>
          spi_start <= '0';
			 --------------------------------------------------------------------
				--spi_cmd <= spi_cmd_readX0;
				spi_cmd <= spi_cmd_readY0;
			-----------------------------------------------------------------------
          if(spi_fin = '1') then
            adxl_state <= s_pause;
          end if;
			 token <= not token;
			 
        when s_pause =>
          if(idle_counter /= idle_count_max) then
            idle_counter  <= idle_counter + 1;
          else
            idle_counter  <= 0;
				if(token = '0')then
					adxl_state    <= s_samplingX;
				elsif(token = '1')then
					adxl_state    <= s_samplingY;
				end if;
				
            spi_start     <= '1';
          end if;
      end case;
    end if;
  end process;
  --=====================================================================================================
end rtl;
