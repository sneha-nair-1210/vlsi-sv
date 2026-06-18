module full_adder(
    input logic a,
    input logic b,
    input logic cin,
    output logic sum,
    output logic c_out );
    
assign sum = a^b^cin;
assign c_out = (a & b) | (cin & (a ^ b));
endmodule
