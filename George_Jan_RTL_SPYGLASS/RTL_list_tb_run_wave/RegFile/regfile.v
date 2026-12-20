module regfile #(parameter WIDTH = 8 , DEPTH = 16 , ADDR = 4 )(
    input wire [WIDTH-1:0]      WrData,
    input wire [ADDR-1:0]       Address,
    input wire                  WrEn,RdEn,
    input wire                  clk,
    input wire                  rst,
    output reg [WIDTH-1:0]      RdData,
    output wire [WIDTH-1:0]     REG0,REG1,REG2,REG3,
    output reg                  RdData_VLD
);
reg [WIDTH-1:0] regfile [DEPTH-1:0];
integer i ;
always @(posedge clk or negedge rst) begin
    if(!rst) begin
        RdData_VLD <= 1'b0;
        RdData <= 'b0;
        for (i=0 ; i < DEPTH ; i = i +1)
        begin
            if(i == 2)
                regfile[i] <= 'b100000_01;
            else if (i == 3)
                regfile[i] <= 'b0010_0000;
            else
                regfile[i] <= 'b0;
        end

    end
    else
    begin
        if (WrEn && !RdEn)
            regfile[Address] <= WrData;

        else if (RdEn && !WrEn)
        begin
            RdData <= regfile[Address];
            RdData_VLD <= 1'b1;
        end
        else
            begin
                RdData_VLD <= 1'b0;
            end

    end
end

assign REG0 = regfile[0];
assign REG1 = regfile[1];
assign REG2 = regfile[2];
assign REG3 = regfile[3];
endmodule