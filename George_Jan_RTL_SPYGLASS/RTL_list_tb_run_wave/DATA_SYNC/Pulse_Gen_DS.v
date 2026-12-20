module Pulse_Gen_DS (
    input   wire    Pulse_Gen_in,
    input   wire    CLK,RST,
    output  wire     Pulse_Gen_out
);
reg Pulse_Gen_reg;
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                Pulse_Gen_reg <= 0;
            end
        else
            begin
                Pulse_Gen_reg <= Pulse_Gen_in;
            end
    end
assign  Pulse_Gen_out = (~Pulse_Gen_reg)&Pulse_Gen_in;
endmodule