//even xor 
module PAITY (
    input   wire    [7:0]   P_DATA,
    input   wire            par_en,PAR_TYP,CLK,RST,
    output  reg             par_bit
);
always @ (posedge CLK or negedge RST)
    begin
        if (!RST)
            par_bit <= 0;
        else 
            begin
                if (PAR_TYP && par_en)
                    par_bit <= ~(^P_DATA);
                else if ((!PAR_TYP) && par_en)
                    par_bit <= (^P_DATA);               
            end

    end
endmodule 