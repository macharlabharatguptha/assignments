module tb;
    reg         i_clk = 0;
    reg         i_rst = 1;
    reg         i_tx_ena_n = 1;
    wire [13:0] o_hit_count;
    wire        o_hit_count_valid;

    happy_birthday dut (
        .i_clk             (i_clk),
        .i_rst             (i_rst),
        .i_tx_ena_n        (i_tx_ena_n),
        .o_hit_count       (o_hit_count),
        .o_hit_count_valid (o_hit_count_valid)
    );

    always #50 i_clk = ~i_clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;

        $display("Case 1: Normal Run");
        #200 i_rst = 0; i_tx_ena_n = 0;
        #1050000;

        $display("Case 2: Pause and Resume");
        i_tx_ena_n = 1;
        #200000 i_tx_ena_n = 0;
        #900000;

        $display("Case 3: Mid-Run Reset");
        i_rst = 1;
        #500 i_rst = 0;
        #1050000;

        $finish;
    end

    always @(posedge i_clk) begin
        if (o_hit_count_valid) begin
            #1;
            $display("Time = %0t ms | 7-Seg = %b", $time / 1000, o_hit_count);
        end
    end
endmodule
