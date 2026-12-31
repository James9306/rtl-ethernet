# Timing constraint for system clock
create_clock -name sys_clk -period 20.000 [get_ports i_sys_clk]

# Timing constraints for RTL8211CG Ethernet PHY
create_clock -name rgmii_rx_clk -period 8.000 [get_ports i_rgmii_rxc]

set_input_delay -clock rgmii_rx_clk -min 1.2 [get_ports {i_rgmii_rxd[*] i_rgmii_rxctl}]
set_input_delay -clock rgmii_rx_clk -max 2.8 [get_ports {i_rgmii_rxd[*] i_rgmii_rxctl}]
set_input_delay -clock rgmii_rx_clk -clock_fall -min -add_delay 1.2 [get_ports {i_rgmii_rxd[*] i_rgmii_rxctl}]
set_input_delay -clock rgmii_rx_clk -clock_fall -max -add_delay 2.8 [get_ports {i_rgmii_rxd[*] i_rgmii_rxctl}]

