//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
// 
// Create Date: 12/2026
// Module Name: invslayer
// Description: Inverse S-layer.
// 
// Dependencies: invsbox.
// 
//////////////////////////////////////////////////////////////////////////////////

module invslayer(
    input  wire [63:0] in,
    output wire [63:0] out
);
    genvar i;

    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_invsbox
        invsbox u_invsbox (
            .in(in[4*i +: 4]),
            .out(out[4*i +: 4])
        );
        end
    endgenerate
    
endmodule // invslayer
