module DATA_SYNC #(
    parameter NUM_STAGES = 2,
    parameter BUS_WIDTH = 8
)(
    input   wire    [BUS_WIDTH-1:0] Unsync_bus,
    input   wire                    bus_enable,
    input   wire                    CLK,RST,
    output  reg     [BUS_WIDTH-1:0] sync_bus,
    output  reg                     enable_pulse
);
wire    Multi_FF_wire,Pulse_Gen_wire;
Pulse_Gen_DS Pulse_Gen_inst (
    .Pulse_Gen_in(Multi_FF_wire),
    .CLK(CLK),
    .RST(RST),
    .Pulse_Gen_out(Pulse_Gen_wire)
);

Multi_Flip_Flop #(.NUM_STAGES(NUM_STAGES)) Multi_Flip_Flop_inst (
    .bus_enable(bus_enable),
    .CLK(CLK),
    .RST(RST),
    .Multi_FF_out(Multi_FF_wire)
);

always @ (posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                enable_pulse <= 0;
            end
        else
            begin
                enable_pulse <= Pulse_Gen_wire;
            end
    end

always @ (posedge CLK or negedge RST)
    begin
        if (!RST)
            begin
                sync_bus <= 0;
            end
        else
            begin
                if(Pulse_Gen_wire)
                    begin
                        sync_bus <= Unsync_bus;
                    end
                else
                    begin
                        sync_bus <= sync_bus;
                    end
            end
    end


endmodule