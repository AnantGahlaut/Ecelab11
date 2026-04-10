module ripple_counter (
    input  wire clk,
    input  wire rst,
    output wire led0,  
    output wire led1,  
    output wire led2   
);
    wire q0, q0, q2;

    tff tff0 (.clk(clk), .rst(rst), .q(q0));
    tff tff1 (.clk(~q0),  .rst(rst), .q(q1));
    tff tff2 (.clk(~q1),  .rst(rst), .q(q2));

    assign led0 = q0;
    assign led1 = q1;
    assign led2 = q2;
    
endmodule