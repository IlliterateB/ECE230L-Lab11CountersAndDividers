module top(
    input btnU, // Reset
    input btnC, // Clk
    output [6:0] led
);
//    wire [2:0] ripple_q;
//    wire [2:0] mod_count;
//    wire mod_out;
    
    RippleCounter rc(
        .Clk(btnC),
        .Rst(btnU),
        .Q(led[2:0])
    );
    
    modulo_counter mc(
        .Clk(btnC),
        .Rst(btnU),
        .count(led[5:3]),
        .out(led[6])
    );
    
//    assign led[0] = ripple_q[0];   // Ripple stage 1
//    assign led[1] = ripple_q[1];   // Ripple stage 2
//    assign led[2] = ripple_q[2];   // Ripple stage 3
//    assign led[3] = mod_count[0];  // Modulo state bit 0
//    assign led[4] = mod_count[1];  // Modulo state bit 1
//    assign led[5] = mod_count[2];  // Modulo state bit 2
//    assign led[6] = mod_out;       // Modulo output
    
endmodule

module DFlipFlopR (
    input D,
    input Clk,
    input Rst,
    output reg Q
//    output notQ
);
    initial begin
        Q <= 0;
    end

//    always @(posedge Clk or posedge Rst) begin
//        if (Rst)
//            Q <= 0;
//        else
//            Q <= D;
       

    always @(posedge Clk) begin
        if(Rst) Q <= 0;
        else Q <= D;
    end
       
        
//    assign notQ = ~Q;

endmodule

module TFlipFlopR (
    input T,
    input Clk,
    input Rst,
    output Q
//    output notQ
);
//    wire D;
    assign D = T ^ Q;  // T-FF behavior: toggle when T=1
//    assign D = T ? ~Q : Q;

    DFlipFlopR dff (
        .D(D),
        .Clk(Clk),
        .Rst(Rst),
        .Q(Q)
//        .notQ(notQ)
    );
endmodule

module RippleCounter (
    input Clk,
    input Rst,
    output [2:0] Q
);
//    wire notQ0, notQ1, notQ2;

    // Stage 1: clocked by btnC
    TFlipFlopR ff0 (
        .T(1'b1),
        .Clk(Clk),
        .Rst(Rst),
        .Q(ff1.Clk)
//        .notQ(notQ0)
    );

    // Stage 2: clocked by Q[0]
    TFlipFlopR ff1 (
        .T(1'b1),
//        .Clk(Clk),
        .Rst(Rst),
        .Q(ff2.Clk)
//        .notQ(notQ1)
    );

    // Stage 3: clocked by Q[1]
    TFlipFlopR ff2 (
        .T(1'b1),
//        .Clk(Clk),
        .Rst(Rst)
//        .Q(Q[2])
//        .notQ(notQ2)
    );
    
    assign Q[0] = ff0.Q;
    assign Q[1] = ff1.Q;
    assign Q[2] = ff2.Q;
    
endmodule

//Full counter from old lab for reference
module full_adder (
    input A, B, Cin,
    output Y,
    output Cout
);
    wire Sum;
    assign Sum = A^B;
    assign Y = Sum ^ Cin;
    assign Cout = (A & B) | (Sum & Cin);

endmodule
