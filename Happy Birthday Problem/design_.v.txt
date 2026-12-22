
module happy_birthday (
    input  wire        i_clk,
    input  wire        i_rst,
    input  wire        i_tx_ena_n,
    output reg  [13:0] o_hit_count,
    output reg         o_hit_count_valid
);

    wire [8:0] DOB = 9'b0111_01010;

    reg [9:0] tx_data;
    reg [3:0] bit_cnt;
    reg       tx_bit;

    reg [8:0]  rx_shift;
    reg [3:0]  valid_bits;
    reg [7:0]  hits;
    reg [13:0] sec_cnt;

    function [6:0] seg7(input [3:0] num);
        case (num)
            4'd0: seg7 = 7'b0111111;
            4'd1: seg7 = 7'b0000110;
            4'd2: seg7 = 7'b1011011;
            4'd3: seg7 = 7'b1001111;
            4'd4: seg7 = 7'b1100110;
            4'd5: seg7 = 7'b1101101;
            4'd6: seg7 = 7'b1111101;
            4'd7: seg7 = 7'b0000111;
            4'd8: seg7 = 7'b1111111;
            4'd9: seg7 = 7'b1101111;
            default: seg7 = 7'b0000000;
        endcase
    endfunction

    always @(posedge i_clk) begin
        if (i_rst) begin
            tx_data <= 10'd0;
            bit_cnt <= 4'd0;
            tx_bit  <= 1'b0;
        end else if (!i_tx_ena_n) begin
            tx_bit <= tx_data[bit_cnt];
            if (bit_cnt == 4'd9) begin
                bit_cnt <= 4'd0;
                tx_data <= tx_data + 10'd1;
            end else begin
                bit_cnt <= bit_cnt + 4'd1;
            end
        end
    end

    wire [8:0] next_shift = {rx_shift[7:0], tx_bit};
    wire       match      = (!i_tx_ena_n) && (valid_bits >= 4'd8) && (next_shift == DOB);

    always @(posedge i_clk) begin
        if (i_rst) begin
            rx_shift          <= 9'd0;
            valid_bits        <= 4'd0;
            hits              <= 8'd0;
            sec_cnt           <= 14'd0;
            o_hit_count       <= 14'd0;
            o_hit_count_valid <= 1'b0;
        end else begin
            if (!i_tx_ena_n) begin
                rx_shift <= next_shift;
                if (valid_bits < 4'd9)
                    valid_bits <= valid_bits + 4'd1;
            end

            if (sec_cnt == 14'd9999) begin
                sec_cnt           <= 14'd0;
                o_hit_count       <= {seg7((hits + match) / 10), seg7((hits + match) % 10)};
                o_hit_count_valid <= 1'b1;
                hits              <= 8'd0;
            end else begin
                sec_cnt           <= sec_cnt + 14'd1;
                o_hit_count_valid <= 1'b0;
                if (match)
                    hits <= hits + 8'd1;
            end
        end
    end

endmodule
