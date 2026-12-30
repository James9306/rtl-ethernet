`timescale 1ns / 1ps

module rgmii_rx(

    input  logic       i_rgmii_rxc,
    input  logic [3:0] i_rgmii_rxd,
    input  logic       i_rgmii_rxctl,
    output logic [7:0] o_rx_data,
    output logic       o_rx_valid,
    output logic       o_rx_error
);

    logic [3:0] rise_data, fall_data;
    logic       rise_ctl, fall_ctl;

    for (genvar data_index = 0; i < 4; data_index++) begin
        IDDR #(
            .DDR_CLK_EDGE("OPPOSITE_EDGE"), 
            .INIT_Q1(1'b0),
            .INIT_Q2(1'b0), 
            .SRTYPE("SYNC") 
        ) IDDR_inst (
            .Q1(rise_data[data_index]),
            .Q2(fall_data[data_index]),
            .C(i_rgmii_rxc),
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
        .C(i_rgmii_rxc),
        .CE(1'b1),
        .D(i_rgmii_rxctl), 
        .R(1'b0),  
        .S(1'b0)    
    );

    always_ff @(posedge i_rgmii_rxc) begin
        o_rx_data <= {fall_data, rise_data};
        o_rx_valid <= rise_ctl;
        o_rx_error <= rise_ctl ^ fall_ctl;
    end

endmodule 
