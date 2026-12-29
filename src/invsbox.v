//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
// 
// Create Date: 12/2026
// Module Name: invsbox
// Description: LUT-based inverse SBox.
// 
// Dependencies: None.
// 
//////////////////////////////////////////////////////////////////////////////////

module invsbox (
    input  wire [3:0] in,
    output wire [3:0] out
);

    localparam [63:0] LUT = 64'h1ce5046a98df237b;

    assign out = LUT[{in, 2'b00} +: 4];

endmodule // invsbox
