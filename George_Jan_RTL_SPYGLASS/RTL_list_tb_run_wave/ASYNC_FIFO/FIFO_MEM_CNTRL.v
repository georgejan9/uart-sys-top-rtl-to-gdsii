module FIFO_MEM_CNTRL #(
    parameter   DATA_WIDTH = 8,
    parameter   DEPTH = 8,
    parameter   ADDRESS = $clog2(DEPTH)
) (
    input   wire    [DATA_WIDTH-1:0]    w_data,
    input   wire    [ADDRESS-1:0]       w_addr,r_addr,
    input   wire    CLK,w_clk_en,
    output  wire    [DATA_WIDTH-1:0]    r_data
);
reg [DATA_WIDTH-1:0]    FIFO    [0:DEPTH-1];

assign r_data = FIFO [r_addr];
always @ (posedge CLK)
    begin
        if(w_clk_en)
            begin
                FIFO [w_addr] <= w_data;
            end
    end
endmodule