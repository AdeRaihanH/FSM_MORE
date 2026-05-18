## CLOCK
set_property PACKAGE_PIN E3 [get_ports {CLK100MHZ}]
set_property IOSTANDARD LVCMOS33 [get_ports {CLK100MHZ}]
create_clock -period 10.0 [get_ports {CLK100MHZ}]

## RESET (BTNC)
set_property PACKAGE_PIN N17 [get_ports {BTNC}]
set_property IOSTANDARD LVCMOS33 [get_ports {BTNC}]

## SWITCH (SW0)
set_property PACKAGE_PIN J15 [get_ports {SW[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {SW[0]}]

## 7 SEGMENT (CA - CG)
set_property PACKAGE_PIN T10 [get_ports {SEG[0]}]
set_property PACKAGE_PIN R10 [get_ports {SEG[1]}]
set_property PACKAGE_PIN K16 [get_ports {SEG[2]}]
set_property PACKAGE_PIN K13 [get_ports {SEG[3]}]
set_property PACKAGE_PIN P15 [get_ports {SEG[4]}]
set_property PACKAGE_PIN T11 [get_ports {SEG[5]}]
set_property PACKAGE_PIN L18 [get_ports {SEG[6]}]

set_property IOSTANDARD LVCMOS33 [get_ports {SEG[*]}]

## ANODE (aktif LOW)
set_property PACKAGE_PIN J17 [get_ports {AN[0]}]
set_property PACKAGE_PIN J18 [get_ports {AN[1]}]
set_property PACKAGE_PIN T9  [get_ports {AN[2]}]
set_property PACKAGE_PIN J14 [get_ports {AN[3]}]

set_property IOSTANDARD LVCMOS33 [get_ports {AN[*]}]

## LED (WAJIB TAMBAH)
set_property PACKAGE_PIN H17 [get_ports {LED}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED}]
