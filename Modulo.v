module modulo_counter (
    input  wire clk,
    input  wire rst,
    output wire [2:0] count,
    output wire out
);
    wire [2:0] q;
    wire [2:0] d;
    wire [2:0] sum;
    wire c1, c2;

    full_adder fa0 (.a(q[0]), .b(1'b1), .cin(1'b0), .sum(sum[0]), .cout(c1));
    full_adder fa1 (.a(q[1]), .b(1'b0), .cin(c1),   .sum(sum[1]), .cout(c2));
    full_adder fa2 (.a(q[2]), .b(1'b0), .cin(c2),   .sum(sum[2]), .cout( ));

    wire cmp_rst;
    assign cmp_rst = (q[2] & ~q[1] & q[0]);

    assign d[0] = cmp_rst ? 1'b0 : sum[0];
    assign d[1] = cmp_rst ? 1'b0 : sum[1];
    assign d[2] = cmp_rst ? 1'b0 : sum[2];

    dff dff0 (.clk(clk), .rst(rst), .d(d[0]), .q(q[0]));
    dff dff1 (.clk(clk), .rst(rst), .d(d[1]), .q(q[1]));
    dff dff2 (.clk(clk), .rst(rst), .d(d[2]), .q(q[2]));

    wire out_d;
    assign out_d = cmp_rst ? ~out : out;
    dff dff_out (.clk(clk), .rst(rst), .d(out_d), .q(out));

    assign count = q;
endmodule