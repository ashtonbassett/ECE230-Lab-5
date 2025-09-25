module top (
    input [6:0] sw,
    output [1:0] led
);

wire wireA;

circuit_a a(
    .A(sw[0]),
    .B(sw[1]),
    .C(sw[2]),
    .D(sw[3]),
    .Y(wireA)
    );
    
    
circuit_b b(
    .A(wireA),
    .B(sw[4]),
    .C(sw[5]),
    .D(sw[6]),
    .Y(led[1])
    );
   
   assign led[0] = wireA;
endmodule
