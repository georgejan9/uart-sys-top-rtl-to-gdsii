module DF_SYNC #(
    parameter DATA_WIDTH = 4
)
(
    input   wire    [DATA_WIDTH-1:0]    in,
    input   wire    CLK,RST,
    output  wire    [DATA_WIDTH-1:0]    out
);
reg     [DATA_WIDTH-1:0]    DFF [1:0];
assign out = DFF[0];
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                DFF[0] <= 'b0;
                DFF[1] <= 'b0;
            end
        else 
            begin
                DFF[0] <= DFF[1];
                DFF[1] <= in;
            end
    end
endmodule