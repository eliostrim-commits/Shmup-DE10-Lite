## Generated SDC file "Shmup.out.sdc"
## Generated SDC file "Shmup.out.sdc"

## Copyright (C) 2023  Intel Corporation. All rights reserved.
## Your use of Intel Corporation's design tools, logic functions 
## and other software and tools, and any partner logic 
## functions, and any output files from any of the foregoing 
## (including device programming or simulation files), and any 
## associated documentation or information are expressly subject 
## to the terms and conditions of the Intel Program License 
## Subscription Agreement, the Intel Quartus Prime License Agreement,
## the Intel FPGA IP License Agreement, or other applicable license
## agreement, including, without limitation, that your use is for
## the sole purpose of programming logic devices manufactured by
## Intel and sold by Intel or its authorized distributors.  Please
## refer to the applicable agreement for further details, at
## https://fpgasoftware.intel.com/eula.


## VENDOR  "Altera"
## PROGRAM "Quartus Prime"
## VERSION "Version 22.1std.2 Build 922 07/20/2023 SC Lite Edition"

## DATE    "Sun Nov 26 22:37:56 2023"

##
## DEVICE  "10M50DAF484C7G"
##


#**************************************************************
# Time Information
#**************************************************************

set_time_format -unit ns -decimal_places 3



#**************************************************************
# Create Clock
#**************************************************************

create_clock -name {divFreq:df|outdiv} -period 40.000 -waveform { 0.000 20.000 } [get_registers {divFreq:df|outdiv}]
create_clock -name {Max10clk} -period 20.000 -waveform { 0.000 10.000 } [get_ports { Max10clk }]
create_clock -name {tirRGB:spriteTir|Fdivider:fD|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {tirRGB:spriteTir|Fdivider:fD|trigControl}]
create_clock -name {ShipRGB:spriteShip|Fdivider:fD|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {ShipRGB:spriteShip|Fdivider:fD|trigControl}]
create_clock -name {Rs} -period 40.000 -waveform { 0.000 20.000 } [get_ports {Rs}]
create_clock -name {planetteRGB:spritePlanette|Fdivider:fD|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]
create_clock -name {poulpRGB:spritePoulp|Fdivider:fD|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]
create_clock -name {pointuRGB:spritePointu|Fdivider:fD|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {pointuRGB:spritePointu|Fdivider:fD|trigControl}]
create_clock -name {RGB:color|starSystem:st1|Fdivider:fDR|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]
create_clock -name {RGB:color|starSystem:st1|Fdivider:fDL|trigControl} -period 40.000 -waveform { 0.000 20.000 } [get_registers {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]


#**************************************************************
# Create Generated Clock
#**************************************************************



#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************

set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {Rs}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {Rs}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {Rs}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {Rs}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {divFreq:df|outdiv}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {Max10clk}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Max10clk}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Max10clk}] -rise_to [get_clocks {Max10clk}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {Max10clk}] -fall_to [get_clocks {Max10clk}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {Max10clk}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Max10clk}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Max10clk}] -rise_to [get_clocks {Max10clk}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {Max10clk}] -fall_to [get_clocks {Max10clk}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -rise_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -fall_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -rise_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}] -fall_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -rise_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -fall_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -rise_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}] -fall_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {Rs}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {Max10clk}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {ShipRGB:spriteShip|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {tirRGB:spriteTir|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.030  
set_clock_uncertainty -fall_from [get_clocks {Rs}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.030  
set_clock_uncertainty -rise_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -rise_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -fall_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -rise_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}] -fall_to [get_clocks {planetteRGB:spritePlanette|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -rise_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -fall_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -rise_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}] -fall_to [get_clocks {poulpRGB:spritePoulp|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -rise_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -fall_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -rise_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}] -fall_to [get_clocks {pointuRGB:spritePointu|Fdivider:fD|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDR|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -rise_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -rise_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -fall_to [get_clocks {divFreq:df|outdiv}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -rise_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  
set_clock_uncertainty -fall_from [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}] -fall_to [get_clocks {RGB:color|starSystem:st1|Fdivider:fDL|trigControl}]  0.020  


#**************************************************************
# Set Input Delay
#**************************************************************



#**************************************************************
# Set Output Delay
#**************************************************************



#**************************************************************
# Set Clock Groups
#**************************************************************



#**************************************************************
# Set False Path
#**************************************************************



#**************************************************************
# Set Multicycle Path
#**************************************************************



#**************************************************************
# Set Maximum Delay
#**************************************************************



#**************************************************************
# Set Minimum Delay
#**************************************************************



#**************************************************************
# Set Input Transition
#**************************************************************

