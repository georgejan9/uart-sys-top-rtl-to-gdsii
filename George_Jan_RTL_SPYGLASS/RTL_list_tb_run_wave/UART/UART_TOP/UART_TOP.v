module UART_TOP (
input   wire            TX_CLK , TX_IN_V , RST , RX_IN_S , RX_CLK , PAR_TYP , PAR_EN ,
input   wire    [5:0]   Prescale ,
input   wire    [7:0]   TX_IN_P ,
output  wire            TX_OUT_S , TX_OUT_V , RX_OUT_V ,
output  wire    [7:0]   RX_OUT_P ,
output  wire            par_err , stp_err
);

UART_TX UART_TX_INST (
    .PAR_EN (PAR_EN) ,
    .DATA_VALID (TX_IN_V),
    .PAR_TYP (PAR_TYP),
    .CLK(TX_CLK),
    .RST(RST),
    .P_DATA(TX_IN_P),
    .TX_OUT(TX_OUT_S),
    .busy(TX_OUT_V)
);

UART_RX #(
    .DATA_WIDTH(8)
    )
 UART_RX_INST (
    .RX_IN(RX_IN_S),
    .Prescale(Prescale),
    .PAR_EN(PAR_EN),
    .PAR_TYP(PAR_TYP),
    .CLK(RX_CLK),
    .RST(RST),
    .P_DATA(RX_OUT_P),
    .data_valid(RX_OUT_V),
    .par_err(par_err),
    .stp_err(stp_err)
);
endmodule