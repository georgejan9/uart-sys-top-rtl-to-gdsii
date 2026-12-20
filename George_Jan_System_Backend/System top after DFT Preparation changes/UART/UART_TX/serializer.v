module serializer (
    input   wire    [7:0]   P_DATA,
    input   wire    ser_en,
    input   wire    CLK,RST,
    output  reg     ser_done,ser_data
);
reg             STOP_count;
reg     [7:0]   DATA_reg;
reg     [3:0]   counter;
always @ (posedge CLK or negedge RST)
    begin
        if (!RST)
            begin
                ser_data <= 1'b0;
                ser_done <= 1'b0;
                DATA_reg <= 8'b0;
                counter  <= 4'b0;
                STOP_count <= 1'b0;
            end
        else
            begin
                if (ser_en)
                    begin
                        DATA_reg <= P_DATA;
                        counter  <= 4'b0;
                        ser_done <= 1'b0;
                        STOP_count <= 1'b0;
                    end
                else if (!STOP_count)
                    begin
                        {DATA_reg,ser_data} <= {1'b0,DATA_reg};
                        counter <= counter + 1 ;
                        if ((counter == 7))
                        begin
                            ser_done <= 1'b1;
                            STOP_count <= 1'b1;
                        end
                    end
            end
    end
endmodule