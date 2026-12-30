# Pin constraint for RTL8211CG Ethernet PHY
set_property PACKAGE_PIN W19 [get_ports i_rgmii_rxc]
set_property IOSTANDARD LVCMOS33 [get_ports i_rgmii_rxc]

set_property PACKAGE_PIN V17 [get_ports {i_rgmii_rxd[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {i_rgmii_rxd[0]}]

set_property PACKAGE_PIN V18 [get_ports {i_rgmii_rxd[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {i_rgmii_rxd[1]}]

set_property PACKAGE_PIN P19 [get_ports {i_rgmii_rxd[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {i_rgmii_rxd[2]}]

set_property PACKAGE_PIN R19 [get_ports {i_rgmii_rxd[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {i_rgmii_rxd[3]}]

set_property PACKAGE_PIN AB18 [get_ports i_rgmii_rxctl]
set_property IOSTANDARD LVCMOS33 [get_ports i_rgmii_rxctl]
