module basic_ram(
input [2:0]addr,
input clk,reset,
input  we,
input [7:0]data_in,
output reg [7:0]data_out
);
reg [7:0] mem [0:7];
integer i;
always @(posedge clk)
begin
if(reset)
begin
for(i=0;i<8;i=i+1)
mem[i]<=8'b00000000;
end
else if (we)
mem[addr]<=data_in;
else 
data_out <=mem[addr];
end
endmodule