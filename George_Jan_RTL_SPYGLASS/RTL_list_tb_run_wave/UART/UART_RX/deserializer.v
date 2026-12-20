module deserializer #(
    parameter DATA_WIDTH = 8
) (
    input   wire                        sampled_bit,deser_en,
    input   wire                        CLK,RST,
    output  reg     [DATA_WIDTH-1:0]    P_DATA
);
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                P_DATA <= 0;
            end
        else
            begin
                if(deser_en)
                    begin
                        P_DATA <= {sampled_bit,P_DATA[DATA_WIDTH-1:1]};
                    end
            end
    end
endmodule