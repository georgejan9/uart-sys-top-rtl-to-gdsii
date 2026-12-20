module str_check 
(
    input   wire    strt_chk_en,sampled_bit,
    input   wire    CLK,RST,
    output  reg     strt_glitch
);

always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                strt_glitch <= 1'b0;
            end
        else
            begin
                if(strt_chk_en)
                    begin
                        strt_glitch <= (sampled_bit == 0)? 1'b0 : 1'b1 ;
                    end
            end
    end
endmodule