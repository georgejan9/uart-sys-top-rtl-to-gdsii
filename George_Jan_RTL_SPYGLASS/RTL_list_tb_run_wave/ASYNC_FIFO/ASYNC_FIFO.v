module ASYNC_FIFO #(
    parameter DATA_WIDTH = 8
)(
    input   wire    [DATA_WIDTH-1:0]    w_data,
    input   wire                        w_inc,w_clk,w_rst_n,r_clk,r_rst_n,r_inc,
    output  wire    [DATA_WIDTH-1:0]    r_data,
    output  wire                        r_empty,w_full
);
wire    [2:0]   w_addr,r_addr;
wire    [3:0]   r_ptr,w_ptr,wq2_rptr,rq2_wptr;
wire            w_clk_en;
assign w_clk_en = w_inc & (~w_full);

FIFO_MEM_CNTRL #(
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH(8)
) FIFO_MEM_CNTRL_inst (
    .w_data(w_data),
    .w_addr(w_addr),
    .r_addr(r_addr),
    .CLK(w_clk),
    .w_clk_en(w_clk_en),
    .r_data(r_data)
);

FIFO_WR FIFO_WR_inst(
    .w_inc(w_inc),
    .w_clk(w_clk),
    .w_rst_n(w_rst_n),
    .wq2_rptr(wq2_rptr),
    .w_addr(w_addr),
    .w_ptr(w_ptr),
    .w_full(w_full)
);

FIFO_RD FIFO_RD_inst(
    .r_inc(r_inc),
    .r_clk(r_clk),
    .r_rst_n(r_rst_n),
    .rq2_wptr(rq2_wptr),
    .r_ptr(r_ptr),
    .r_addr(r_addr),
    .r_empty(r_empty)
);

DF_SYNC #(
    .DATA_WIDTH(4)
) DF_SYNC_inst_1 (
    .in(r_ptr),
    .CLK(w_clk),
    .RST(w_rst_n),
    .out(wq2_rptr)
);

DF_SYNC #(
    .DATA_WIDTH(4)
) DF_SYNC_inst_2 (
    .in(w_ptr),
    .CLK(r_clk),
    .RST(r_rst_n),
    .out(rq2_wptr)
);
endmodule