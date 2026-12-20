module UART_RX #(
    parameter   DATA_WIDTH = 8
)(
    input   wire                        RX_IN,
    input   wire    [5:0]               Prescale,
    input   wire                        PAR_EN,PAR_TYP,
    input   wire                        CLK,RST,
    output  wire    [DATA_WIDTH-1:0]    P_DATA,
    output  wire                        data_valid,
    output  wire                        par_err,stp_err
);

wire    strt_chk_en,strt_glitch,deser_en,sampled_bit,par_chk_en,stp_chk_en,enable,dat_samp_en;
wire    [3:0]   bit_cnt;
wire    [5:0]   edge_cnt;
deserializer #(
    .DATA_WIDTH(DATA_WIDTH)
) deserializer_inst (
    .sampled_bit(sampled_bit),
    .deser_en(deser_en),
    .CLK(CLK),
    .RST(RST),
    .P_DATA(P_DATA)
);

str_check str_check_inst
(
    .strt_chk_en(strt_chk_en),
    .sampled_bit(sampled_bit),
    .CLK(CLK),
    .RST(RST),
    .strt_glitch(strt_glitch)
);

parity_check #(
    .DATA_WIDTH(DATA_WIDTH)
) parity_check_inst (
    .P_DATA(P_DATA),
    .PAR_TYP(PAR_TYP),
    .par_chk_en(par_chk_en),
    .sampled_bit(sampled_bit),
    .CLK(CLK),
    .RST(RST),
    .par_err(par_err)
);

stop_check stop_check_inst(
    .stp_chk_en(stp_chk_en),
    .sampled_bit(sampled_bit),
    .CLK(CLK),
    .RST(RST),
    .stp_err(stp_err)
);

FSM_RX FSM_inst (
    .RX_IN(RX_IN) , 
    .PAR_EN(PAR_EN) , 
    .par_err(par_err) , 
    .strt_glitch(strt_glitch) , 
    .stp_err(stp_err) , 
    .bit_cnt(bit_cnt) , 
    .edge_cnt(edge_cnt) ,
    .CLK(CLK) , 
    .RST(RST) ,
    .Prescale(Prescale),
    .par_chk_en(par_chk_en) , 
    .strt_chk_en(strt_chk_en) , 
    .stp_chk_en(stp_chk_en) , 
    .data_valid(data_valid) , 
    .deser_en(deser_en) , 
    .enable(enable) , 
    .dat_samp_en(dat_samp_en)
);

data_sampling data_sampling_inst (
    .RX_IN(RX_IN),
    .dat_samp_en(dat_samp_en),
    .edge_cnt(edge_cnt),
    .CLK(CLK),
    .RST(RST),
    .Prescale(Prescale),
    .sampled_bit(sampled_bit)
);

edge_bit_counter edge_bit_counter_inst (
    .enable(enable),
    .CLK(CLK),
    .RST(RST),
    .Prescale(Prescale),
    .bit_cnt(bit_cnt),
    .edge_cnt(edge_cnt)
);
endmodule