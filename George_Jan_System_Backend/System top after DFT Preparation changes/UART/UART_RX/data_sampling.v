module data_sampling (
    input   wire            RX_IN,dat_samp_en,
    input   wire    [5:0]   edge_cnt,
    input   wire            CLK,RST,
    input   wire    [5:0]   Prescale,
    output  wire            sampled_bit
);
reg     [2:0]   samples ;
wire    majority;
assign majority = (samples[2] & samples[1]) | (samples[2] & samples[0]) | (samples[1] & samples[0]);
assign sampled_bit = (dat_samp_en)? majority : 1'b0 ;
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                samples <= 0;
            end
        else
            begin
                if(((edge_cnt == ((Prescale/2) -2)) || (edge_cnt == ((Prescale/2)-1)) || (edge_cnt == ((Prescale/2)))) && (Prescale !='d4) )
                    begin
                        samples <= {RX_IN,samples[2:1]};
                    end
                else if ((edge_cnt == 'd1 ) && (Prescale =='d4))
                    begin
                        samples <= {3{RX_IN}};
                    end
            end
    end
endmodule