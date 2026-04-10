module top (
    input  wire btnU,
    input  wire btnC,
    output wire [6:0] led
);
    wire [2:0] mod_count;
    wire       mod_out;

    ripple_counter rc (
        .clk (btnC),
        .rst (btnU),
        .led0(led[0]),
        .led1(led[1]),
        .led2(led[2])
    );

    modulo_counter mc (
        .clk  (btnC),
        .rst  (btnU),
        .count(mod_count),
        .out  (mod_out)
    );

    assign led[3] = mod_count[0];
    assign led[4] = mod_count[1];
    assign led[5] = mod_count[2];
    assign led[6] = mod_out;

endmodule