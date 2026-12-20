module SYS_TOP (
    input   wire    RX_IN , 
    input   wire    REF_CLK , RST , UART_CLK ,
    output  wire    TX_OUT ,
    output  wire    PARITY_ERROR , STOP_ERROR
);
wire    RST_1 , RST_2 , OUT_Valid_wire , ALU_EN_wire , RdData_Valid , RX_D_VLD_wire , clk_div_en_wire;
wire    WrEn_wire , RdEn_wire , WR_INC_wire , w_full_wire , CLK_EN_wire , GATED_CLK_wire;
wire    TX_CLK , RX_CLK , EMPTY_wire , busy_wire , r_inc_wire , RX_OUT_V_wire;
wire    [15:0] ALU_OUT_wire;
wire    [3:0]   ALU_FUN_wire , regfile_address;
wire    [7:0]   RdData_wire , WrData_wire , WrData_FIFO_wire , RX_P_DATA_wire , prescale_out_wire;
wire    [7:0]   REG0_wire , REG1_wire , REG2_wire , REG3_wire , r_data_wire , RX_OUT_P_wire;


SYS_CTRL SYS_CTRL_inst (
    .CLK (REF_CLK) , 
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
        .clk (REF_CLK) ,
        .rst (RST_1) ,
        .RdData (RdData_wire) ,
        .REG0 (REG0_wire) ,
        .REG1 (REG1_wire) ,
        .REG2 (REG2_wire) ,
        .REG3 (REG3_wire) ,
        .RdData_VLD(RdData_Valid)
);

Integer_Clock_Divider Integer_Clock_Divider_inst_1(
    .i_ref_clk (UART_CLK) ,
    .i_clk_en (clk_div_en_wire) ,
    .i_rst_n (RST_2) ,
    .i_div_ratio (prescale_out_wire) ,
    .o_div_clk (RX_CLK)  
);

Integer_Clock_Divider Integer_Clock_Divider_inst_2(
    .i_ref_clk (UART_CLK) ,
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
    .w_clk (REF_CLK) ,
    .w_rst_n (RST_1) ,
    .r_clk (TX_CLK) ,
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
    .CLK (REF_CLK) ,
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
    .CLK (REF_CLK) ,
    .SYNC_RST (RST_1)
);

RST_SYNC #(
    .NUM_STAGES (2)
)RST_SYNC_inst_2
(
    .RST (RST) ,
    .CLK (UART_CLK) ,
    .SYNC_RST (RST_2)
);

UART_TOP UART_TOP_inst (
    .TX_CLK (TX_CLK) ,
    .TX_IN_V (!EMPTY_wire) ,
    .RST (RST_2) , 
    .RX_IN_S (RX_IN) , 
    .RX_CLK (RX_CLK) , 
    .PAR_TYP (REG2_wire[1]) , 
    .PAR_EN (REG2_wire[0]) ,
    .Prescale (REG2_wire[7:2]) ,
    .TX_IN_P (r_data_wire) ,
    .TX_OUT_S (TX_OUT) , 
    .TX_OUT_V (busy_wire) , 
    .RX_OUT_V (RX_OUT_V_wire) ,
    .RX_OUT_P (RX_OUT_P_wire) ,
    .par_err (PARITY_ERROR) , 
    .stp_err (STOP_ERROR)
);

CLK_GATE CLK_GATE_inst(
    .CLK_EN (CLK_EN_wire) ,
    .CLK (REF_CLK) ,
    .GATED_CLK (GATED_CLK_wire)
);

PULSE_GEN PULSE_GEN_inst(
    .CLK (TX_CLK) , 
    .RST (RST_2) ,
    .LVL_SIG (busy_wire) ,
    .PULSE_SIG (r_inc_wire)
);
endmodule 
