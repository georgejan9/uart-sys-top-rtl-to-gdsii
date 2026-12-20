module FIFO_RD (
    input   wire            r_inc,
    input   wire            r_clk,r_rst_n,
    input   wire    [3:0]   rq2_wptr,
    output  wire    [3:0]   r_ptr,
    output  wire    [2:0]   r_addr,
    output  wire            r_empty
);
reg [3:0]   counter_binary;
wire [3:0]   counter_gray_wire;
reg [3:0]  counter_gray ;
reg [3:0]  counter_binary_wire;
binary2gray_encoder #(
    .DATA_WIDTH(4)
) binary2gray_encoder_inst (
    .binary(counter_binary_wire),
    .gray(counter_gray_wire)
);
//empty flag
assign r_empty = counter_gray == rq2_wptr;
//address calc
always @ (posedge r_clk or negedge r_rst_n)
    begin
        if(!r_rst_n)
            begin
                counter_binary <= 0;
                counter_gray <= 0;
            end
        else
            begin
                counter_binary <= counter_binary_wire;
                counter_gray <= counter_gray_wire;
            end
    end

always @ (*)
    begin
        if(!r_empty && r_inc)
            begin
                counter_binary_wire = counter_binary + 1;
            end
        else
            begin
                counter_binary_wire = counter_binary;
            end
    end
assign r_addr = counter_binary [2:0];
assign r_ptr = counter_gray;


endmodule