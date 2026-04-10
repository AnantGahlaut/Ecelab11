module tff (
    input  wire clk,
    input  wire rst,   
    output wire q
);
    wire d;
    assign d = ~q;      
 
    dff dff_inst (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q)
    );
    
endmodule