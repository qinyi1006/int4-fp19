`timescale 1ns/1ps
module tb_int4_to_fp19;
    reg signed [3:0] x;
    wire [18:0] y;
    reg [18:0] expected;
    integer i, value, magnitude, k, exponent, fraction;

    int4_to_fp19 dut (.x(x), .y(y));

    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            x = i[3:0];
            value = (i < 8) ? i : i - 16;
            magnitude = (value < 0) ? -value : value;
            expected = 19'b0;
            if (magnitude != 0) begin
                k = 0;
                while ((1 << (k + 1)) <= magnitude)
                    k = k + 1;
                exponent = 127 + k;
                fraction = (magnitude - (1 << k)) << (10 - k);
                expected = {(value < 0), exponent[7:0], fraction[9:0]};
            end
            #1;
            if (y !== expected)
                $fatal(1, "x=%0d got=%05h expected=%05h", value, y, expected);
            $display("x=%0d fp19=%05h expected=%05h PASS", value, y, expected);
        end
        $display("PASS: all 16 inputs");
        $finish;
    end
endmodule
