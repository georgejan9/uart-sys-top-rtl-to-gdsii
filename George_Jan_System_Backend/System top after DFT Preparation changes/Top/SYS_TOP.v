module SYS_TOP #( parameter NUM_OF_CHAINS = 4) (
    input   wire    UART_RX_IN , 
    input   wire    REF_CLK , RST_N , UART_CLK ,
    output  wire    UART_TX_O ,
    output  wire    parity_error , framing_error,

    input   wire    scan_clk ,
    input   wire    scan_rst ,
    input   wire    test_mode ,
    input   wire    SE ,
    input   wire    [NUM_OF_CHAINS-1:0] SI ,
    output  wire    [NUM_OF_CHAINS-1:0] SO 

);
wire RST , REF_CLK_in , UART_CLK_in ,TX_CLK , RX_CLK , TX_CLK_in , RX_CLK_in ;
wire RST_1_sync, RST_2_sync , RST_1 , RST_2 ;
assign RST_1 = test_mode ? scan_rst : RST_1_sync;
assign RST_2 = test_mode ? scan_rst : RST_2_sync;
assign RST = test_mode ? scan_rst : RST_N ;
assign REF_CLK_in = test_mode ? scan_clk : REF_CLK ;
assign UART_CLK_in = test_mode ? scan_clk : UART_CLK ;
assign TX_CLK_in = test_mode ? scan_clk :  TX_CLK ;
assign RX_CLK_in = test_mode ? scan_clk : RX_CLK ;

wire    OUT_Valid_wire , ALU_EN_wire , RdData_Valid , RX_D_VLD_wire , clk_div_en_wire;
wire    WrEn_wire , RdEn_wire , WR_INC_wire , w_full_wire , CLK_EN_wire , GATED_CLK_wire;
wire    EMPTY_wire , busy_wire , r_inc_wire , RX_OUT_V_wire;
wire    [15:0] ALU_OUT_wire;
wire    [3:0]   ALU_FUN_wire , regfile_address;
wire    [7:0]   RdData_wire , WrData_wire , WrData_FIFO_wire , RX_P_DATA_wire , prescale_out_wire;
wire    [7:0]   REG0_wire , REG1_wire , REG2_wire , REG3_wire , r_data_wire , RX_OUT_P_wire;


SYS_CTRL SYS_CTRL_inst (
    .CLK (REF_CLK_in) , 
    .RST (RST_1) ,
    .ALU_OUT (ALU_OUT_wire) ,
    .OUT_Valid (OUT_Valid_wire) , 
    .RdData_Valid (RdData_Valid) , 
    .RX_D_VLD (RX_D_VLD_wire) , 
    .FIFO_FULL (w_full_wire) ,
    .RdData (RdData_wire) , 
    .RX_P_DATA (RX_P_DATA_wire) ,
    .ALU_FUN (ALU_FUN_wire) , 
    .Address (regfile_address) ,
    .ALU_EN (ALU_EN_wire) , 
    .WrEn (WrEn_wire) , 
    .RdEn (RdEn_wire) , 
    .clk_div_en (clk_div_en_wire) , 
    .WR_INC (WR_INC_wire) , 
    .CLK_EN (CLK_EN_wire) ,
    .WrData (WrData_wire) , 
    .WrData_FIFO (WrData_FIFO_wire)
);

regfile #(
    .WIDTH (8) , 
    .DEPTH (16) , 
    .ADDR (4) 
    ) regfile_inst (
        .WrData (WrData_wire) ,
        .Address (regfile_address) ,
        .WrEn (WrEn_wire) ,
        .RdEn (RdEn_wire) ,
        .clk (REF_CLK_in) ,
        .rst (RST_1) ,
        .RdData (RdData_wire) ,
        .REG0 (REG0_wire) ,
        .REG1 (REG1_wire) ,
        .REG2 (REG2_wire) ,
        .REG3 (REG3_wire) ,
        .RdData_VLD(RdData_Valid)
);

