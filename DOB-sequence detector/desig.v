module dob_detector (
    input wire clk,
    input wire reset,
    input wire in,
    output wire out);
    localparam s0 = 4'd0,
              s1 = 4'd1,
              s2 = 4'd2,
              s3 = 4'd3,
              s4 = 4'd4,
              s5 = 4'd5,
              s6 = 4'd6,
              s7 = 4'd7,
              s8 = 4'd8;
    reg [3:0] state, next_state;
    always @(posedge clk) begin
        if (reset)
            state <= s0;
        else
            state <= next_state;
    end
    always @(*) begin
        case (state)
            s0: next_state = (in == 1'b0) ? s1 : s0;
            s1: next_state = (in == 1'b1) ? s2 : s1;
            s2: next_state = (in == 1'b1) ? s3 : s1;
            s3: next_state = (in == 1'b1) ? s4 : s1;
            s4: next_state = (in == 1'b1) ? s5 : s1;
            s5: next_state = (in == 1'b1) ? s6 : s1;
            s6: next_state = (in == 1'b1) ? s7 : s1;
            s7: next_state = (in == 1'b1) ? s8 : s1;
            s8: next_state = (in == 1'b0) ? s1 : s0;
            default: next_state = s0;
        endcase
    end
    assign out = (state == s8) && (in == 1'b0);
endmodule
