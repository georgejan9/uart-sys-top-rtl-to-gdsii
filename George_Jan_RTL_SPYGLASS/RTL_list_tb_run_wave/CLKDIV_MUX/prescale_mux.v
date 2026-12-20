module prescale_mux #(parameter WIDTH = 8) (
    input   wire    [5:0]   prescale_value,
    output  reg     [WIDTH-1:0]   prescale_out
);
always @ (*)
    begin
        case (prescale_value)
            6'd32 : prescale_out = 'd1;
            6'd16 : prescale_out = 'd2;
            6'd8  : prescale_out = 'd4;
            6'd4  : prescale_out = 'd8;
            default : prescale_out = 'd1;
        endcase
    end

endmodule