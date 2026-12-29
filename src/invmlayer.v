//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
// 
// Create Date: 12/2026
// Module Name: invmlayer
// Description: Inverse M-layer.
// 
// Dependencies: invshiftrows, mprimelayer.
// 
//////////////////////////////////////////////////////////////////////////////////

module invmlayer (
    input  wire [63:0] in,
    output wire [63:0] out
);

    wire [63:0] tmp;

    invshiftrows u_invshiftrows (
        .in(in),
        .out(tmp)
    );

    mprimelayer u_mprime (
        .in(tmp),
        .out(out)
    );

endmodule // invmlayer
