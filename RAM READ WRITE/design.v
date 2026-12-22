RAM READ WRITE

    parameter DataWidth = 32,
    parameter DataDepth = 256,
    parameter AddrWidth = 8
)(
    // Port A write
    input  wire                 write_clk,
    input  wire                 write_en,
    input  wire [AddrWidth-1:0] write_addr,
    input  wire [DataWidth-1:0] write_data,

    // Port B read
    input  wire                 read_clk,
    input  wire                 read_en,
    input  wire [AddrWidth-1:0] read_addr,
    output reg  [DataWidth-1:0] read_data
);//  memory array
    reg [DataWidth-1:0] mem [0:DataDepth-1];
    // Port a Synchronous Write
    always @(posedge write_clk) begin
        if (write_en) begin
            mem[write_addr] = write_data;
        end
    end
    // Port B Synchronous Read 
    always @(posedge read_clk) begin
        if (read_en) begin
            read_data = mem[read_addr];
        end
    end
endmodule
