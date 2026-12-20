module SYS_CTRL (
    input   wire            CLK , RST ,
    input   wire    [15:0]  ALU_OUT , 
    input   wire            OUT_Valid , RdData_Valid , RX_D_VLD , FIFO_FULL ,
    input   wire    [7:0]   RdData , RX_P_DATA ,
    output  reg     [3:0]   ALU_FUN , Address ,
    output  reg             ALU_EN , WrEn , RdEn , clk_div_en , WR_INC , CLK_EN ,
    output  reg     [7:0]   WrData , WrData_FIFO
);
reg [3:0]   current_state , next_state;
localparam [3:0] IDLE = 0 , WR_ADDR = 1 , RD_ADDR = 2 , WR_DATA_state = 3 , RD_DATA_state = 4 , FIFO = 5 , OPR_A = 6 , OPR_B = 7 , FUN_OP = 8 , FUN = 9  , FIFO_ALU_1 = 10 , FIFO_ALU_2 = 11 , read_ALU = 12;
reg [3:0]   address_internal , FUN_internal;
always @ (posedge CLK or negedge RST)
    begin
        if (!RST)
            begin
                current_state <= IDLE;
                address_internal <= 'b0;
                FUN_internal <= 'b0;
            end
        else
            begin
                current_state <= next_state ;
                if ((current_state == WR_ADDR && RX_D_VLD ) || (current_state == RD_ADDR && RX_D_VLD))
                    address_internal <= RX_P_DATA[3:0];
                if ((current_state == FUN_OP && RX_D_VLD ) || (current_state == FUN && RX_D_VLD ))
                    FUN_internal <= RX_P_DATA[3:0];
            end
    end

//nextstate
always @ (*)
    begin
        case (current_state)
            IDLE : 
                begin
                    case ({RX_P_DATA,RX_D_VLD})
                        {8'hAA,1'b1}: next_state = WR_ADDR;
                        {8'hBB,1'b1}: next_state = RD_ADDR; 
                        {8'hCC,1'b1}: next_state = OPR_A;
                        {8'hDD,1'b1}: next_state = FUN;
                        default : next_state = IDLE;                       
                    endcase
                end
            WR_ADDR : 
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = WR_DATA_state;
                        end
                    else 
                        begin
                            next_state = WR_ADDR;
                        end
                end
            RD_ADDR : 
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = RD_DATA_state;
                        end
                    else 
                        begin
                            next_state = RD_ADDR;
                        end
                end
            WR_DATA_state : 
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = IDLE;
                        end
                    else 
                        begin
                            next_state = WR_DATA_state;
                        end
                end            
            RD_DATA_state : 
                begin
                    if (RdData_Valid)
                        begin
                            next_state = FIFO;
                        end
                    else 
                        begin
                            next_state = RD_DATA_state;
                        end
                end
            FIFO : 
                begin
                    if (!FIFO_FULL)
                        begin
                            next_state = IDLE;
                        end
                    else
                        begin
                            next_state = FIFO;
                        end
                end
            OPR_A : 
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = OPR_B;
                        end
                    else 
                        begin
                            next_state = OPR_A;
                        end
                end
            OPR_B : 
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = FUN_OP;
                        end
                    else 
                        begin
                            next_state = OPR_B;
                        end
                end
            FUN_OP :
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = read_ALU;
                        end
                    else 
                        begin
                            next_state = FUN_OP;
                        end
                end
            FUN : 
                begin
                    if (RX_D_VLD)
                        begin
                            next_state = read_ALU;
                        end
                    else 
                        begin
                            next_state = FUN;
                        end
                end
            read_ALU :
                begin
                    if (OUT_Valid)
                        begin
                            next_state = FIFO_ALU_1;
                        end
                    else 
                        begin
                            next_state = read_ALU;
                        end
                end
            FIFO_ALU_1 : 
                begin
                    if (!FIFO_FULL)
                        begin
                            next_state = FIFO_ALU_2;
                        end
                    else
                        begin
                            next_state = FIFO_ALU_1;
                        end
                end
            FIFO_ALU_2 : 
                begin
                    if (!FIFO_FULL)
                        begin
                            next_state = IDLE;
                        end
                    else
                        begin
                            next_state = FIFO_ALU_2;
                        end
                end

            default : next_state = IDLE;
            
        endcase
    end

//output
always @ (*)
    begin
    ALU_FUN = 0;
    Address = 0; 
    WrEn = 0;
    RdEn = 0 ;
    WrData = 0;
    clk_div_en = 1'b1;
    WrData_FIFO = 0;
    WR_INC = 0;
    ALU_EN = 0;
    CLK_EN = 0;
        case (current_state)
            WR_DATA_state : 
                begin
                    if(RX_D_VLD)
                    begin
                        WrData = RX_P_DATA ;
                        Address = address_internal;
                        WrEn = 1'b1;
                    end
                end            
            RD_DATA_state : 
                begin
                    RdEn = 1'b1;
                    Address = address_internal;
                end
            FIFO : 
                begin
                    if(!FIFO_FULL)
                    begin
                        WR_INC = 1'b1;
                        WrData_FIFO = RdData;
                    end
                end
            OPR_A : 
                begin
                    if (RX_D_VLD)
                    begin
                        WrData = RX_P_DATA ;
                        Address = 4'd0;
                        WrEn = 1'b1;
                    end
                end
            OPR_B : 
                begin
                    if(RX_D_VLD)
                    begin
                        WrData = RX_P_DATA ;
                        Address = 4'd1;
                        WrEn = 1'b1;
                    end
                end
            FUN_OP :
                begin
                    if (RX_D_VLD)
                        begin
                            ALU_FUN = RX_P_DATA[3:0];
                            ALU_EN = 1'b1;
                            CLK_EN = 1'b1;
                        end
                end
            FUN : 
                begin
                    if (RX_D_VLD)
                        begin
                            ALU_FUN = RX_P_DATA[3:0];
                            ALU_EN = 1'b1;
                            CLK_EN = 1'b1;
                        end
                end
            read_ALU :
                begin
                    ALU_FUN = FUN_internal;
                    ALU_EN = 1'b1;
                    CLK_EN = 1'b1;
                end
            FIFO_ALU_1 : 
                begin
                    if(!FIFO_FULL)
                    begin
                        WR_INC = 1'b1;
                        WrData_FIFO = ALU_OUT[7:0];
                    end
                end  
            FIFO_ALU_2 : 
                begin
                    if(!FIFO_FULL)
                    begin
                        WR_INC = 1'b1;
                        WrData_FIFO = ALU_OUT[15:8];
                    end
                end           
        endcase
    end
endmodule 
