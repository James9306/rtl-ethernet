# Pin constraint for sys_clk
set_property PACKAGE_PIN Y18 [get_ports i_sys_clk]
set_property IOSTANDARD LVCMOS33 [get_ports i_sys_clk]

set_property PACKAGE_PIN F15 [get_ports i_rst_n]
set_property IOSTANDARD LVCMOS33 [get_ports i_rst_n]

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

# Temporary: only needed while rgmii_rx is the top level. Remove once o_rx_* connects to the MAC.
set_property IOSTANDARD LVCMOS33 [get_ports o_rx_*]
