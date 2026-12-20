module binary2gray_encoder #(
    parameter DATA_WIDTH = 4
)(
    input   wire    [DATA_WIDTH-1:0]    binary,
    output  wire    [DATA_WIDTH-1:0]    gray
);
assign gray = binary ^ (binary >> 1);
endmodule