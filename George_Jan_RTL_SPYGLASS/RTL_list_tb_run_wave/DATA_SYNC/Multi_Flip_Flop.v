module Multi_Flip_Flop #(
    parameter NUM_STAGES = 2
)(
    input   wire    bus_enable,
    input   wire    CLK,RST,
    output  wire     Multi_FF_out
);
reg [NUM_STAGES-1:0]    FF_reg;
always @ (posedge CLK or negedge RST)
    begin
        if (!RST)
            begin
                FF_reg <= 0;
            end
        else
            begin
                {FF_reg} <= {bus_enable,FF_reg[NUM_STAGES-1:1]};
            end
    end

assign Multi_FF_out = FF_reg[0];
endmodule