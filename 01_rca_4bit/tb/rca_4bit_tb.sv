`timescale 1ns/1ps

module rca_4bit_tb;

logic [3:0] a_t, b_t;
logic cin_t;
logic [3:0] sum_t;
logic cout_t, o_t;

rca_4bit dut ( .A(a_t), .B(b_t), .Cin(cin_t), .Sum(sum_t), .C_out(cout_t), .overflow(o_t) );

//(Golden) Reference model
logic [4:0] expected_full; //{c_out, sum}
logic expected_ovf;

integer pass_count, fail_count;

task apply_and_check(
        input [3:0] ta, 
        input [3:0] tb,
        input       tc );
        begin
            a_t   = ta;
            b_t   = tb;
            cin_t = tc;
            #10; // propagation delay
 
            // Golden reference: simple 5-bit addition
            expected_full = {1'b0, ta} + {1'b0, tb} + {4'b0, tc};
            // Signed overflow: operands same sign, result different sign
            expected_ovf  = (~ta[3] & ~tb[3] &  expected_full[3]) |
                            ( ta[3] &  tb[3] & ~expected_full[3]);
 
            if ({cout_t, sum_t} === expected_full[4:0] && o_t === expected_ovf) 
            begin
                pass_count = pass_count + 1;
            end 
            
            else begin
                $display("FAIL: a=%0b b=%0b cin=%0b | got sum=%0b cout=%0b ovf=%0b | exp sum=%0b cout=%0b ovf=%0b",
                    ta, tb, tc,
                    sum_t, cout_t, o_t,
                    expected_full[3:0], expected_full[4], expected_ovf);
                fail_count = fail_count + 1;
            end
        end
    endtask


    integer i, j, k;
 
    initial begin
        pass_count = 0;
        fail_count = 0;
 
        $display("  4-bit RCA exhaustive testbench");
        $display("  Testing all 512 input combinations");
 
        for (k = 0; k <= 1; k = k + 1)          // cin_t
            for (i = 0; i <= 15; i = i + 1)      // a_t
                for (j = 0; j <= 15; j = j + 1)  // b_t
                    apply_and_check(i[3:0], j[3:0], k[0]);
 
        $display("  Results: %0d PASSED  |  %0d FAILED", pass_count, fail_count);
        if (fail_count == 0)
            $display("  ALL TESTS PASSED");
        else
            $display("  FAILURES DETECTED — check above");
 
        $finish;
    end
 
    // Optional: dump waveforms for GTKWave / Vivado sim
//    initial begin
//        $dumpfile("rca_4bit_tb.vcd");
//        $dumpvars(0, rca_4bit_tb);
//    end
 

endmodule