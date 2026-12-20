module FSM_RX (
    input   wire            RX_IN , PAR_EN , par_err , strt_glitch , stp_err , 
    input   wire    [3:0]   bit_cnt , 
    input   wire    [5:0]   edge_cnt ,
    input   wire            CLK , RST ,
    input   wire    [5:0]   Prescale,
    output  reg             par_chk_en , strt_chk_en , stp_chk_en , data_valid , deser_en , enable , dat_samp_en
);

reg [2:0]   current_state,next_state;
wire    capture,evaluated,transition;
reg data_valid_comb;
assign capture = (edge_cnt == ((Prescale/2) +1) && (Prescale != 'd4)) || (Prescale == 'd4 && (edge_cnt == ((Prescale/2))));
assign evaluated  = (edge_cnt == ((Prescale/2) +2) && (Prescale != 'd4)) || (Prescale == 'd4 && (edge_cnt == ((Prescale/2)+1)));
assign transition = (edge_cnt == Prescale-1);

localparam  [2:0]   IDLE = 0,
                    START = 1,
                    SAMPLE = 2,
                    PARITY = 3,
                    STOP = 4 ;
always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                current_state <= 0;
                data_valid <= 0;
            end
        else
            begin
                current_state <= next_state;
                data_valid <= data_valid_comb ;
            end
    end
always @ (*)
    begin
    par_chk_en = 0;
    strt_chk_en = 0;
    stp_chk_en = 0;
    data_valid_comb = 0;
    deser_en = 0;
    enable = 0;
    dat_samp_en = 0;
        case (current_state)
            IDLE:
                begin
                    if (!RX_IN)
                        enable = 1;
                    else
                        enable = 0;
                end
            START:
                begin
                    if(capture)
                        begin
                            strt_chk_en = 1'b1;
                            dat_samp_en = 1'b1;
                        end
                    else
                        begin
                            strt_chk_en = 1'b0;
                            dat_samp_en = 1'b0;
                        end
                end
            SAMPLE:
                begin
                    if(capture)
                        begin
                            deser_en = 1'b1;
                            dat_samp_en = 1'b1;
                        end
                    else
                        begin
                            deser_en = 1'b0;
                            dat_samp_en = 1'b0;
                        end                    
                end
            PARITY:
                begin
                    if(capture)
                        begin
                            par_chk_en = 1'b1;
                            dat_samp_en = 1'b1;
                        end
                    else
                        begin
                            par_chk_en = 1'b0;
                            dat_samp_en = 1'b0;
                        end    
                end
            STOP:
                begin
                    if(capture)
                        begin
                            stp_chk_en = 1'b1;
                            dat_samp_en = 1'b1;
                        end
                    else
                        begin
                            stp_chk_en = 1'b0;
                            dat_samp_en = 1'b0;
                        end
                    if (((edge_cnt == ((Prescale/2) +2)) || (Prescale == 'd4 && (edge_cnt == ((Prescale/2+1))))) && !stp_err && (!par_err || !PAR_EN))
                        begin
                            data_valid_comb = 1'b1;
                        end
                    else
                        begin
                            data_valid_comb = 1'b0;
                        end  
                    if (transition && !RX_IN)
                        begin
                            enable = 1;
                        end
                    else
                        begin
                            enable = 0;
                        end 
                end
            default:
                begin
                    par_chk_en = 0;
                    strt_chk_en = 0;
                    stp_chk_en = 0;
                    data_valid_comb = 0;
                    deser_en = 0;
                    enable = 0;
                    dat_samp_en = 0;
                end
        endcase
    end

always @ (*)
    begin
        next_state = IDLE;
        case (current_state)
            IDLE:
                begin
                    if (!RX_IN)
                        next_state = START;
                    else
                        next_state = IDLE;
                end
            START:
                begin
                    if(evaluated && strt_glitch)
                        begin
                            next_state = IDLE;
                        end
                    else if (transition)
                        begin
                            next_state = SAMPLE;
                        end
                    else
                        begin
                            next_state = START;
                        end
                end
            SAMPLE:
                begin
                    if((transition && bit_cnt=='d8) && PAR_EN )
                        begin
                            next_state = PARITY;
                        end
                    else if((transition && bit_cnt=='d8) && !PAR_EN )
                        begin
                            next_state = STOP;
                        end
                    else
                        begin
                            next_state = SAMPLE;
                        end                    
                end
            PARITY:
                begin
                    if (transition)
                        begin
                            next_state = STOP;
                        end  
                    else
                        begin
                            next_state = PARITY;
                        end  
                end
            STOP:
                begin
                    if(evaluated && (stp_err || (par_err && PAR_EN)))
                        begin
                            next_state = IDLE;
                        end
                    else if (transition && !RX_IN)
                        begin
                            next_state = START;
                        end
                    else if (transition && RX_IN)
                        begin
                            next_state = IDLE;
                        end
                    else
                        begin
                            next_state = STOP;
                        end
                end
            default:
                begin
                    next_state = IDLE;
                end
        endcase
    end
endmodule