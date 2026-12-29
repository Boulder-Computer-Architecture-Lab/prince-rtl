//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
//
// Create Date: 12/2026
// Module Name: sbox
// Description: LUT-based SBox.
//
// Dependencies: None.
//
//////////////////////////////////////////////////////////////////////////////////

module sbox (
    input  wire [3:0] in,
    output wire [3:0] out
);

    localparam [63:0] LUT = 64'h4d5e087619ca23fb;

    assign out = LUT[{in, 2'b00} +: 4];

endmodule // sbox
