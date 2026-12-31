`timescale 1ns / 1ps

module rgmii_rx(
    input  logic       i_rgmii_rxc,
    input  logic [3:0] i_rgmii_rxd,
    input  logic       i_rgmii_rxctl,
    output logic       o_rx_clk,
    output logic [7:0] o_rx_data,
    output logic       o_rx_valid,
    output logic       o_rx_error
);

    logic [3:0] rise_data, fall_data;
    logic       rise_ctl, fall_ctl;
    logic       rxc_ibuf, rxc_io;

    // Local clock buffers avoid the BUFG insertion delay that breaks input hold.
    // BUFIO can only clock the IDDRs; BUFR clocks the fabric in the same region.
    IBUF rxc_ibuf_inst (
        .I(i_rgmii_rxc),
        .O(rxc_ibuf)
    );

    BUFIO rxc_bufio_inst (
        .I(rxc_ibuf),
        .O(rxc_io)
    );

    BUFR #(
        .BUFR_DIVIDE("BYPASS"),
        .SIM_DEVICE("7SERIES")
    ) rxc_bufr_inst (
        .I(rxc_ibuf),
        .O(o_rx_clk),
        .CE(1'b1),
        .CLR(1'b0)
    );

    for (genvar data_index = 0; data_index < 4; data_index++) begin
        IDDR #(
            .DDR_CLK_EDGE("OPPOSITE_EDGE"), 
            .INIT_Q1(1'b0),
            .INIT_Q2(1'b0), 
            .SRTYPE("SYNC") 
        ) IDDR_inst (
            .Q1(rise_data[data_index]),
            .Q2(fall_data[data_index]),
            .C(rxc_io),
            .CE(1'b1),
            .D(i_rgmii_rxd[data_index]),
            .R(1'b0), 
            .S(1'b0)
        );
    end

    IDDR #(
        .DDR_CLK_EDGE("OPPOSITE_EDGE"), 
        .INIT_Q1(1'b0),
        .INIT_Q2(1'b0),
        .SRTYPE("SYNC")
    ) IDDR_inst (
        .Q1(rise_ctl),
        .Q2(fall_ctl),
        .C(rxc_io),
        .CE(1'b1),
        .D(i_rgmii_rxctl), 
        .R(1'b0),  
        .S(1'b0)    
    );

    always_ff @(posedge o_rx_clk) begin
        o_rx_data <= {fall_data, rise_data};
        o_rx_valid <= rise_ctl;
        o_rx_error <= rise_ctl ^ fall_ctl;
    end

endmodule 
