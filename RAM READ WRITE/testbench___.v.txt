RAM READ WRITE
DESIGN CODE:
module ram_dp_generic #(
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

VERIFICATION CODE:
module tb_ram_verify;
    reg         write_clk;
    reg         write_en;
    reg  [7:0]  write_addr;
    reg  [31:0] write_data;
    reg         read_clk;
    reg         read_en;
    reg  [7:0]  read_addr;
    wire [31:0] read_data;
    ram_dp_generic dut (.write_clk  (write_clk),.write_en   (write_en),.write_addr (write_addr),.write_data (write_data),.read_clk   (read_clk),.read_en    (read_en),.read_addr  (read_addr),.read_data  (read_data));
  

    always #5 write_clk = ~write_clk;
    always #5 read_clk  = ~read_clk;
    initial begin
      $monitor("Time=%0t | WE=%b WAddr=%0d WData=%h | RE=%b RAddr=%0d RData=%h", $time, write_en, write_addr, write_data, read_en, read_addr, read_data);
      $dumpfile("dump.vcd");
        $dumpvars;
        write_clk  = 0;
        read_clk   = 0;
        write_en   = 0;
        write_addr = 0;
        write_data = 0;
        read_en    = 0;
        read_addr  = 0;
        #10;write_en   = 1;
        	write_addr = 8'd0;
        	write_data = 32'h00000000;
        	read_en    = 1;
        	read_addr  = 8'd0;
        #10;write_addr = 8'd1;
        	write_data = 32'h00000001;
        	read_addr  = 8'd0;
        #10; write_addr = 8'd2;
        	 write_data = 32'h00000002;
        	 read_addr  = 8'd1;
        #10; write_addr = 8'd3;
        	 write_data = 32'h00000003;
       		 read_addr  = 8'd2;
        #10;write_en   = 0;
        	read_addr  = 8'd3;
  		#10;
        read_en    = 0;
        #10;
        $finish;
    end
endmodule
