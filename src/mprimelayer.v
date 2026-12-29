//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
// 
// Create Date: 12/2026
// Module Name: mprimelayer
// Description: M'-layer.
// 
// Dependencies: None.
// 
//////////////////////////////////////////////////////////////////////////////////

module mprimelayer (
    input  wire [63:0] in,
    output wire [63:0] out
);

    function [15:0] m0;
        input [15:0] x;

        reg [3:0] a, b, c, d;
        reg [3:0] ab, cd;
        reg [3:0] t0, t1, t2, t3;

        begin
            {a, b, c, d} = x;

            // Shared XORs
            ab = a ^ b;
            cd = c ^ d;

            t0 = b ^ cd;
            t1 = a ^ cd;
            t2 = d ^ ab;
            t3 = c ^ ab;

            m0 = {
                t0[3], t1[2], t2[1], t3[0],
                t3[3], t0[2], t1[1], t2[0],
                t2[3], t3[2], t0[1], t1[0],
                t1[3], t2[2], t3[1], t0[0]
            };
        end
    endfunction

    function [15:0] m1;
        input [15:0] x;
        reg [15:0] tmp;

        begin
            tmp = m0(x);
            m1 = {tmp[11:0], tmp[15:12]};
        end
    endfunction

    assign out = {
        m0(in[63:48]),
        m1(in[47:32]),
        m1(in[31:16]),
        m0(in[15:0])
    };

endmodule // mprimelayer
