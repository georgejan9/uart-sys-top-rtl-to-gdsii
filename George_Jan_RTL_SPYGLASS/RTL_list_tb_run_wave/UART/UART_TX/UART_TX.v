module UART_TX (
    input   wire            PAR_EN,DATA_VALID,PAR_TYP,
    input   wire            CLK,RST,
    input   wire    [7:0]   P_DATA,
    output  wire            TX_OUT,
    output  wire            busy
);
wire            ser_data,par_bit,ser_en,ser_done;
wire    [1:0]   mux_sel;
MUX mux_inst(
    .mux_sel(mux_sel),
    .start_bit(1'b0),
    .stop_bit(1'b1),
    .ser_data(ser_data),
    .par_bit(par_bit),
    .mux_out(TX_OUT)
);

serializer serializer_inst (
    .P_DATA(P_DATA),
    .ser_en(ser_en),
    .CLK(CLK),
    .RST(RST),
    .ser_done(ser_done),
    .ser_data(ser_data)
);

PAITY parity_inst(
    .P_DATA(P_DATA),
    .par_en(parity_start),
    .PAR_TYP(PAR_TYP),
    .CLK(CLK),
    .RST(RST),
    .par_bit(par_bit)
);

FSM FSM_inst(
    .DATA_VALID(DATA_VALID),
    .ser_done(ser_done),
    .par_en(PAR_EN),
    .CLK(CLK),
    .RST(RST),
    .ser_en(ser_en),
    .busy(busy),
    .mux_sel(mux_sel),
    .parity_start(parity_start)
);


endmodule