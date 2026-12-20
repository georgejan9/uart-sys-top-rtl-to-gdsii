module FSM (
    input   wire            DATA_VALID,ser_done,par_en,
    input   wire            CLK,RST,
    output  reg             ser_en,
    output  reg             busy,
    output  reg     [1:0]   mux_sel,
    output  wire            parity_start
);
localparam [2:0] IDLE = 0 , START = 1 , SERIAL = 2 ,PARITY = 3 , STOP = 4;
reg             PAR_reg;
reg     [2:0]   current_state , next_state ;

always @ (posedge CLK or negedge RST)
    begin
        if (!RST)
            begin
                current_state <= IDLE ;
                PAR_reg <= 0;
            end
        else
            begin
                current_state <= next_state ;
                if ((current_state==IDLE || current_state == STOP)&&DATA_VALID)
                    PAR_reg <= par_en;
            end
    end

always @ (*)
    begin
        case (current_state)
        IDLE:begin
            if (DATA_VALID)
                begin
                    next_state = START;
                end
            else
                begin
                    next_state = IDLE;
                end
        end
        START:begin
                next_state = SERIAL;
        end
        SERIAL:begin
            if (ser_done && (!PAR_reg))
                begin
                    next_state = STOP;
                end
            else if (ser_done && (PAR_reg))
                begin
                    next_state = PARITY;
                end
            else
                begin
                    next_state = SERIAL;
                end

        end
        PARITY:begin
                    next_state = STOP;
        end
        STOP:begin
            next_state = IDLE;
           /* if (DATA_VALID)
                begin
                    next_state = START;
                end
            else 
                begin
                    next_state = IDLE;
                end*/
        end
        default:begin
                    next_state = 0;
        end
        endcase
    end

always @ (*)
    begin
        case (current_state)
        IDLE:begin
        if (DATA_VALID)
            begin
                ser_en = 1'b1;
            end
        else
            begin
                ser_en = 1'b0;
            end

            busy = 1'b0;
            mux_sel = 1;
        end
        START:begin
            busy = 1'b1;
            mux_sel = 0;
            ser_en = 0;
        end
        SERIAL:begin
            busy = 1'b1;
            mux_sel = 2;
            ser_en = 0;
        end
        PARITY:begin
            busy = 1'b1;
            mux_sel = 3;
            ser_en = 0;
        end
        STOP:begin
        if (DATA_VALID)
            begin
                ser_en = 1'b1;
            end
        else
            begin
                ser_en = 1'b0;
            end
            busy = 1'b1;
            mux_sel = 1;
        end
        default:begin
            busy = 1'b0;
            mux_sel = 1;
            ser_en = 0;
        end
        endcase
    end

assign parity_start = ser_en;
endmodule 