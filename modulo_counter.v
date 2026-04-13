module modulo_counter(
    input Clk,
    input Rst,
    output [2:0] count,
    output out

);

     // Adder wires
//    wire [2:0] sum;
//    wire c1, c2;

//    // Cmp_reset  when count reaches 6 (3'b110)
//    wire cmp_reset;
//    assign cmp_reset = (count == 3'b110);

//    // 3-bit ripple adder: count + 1
//    full_adder fa0 (.A(count[0]), .B(1'b1),   .Cin(1'b0), .Y(sum[0]), .Cout(c1));
//    full_adder fa1 (.A(count[1]), .B(1'b0),   .Cin(c1),   .Y(sum[1]), .Cout(c2));
//    full_adder fa2 (.A(count[2]), .B(1'b0),   .Cin(c2),   .Y(sum[2]), .Cout());

//    // Counter storage FFs - reset to 0 when cmp_reset OR btnU
//    wire rst_combined;
//    assign rst_combined = cmp_reset | Rst;

//    DFlipFlopR dff0 (.D(sum[0]), .Clk(Clk), .Rst(rst_combined), .Q(count[0]), .notQ());
//    DFlipFlopR dff1 (.D(sum[1]), .Clk(Clk), .Rst(rst_combined), .Q(count[1]), .notQ());
//    DFlipFlopR dff2 (.D(sum[2]), .Clk(Clk), .Rst(rst_combined), .Q(count[2]), .notQ());
//    // Output toggle FF - D input flips on cmp_reset
//    wire out_next;
//    assign out_next = cmp_reset ? ~out : out;

//    DFlipFlopR out_ff (.D(out_next), .Clk(Clk), .Rst(Rst), .Q(out), .notQ());


    // From TA
    
    assign outlogic = at_count ^ out;
    assign at_count = (count[2] & count[1] & ~count[0]);
    assign c_reset = at_count | Rst;
    
    DFlipFlopR dff0 ( .Clk(Clk), .Rst(c_reset), .Q(count[0]));
    DFlipFlopR dff1 (.Clk(Clk), .Rst(c_reset), .Q(count[1]));
    DFlipFlopR dff2 ( .Clk(Clk), .Rst(c_reset), .Q(count[2]));
    
    full_adder fa0 (.A(count[0]), .B(1'b0),   .Cin(1'b1), .Y(dff0.D), .Cout(c1));
    full_adder fa1 (.A(count[1]), .B(1'b0),   .Cin(c1),   .Y(dff1.D), .Cout(c2));
    full_adder fa2 (.A(count[2]), .B(1'b0),   .Cin(c2),   .Y(dff2.D), .Cout());
    
    DFlipFlopR out_ff (.D(outlogic), .Clk(Clk), .Rst(Rst), .Q(out));

endmodule