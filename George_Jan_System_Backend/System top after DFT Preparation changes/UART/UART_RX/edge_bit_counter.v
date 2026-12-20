module edge_bit_counter (
    input   wire            enable,
    input   wire            CLK,RST,
    input   wire    [5:0]   Prescale,
    output  reg     [3:0]   bit_cnt,
    output  reg     [5:0]   edge_cnt
);
reg     count;
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                bit_cnt <= 0;
                edge_cnt <= 0;
                count <= 0;
            end
        else
            begin
                if (enable)
                    begin
                        bit_cnt <= 0;
                        edge_cnt <= 1;  
                        count <= 1;                      
                    end
                else if (count == 1 && bit_cnt != 'd11)
                    begin
                        if(edge_cnt == Prescale-1)
                            begin
                                edge_cnt <= 0;
                                bit_cnt <= bit_cnt +1;
                            end
                        else if (edge_cnt != Prescale-1)
                            begin
                                edge_cnt <= edge_cnt +1;
                            end
                    end
                else if (bit_cnt >= 'd11)
                    begin
                        count <= 0;
                    end
            end
    end
endmodule