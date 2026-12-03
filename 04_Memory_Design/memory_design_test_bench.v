module test_bench;
reg clk,reset;
reg [7:0] data_in;
reg [2:0] addr;
reg we;
wire [7:0] data_out;
basic_ram basic_ram_dut(
.clk(clk),
.reset(reset),
.data_in(data_in),
.addr(addr),
.we(we),
.data_out(data_out)
);
initial begin 
clk = 0;
end

always #5 clk=~clk;
 initial begin 
    reset = 1;
    we = 0;
    addr = 0;
    data_in = 0;
#10;
reset = 0;
we = 1;
addr = 3'b010;
data_in=8'd50;
#10;
reset = 0;
we = 0;
addr = 3'b010;
#10;
 $display("read data = %d", data_out);
#10;
$finish;
end
endmodule


