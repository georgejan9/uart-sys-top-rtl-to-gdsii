module parity_check #(
    parameter DATA_WIDTH = 8
)(
    input   wire    [DATA_WIDTH-1:0]    P_DATA,
    input   wire                        PAR_TYP,par_chk_en,sampled_bit,
    input   wire                        CLK,RST,
    output  reg                         par_err
);
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                par_err <= 1'b0;
            end
        else 
            begin
                if (par_chk_en)
                    begin
                        if (PAR_TYP)
                            par_err <= ((~(^P_DATA))==sampled_bit)? 1'b0 : 1'b1;
                        else if ((!PAR_TYP))
                            par_err <= ((^P_DATA)==sampled_bit)? 1'b0 : 1'b1; 
                    end
            end
    end
endmodule