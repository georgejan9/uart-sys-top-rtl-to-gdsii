module ALU #(parameter DATA_WIDTH = 8,FUN_WIDTH = 4) (
    input   wire [DATA_WIDTH-1:0]   A,B,
    input   wire [FUN_WIDTH-1:0]    ALU_FUN,
    input   wire                    clk, rst,EN,
    output  reg                     OUT_VALID,
    output  reg  [DATA_WIDTH-1:0]   ALU_OUT
);
reg  [DATA_WIDTH-1:0] ALU_OUT_Comb;
reg         OUT_VALID_Comb;
always @ (*)
begin
ALU_OUT_Comb = 16'b0;
OUT_VALID_Comb = 1'b0;
if (EN)
begin
    OUT_VALID_Comb = 1'b1;
    case (ALU_FUN)
        4'b0000: begin
            ALU_OUT_Comb = A + B;
        end
        4'b0001: begin
            ALU_OUT_Comb = A - B;
        end
        4'b0010: begin
            ALU_OUT_Comb = A * B;
        end
        4'b0011: begin
                ALU_OUT_Comb = A / B;
        end
        4'b0100: begin
            ALU_OUT_Comb = A & B;
        end
        4'b0101: begin
            ALU_OUT_Comb = A | B;
        end
        4'b0110: begin
            ALU_OUT_Comb = ~(A & B);
        end
        4'b0111: begin
            ALU_OUT_Comb = ~(A | B);
        end
        4'b1000: begin
            ALU_OUT_Comb = A ^ B;
        end
        4'b1001: begin
            ALU_OUT_Comb = ~(A ^ B);
        end
        4'b1010: begin
            ALU_OUT_Comb = (A == B) ? 16'b1 : 16'b0;
        end
        4'b1011: begin
            ALU_OUT_Comb = (A > B) ? 16'd2 : 16'b0;
        end
        4'b1100: begin
            ALU_OUT_Comb = (A < B) ? 16'd3 : 16'b0;
        end
        4'b1101: begin
            ALU_OUT_Comb = A >> 1;
        end
        4'b1110: begin
            ALU_OUT_Comb = A << 1;
        end
        default : begin
            ALU_OUT_Comb = 16'b0;
        end
    endcase
end
end

always @ (posedge clk or negedge rst)
begin
    if (!rst)
        begin
            ALU_OUT <= 'b0;  
            OUT_VALID <= 'b0;
        end
    else 
        begin
            ALU_OUT <= ALU_OUT_Comb;  
            OUT_VALID <= OUT_VALID_Comb;
        end

end
endmodule
