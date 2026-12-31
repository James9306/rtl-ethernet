`timescale 1ns / 1ps

module eth_rx_mac(
    input logic       i_clk,
    input logic       i_rst,

    // from RGMII RX
    input logic [7:0] i_rx_data,
    input logic       i_rx_valid,
    input logic       i_rx_error

    // to Ethernet frame parser
    output logic [7:0] o_frame_data,
    output logic       o_frame_valid,
    output logic       o_frame_error,
    output logic       o_frame_last
);

    typedef enum logic [1:0] {
        IDLE = 2'b00,
        DETECT_SFD = 2'b01,
        SEND_FRAME = 2'b10
    } state_t;


endmodule
