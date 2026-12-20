module RST_SYNC #(
    parameter   NUM_STAGES=2
)
(
    input   wire    RST,CLK,
    output  wire    SYNC_RST
);
reg [NUM_STAGES-1:0]    SYNC_FF;
assign  SYNC_RST = SYNC_FF[0];
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                SYNC_FF <= 'b0;
            end
        else 
            begin
                {SYNC_FF} <= {1'b1,SYNC_FF[NUM_STAGES-1:1]};                
            end

    end
endmodule