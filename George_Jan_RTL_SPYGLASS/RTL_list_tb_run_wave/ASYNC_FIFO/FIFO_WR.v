module FIFO_WR (
    input   wire            w_inc,
    input   wire            w_clk,w_rst_n,
    input   wire    [3:0]   wq2_rptr,
    output  wire    [2:0]   w_addr,
    output  wire    [3:0]   w_ptr,
    output  wire            w_full
);

reg [3:0]   counter_binary;
reg [3:0]  counter_gray ;
reg [3:0] counter_binary_wire ;
wire [3:0] counter_gray_wire;

binary2gray_encoder #(
    .DATA_WIDTH(4)
) binary2gray_encoder_inst (
    .binary(counter_binary_wire),
    .gray(counter_gray_wire)
);

//full flag
assign w_full = (wq2_rptr[1:0]==counter_gray[1:0]) && (wq2_rptr[2]!=counter_gray[2]) && (wq2_rptr[3]!=counter_gray[3]);
//address calc
always @ (posedge w_clk or negedge w_rst_n)
    begin
        if(!w_rst_n)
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
        if(!w_full && w_inc)
            begin
                counter_binary_wire = counter_binary + 1;
            end
        else
            begin
                counter_binary_wire = counter_binary;
            end
    end
assign w_addr = counter_binary [2:0];
assign w_ptr = counter_gray;
endmodule