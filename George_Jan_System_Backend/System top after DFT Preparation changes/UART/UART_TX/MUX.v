module MUX (
    input   wire    [1:0]   mux_sel,
    input   wire            start_bit,stop_bit,ser_data,par_bit,
    output  reg             mux_out
);

always @ (*)
    begin
        case (mux_sel)
            2'b00:  mux_out = start_bit;
            2'b01:  mux_out = stop_bit;
            2'b10:  mux_out = ser_data;
            2'b11:  mux_out = par_bit;
            default :   mux_out = stop_bit;
        endcase

    end
endmodule 