Integer_Clock_Divider Integer_Clock_Divider_inst_1(
    .i_ref_clk (UART_CLK_in) ,
    .i_clk_en (clk_div_en_wire) ,
    .i_rst_n (RST_2) ,
    .i_div_ratio (prescale_out_wire) ,
    .o_div_clk (RX_CLK)  
);

Integer_Clock_Divider Integer_Clock_Divider_inst_2(
    .i_ref_clk (UART_CLK_in) ,
    .i_clk_en (clk_div_en_wire) ,
    .i_rst_n (RST_2) ,
    .i_div_ratio (REG3_wire) ,
    .o_div_clk (TX_CLK)  
);

ALU #(
    .DATA_WIDTH (16) ,
    .FUN_WIDTH (4) 
    ) ALU_inst (
        .A ({8'b0,REG0_wire}) ,
        .B ({8'b0,REG1_wire}) ,
        .ALU_FUN (ALU_FUN_wire) ,
        .clk (GATED_CLK_wire) , 
        .rst (RST_1) ,
        .EN (ALU_EN_wire) ,
        .OUT_VALID (OUT_Valid_wire) ,
        .ALU_OUT (ALU_OUT_wire)
);


ASYNC_FIFO #(
    .DATA_WIDTH (8)
)ASYNC_FIFO_inst(
    .w_data (WrData_FIFO_wire) ,
    .w_inc (WR_INC_wire) ,
    .w_clk (REF_CLK_in) ,
    .w_rst_n (RST_1) ,
    .r_clk (TX_CLK_in) ,
    .r_rst_n (RST_2) ,
    .r_inc (r_inc_wire) ,
    .r_data (r_data_wire) ,
    .r_empty (EMPTY_wire) ,
    .w_full (w_full_wire)
);

DATA_SYNC #(
    .NUM_STAGES (2),
    .BUS_WIDTH (8)
)DATA_SYNC_inst(
    .Unsync_bus (RX_OUT_P_wire) ,
    .bus_enable (RX_OUT_V_wire) ,
    .CLK (REF_CLK_in) ,
    .RST (RST_1) ,
    .sync_bus (RX_P_DATA_wire) ,
    .enable_pulse (RX_D_VLD_wire)
);

prescale_mux #(
    .WIDTH (8)
) prescale_mux_inst (
    .prescale_value(REG2_wire[7:2]),
    .prescale_out(prescale_out_wire)
);

RST_SYNC #(
    .NUM_STAGES (2)
)RST_SYNC_inst_1
(
    .RST (RST) ,
    .CLK (REF_CLK_in) ,
    .SYNC_RST (RST_1_sync)
);

RST_SYNC #(
    .NUM_STAGES (2)
)RST_SYNC_inst_2
(
    .RST (RST) ,
    .CLK (UART_CLK_in) ,
    .SYNC_RST (RST_2_sync)
);

UART_TOP UART_TOP_inst (
    .TX_CLK (TX_CLK_in) ,
    .TX_IN_V (!EMPTY_wire) ,
    .RST (RST_2) , 
    .RX_IN_S (UART_RX_IN) , 
    .RX_CLK (RX_CLK_in) , 
    .PAR_TYP (REG2_wire[1]) , 
    .PAR_EN (REG2_wire[0]) ,
    .Prescale (REG2_wire[7:2]) ,
    .TX_IN_P (r_data_wire) ,
    .TX_OUT_S (UART_TX_O) , 
    .TX_OUT_V (busy_wire) , 
    .RX_OUT_V (RX_OUT_V_wire) ,
    .RX_OUT_P (RX_OUT_P_wire) ,
    .par_err (parity_error) , 
    .stp_err (framing_error)
);

CLK_GATE CLK_GATE_inst(
    .CLK_EN (CLK_EN_wire | test_mode) ,
    .CLK (REF_CLK_in) ,
    .GATED_CLK (GATED_CLK_wire)
);

PULSE_GEN PULSE_GEN_inst(
    .CLK (TX_CLK_in) , 
    .RST (RST_2) ,
    .LVL_SIG (busy_wire) ,
    .PULSE_SIG (r_inc_wire)
);
endmodule 

