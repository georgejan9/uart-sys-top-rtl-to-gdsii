module Integer_Clock_Divider (
    input   wire            i_ref_clk,i_clk_en,i_rst_n,
    input   wire    [7:0]   i_div_ratio,
    output  wire            o_div_clk  
);
wire CLK_DIV_EN ;
reg o_div_clk_reg;
reg     [7:0]   counter;
wire    [7:0]   half;   

assign CLK_DIV_EN = i_clk_en & (i_div_ratio != 8'b0) & (i_div_ratio != 8'b1);
assign o_div_clk = (!CLK_DIV_EN)?i_ref_clk:o_div_clk_reg;
assign half = i_div_ratio>>1;

always @ (posedge i_ref_clk or negedge i_rst_n)
    begin
        if(!i_rst_n)
            begin
                o_div_clk_reg <= 1'b0;
                counter   <= 8'b1;
            end
        else
            begin
                if (CLK_DIV_EN)
                    begin
                        if(!i_div_ratio[0] && counter == half)
                            begin
                                counter   <= 8'b1;
                                o_div_clk_reg <= ~o_div_clk_reg;
                            end
                        else if (i_div_ratio[0] && ((counter == half && o_div_clk_reg) || (((counter == half+1)&&!o_div_clk_reg))))
                            begin
                                o_div_clk_reg <= ~o_div_clk_reg;
                                counter   <= 8'b1;
                            end
                        else if (counter > (half+1))
                            begin
                                counter   <= 8'b1;
                            end
                        else
                            begin
                                counter <= counter + 1;
                            end
                    end
                else
                    begin
                        counter   <= 8'b1;
                    end
            end
    end
endmodule