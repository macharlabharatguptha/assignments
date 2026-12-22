`timescale 1ns / 1ps

module tb_dob_detector;

    reg clk;
    reg reset;
    reg in;
    wire out;

    dob_detector uut (
        .clk(clk),
        .reset(reset),
        .in(in),
        .out(out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
      $dumpfile("dump.vcd");
        $dumpvars;
        $monitor("Time=%0t | reset=%b | in=%b | state=%0d | out=%b", $time, reset, in, uut.state, out);

        reset = 1;
        in = 0;
        #12;
        reset = 0;

        @(negedge clk) in = 0;
        @(negedge clk) in = 1;
        @(negedge clk) in = 1;
        @(negedge clk) in = 1;
        @(negedge clk) in = 1;
        @(negedge clk) in = 1;
        @(negedge clk) in = 1;
        @(negedge clk) in = 1;
        @(negedge clk) in = 0;

        #20;
        $finish;
    end

endmodule
