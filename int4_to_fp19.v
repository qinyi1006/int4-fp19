`timescale 1ns/1ps
module int4_to_fp19 (
    input  wire signed [3:0] x,
    output wire       [18:0] y
);
    // e8m10: y[18] sign, y[17:10] exponent, y[9:0] fraction.
    wire s, b, c, d;
    wire m1, m2, h, is_one;
    wire e7, e1, e0, f9, f8;

    assign s = x[3];
    assign b = x[2];
    assign c = x[1];
    assign d = x[0];

    // Bits 1 and 2 of the unsigned magnitude; its bit 0 is d.
    assign m1 = c ^ (s & d);
    assign m2 = b ^ (s & (c | d));
    assign h = m1 | m2;
    assign is_one = d & ~h;

    assign e7 = h | (s & ~d);
    assign e1 = ~h & (s | d);
    assign e0 = m2 | is_one;

    assign f9 = m1 & (m2 | d);
    assign f8 = m2 & d;

    assign y = {s, e7, {5{is_one}}, e1, e0, f9, f8, 8'b0};
endmodule
