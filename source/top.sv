`timescale 1ns / 1ps

module top (
    input logic i_sys_clk,
    input logic i_rst_n,
    // rgmii interface
    input  logic       i_rgmii_rxc,
    input  logic [3:0] i_rgmii_rxd,
    input  logic       i_rgmii_rxctl,

    output logic       o_rx_clk,
    output logic [7:0] o_rx_data,
    output logic       o_rx_valid,
    output logic       o_rx_error
);

    logic clkfb, clk200_raw, clk_200mhz;
    logic locked;
    logic [3:0] delayed_rxd;
    logic delayed_rxctl;
    // logic [7:0] rx_data;
    // logic rx_clk, rx_valid, rx_error;
    logic idelay_reset, idelay_ready;

    // PLL 
    PLLE2_BASE #(
        .BANDWIDTH("OPTIMIZED"),  // OPTIMIZED, HIGH, LOW
        .CLKFBOUT_MULT(20),        // Multiply value for all CLKOUT, (2-64)
        .CLKFBOUT_PHASE(0.0),     // Phase offset in degrees of CLKFB, (-360.000-360.000).
        .CLKIN1_PERIOD(20.0),      // Input clock period in ns to ps resolution (i.e. 33.333 is 30 MHz).
        .CLKOUT0_DIVIDE(5),
        .CLKOUT0_DUTY_CYCLE(0.5),
        .CLKOUT0_PHASE(0.0),
        .DIVCLK_DIVIDE(1),        // Master division value, (1-56)
        .REF_JITTER1(0.010),        // Reference input jitter in UI, (0.000-0.999).
        .STARTUP_WAIT("FALSE")    // Delay DONE until PLL Locks, ("TRUE"/"FALSE")
    ) pll_inst (
        .CLKFBIN(clkfb),
        .CLKFBOUT(clkfb),
        .LOCKED(locked), 
        .CLKIN1(i_sys_clk), 
        .CLKOUT0(clk200_raw),
        .PWRDWN(1'b0),
        .RST(~i_rst_n)      
    );

     BUFG bufg_200mhz_inst (
        .I(clk200_raw),
        .O(clk_200mhz)
    );

    for (genvar data_index = 0; data_index < 4; data_index++) begin
        IDELAYE2 #(
            .DELAY_SRC("IDATAIN"),
            .IDELAY_TYPE("FIXED"),
            .IDELAY_VALUE(13),
            .REFCLK_FREQUENCY(200.0)
        ) idelay_inst (
            .IDATAIN(i_rgmii_rxd[data_index]),
            .DATAOUT(delayed_rxd[data_index]),
            .C(1'b0),
            .CE(1'b0),
            .INC(1'b0),
            .LD(1'b0),
            .LDPIPEEN(1'b0),
            .CNTVALUEIN(5'b0),
            .CINVCTRL(1'b0),
            .REGRST(1'b0),
            .DATAIN(1'b0),
            .CNTVALUEOUT()
        );
    end

    logic [4:0] reset_counter;

    always_ff @(posedge clk_200mhz or negedge locked) begin
        if (!locked)
            reset_counter <= 5'd0;
        else if (reset_counter < 5'd16)
            reset_counter <= reset_counter + 1'b1;
    end

    assign idelay_reset = !locked || (reset_counter < 5'd16);

    IDELAYE2 #(
        .DELAY_SRC("IDATAIN"),
        .IDELAY_TYPE("FIXED"),
        .IDELAY_VALUE(13),
        .REFCLK_FREQUENCY(200.0)
    ) idelay_inst (
        .IDATAIN(i_rgmii_rxctl),
        .DATAOUT(delayed_rxctl),
        .C(1'b0),
        .CE(1'b0),
        .INC(1'b0),
        .LD(1'b0),
        .LDPIPEEN(1'b0),
        .CNTVALUEIN(5'b0),
        .CINVCTRL(1'b0),
        .REGRST(1'b0),
        .DATAIN(1'b0),
        .CNTVALUEOUT()
    );


    IDELAYCTRL idelayctrl_inst (
        .REFCLK(clk_200mhz),
        .RST(idelay_reset),
        .RDY(idelay_ready)
    );

    rgmii_rx rgmii_rx_inst(
        .i_rgmii_rxc(i_rgmii_rxc),
        .i_rgmii_rxd(delayed_rxd),
        .i_rgmii_rxctl(delayed_rxctl),
        .o_rx_clk(o_rx_clk),
        .o_rx_data(o_rx_data),
        .o_rx_valid(o_rx_valid),
        .o_rx_error(o_rx_error)
    );




endmodule
