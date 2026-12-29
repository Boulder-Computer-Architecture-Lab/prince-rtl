//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
// 
// Create Date: 12/2026
// Module Name: mlayer
// Description: M-layer.
// 
// Dependencies: mprimelayer, shiftrows.
// 
//////////////////////////////////////////////////////////////////////////////////

module mlayer (
    input  wire [63:0] in,
    output wire [63:0] out
);

    wire [63:0] tmp;

    mprimelayer u_mprime (
        .in(in),
        .out(tmp)
    );

    shiftrows u_shiftrows (
        .in(tmp),
        .out(out)
    );

endmodule // mlayer
