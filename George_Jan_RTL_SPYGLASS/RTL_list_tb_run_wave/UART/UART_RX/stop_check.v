module stop_check (
    input   wire    stp_chk_en,sampled_bit,
    input   wire    CLK,RST,
    output  reg     stp_err
);
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                stp_err <= 1'b0;
            end
        else
            begin
                if(stp_chk_en)
                    begin
                        stp_err <= (sampled_bit == 1'b1)? 1'b0 : 1'b1 ;
                    end
            end
    end
endmodule