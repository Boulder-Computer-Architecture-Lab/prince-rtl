//////////////////////////////////////////////////////////////////////////////////
//
// Author: Phaedra Curlin.
//
// Create Date: 12/2026
// Module Name: prince
// Description: Fully unrolled PRINCE encryption/decryption core.
//
// Dependencies: slayer, invslayer, mlayer, invmlayer, mprimelayer.
//
//////////////////////////////////////////////////////////////////////////////////

module prince (
    // Cipher control signals
    input  wire         enc,
    input  wire [127:0] key,
    input  wire [63:0]  blk,
    output wire [63:0]  result
);

    // Round constants
    localparam logic [63:0] RC [0:11] = '{
        64'h0000000000000000, // RC0
        64'h13198a2e03707344, // RC1
        64'ha4093822299f31d0, // RC2
        64'h082efa98ec4e6c89, // RC3
        64'h452821e638d01377, // RC4
        64'hbe5466cf34e90c6c, // RC5
        64'h7ef84f78fd955cb1, // RC6
        64'h85840851f1ac43aa, // RC7
        64'hc882d32f25323c54, // RC8
        64'h64a51195e0e3610d, // RC9
        64'hd3b5a399ca0c2399, // RC10
        64'hc0ac29b7c97c50dd  // RC11
    };

    // Alpha reflection
    localparam logic [63:0] alpha = RC[11];

    // Key expansion
    wire [63:0] k0, k1, k0_prime;

    assign k0 = key[127:64];
    assign k1 = key[63:0];
    assign k0_prime = {k0[0], k0[63:2], k0[1] ^ k0[63]};

    // Encryption/decryption key selection
    wire [63:0] k_in, k_out, k_core;

    assign k_in   = enc ? k0 : k0_prime;
    assign k_out  = enc ? k0_prime : k0;
    assign k_core = k1 ^ ({64{~enc}} & alpha);

    // Precompute round keys
    wire [63:0] round_key [0:11];

    generate
        for (genvar r = 0; r < 12; r++) begin : gen_round_key
            assign round_key[r] = k_core ^ RC[r];
        end
    endgenerate

    // Precompute whitening keys
    wire [63:0] whitening_in;
    wire [63:0] whitening_out;

    assign whitening_in  = k_in  ^ round_key[0];
    assign whitening_out = k_out ^ round_key[11];

    // Intermediate cipher states
    wire [63:0] state [0:11];

    // Input whitening
    assign state[0] = blk ^ whitening_in;

    // Forward rounds (1-5)
    generate
        for (genvar r = 1; r <= 5; r++) begin : gen_forward

            wire [63:0] s_out;
            wire [63:0] m_out;

            // S layer
            slayer u_slayer (
                .in(state[r-1]),
                .out(s_out)
            );

            // M layer
            mlayer u_mlayer (
                .in(s_out),
                .out(m_out)
            );

            // Round key addition
            assign state[r] = m_out ^ round_key[r];

        end
    endgenerate

    // Middle transformation
    wire [63:0] middle_s;
    wire [63:0] middle_m;

    slayer u_middle_slayer (
        .in(state[5]),
        .out(middle_s)
    );

    mprimelayer u_middle_mprime (
        .in(middle_s),
        .out(middle_m)
    );

    invslayer u_middle_invslayer (
        .in(middle_m),
        .out(state[6])
    );

    // Backward rounds (6-10)
    generate
        for (genvar r = 6; r <= 10; r++) begin : gen_backward

            wire [63:0] xor_out;
            wire [63:0] m_out;

            // Round key addition
            assign xor_out = state[r] ^ round_key[r];

            // Inverse M layer
            invmlayer u_invmlayer (
                .in(xor_out),
                .out(m_out)
            );

            // Inverse S layer
            invslayer u_invslayer (
                .in(m_out),
                .out(state[r+1])
            );

        end
    endgenerate

    // Output whitening
    assign result = state[11] ^ whitening_out;

endmodule // prince
