module rca_4bit(
    input logic [3:0] A,
    input logic [3:0] B,
    input logic Cin,
    output logic [3:0] Sum,
    output logic C_out,
    output logic overflow );
    
    logic [3:0] carry;
    
full_adder FA0 ( .a(A[0]), .b(B[0]), .cin(Cin), .sum(Sum[0]), .c_out(carry[0]) );
full_adder FA1 ( .a(A[1]), .b(B[1]), .cin(carry[0]), .sum(Sum[1]), .c_out(carry[1]) );
full_adder FA2 ( .a(A[2]), .b(B[2]), .cin(carry[1]), .sum(Sum[2]), .c_out(carry[2]) );
full_adder FA3 ( .a(A[3]), .b(B[3]), .cin(carry[2]), .sum(Sum[3]), .c_out(carry[3]) );

assign C_out = carry[3];
assign overflow = carry[2] ^ carry[3];

endmodule