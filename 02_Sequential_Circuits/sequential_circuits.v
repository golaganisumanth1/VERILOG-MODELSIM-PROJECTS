module sr_ff(
input s,r,clk,
output reg q
);
always@(posedge clk)
begin
if(s==0&&r==0)
q<=q;
else if(s==0&&r==1)
q<=0;
else if (s==1&&r==0)
q<=1;
else
q<=1'bx;
end
endmodule
module d_ff(
input d,clk,
output reg q
);
always@(posedge clk)
begin
q<=d;
end
endmodule
module jk_ff(
input j,k,clk,
output reg q
);
always@(posedge clk)
begin
if(j==0&&k==0)
q<=q;
else if(j==0&&k==1)
q<=0;
else if (j==1&&k==0)
q<=1;
else if (j==1&&k==1)
q<=~q;
end
endmodule
module t_ff(
input t,clk,reset,
output reg q
);
always@(posedge clk)
begin
if(reset)
q<=1'b0;
else
q<=t^q;
end
endmodule
module siso_shft_reg(
input d,clk,
output reg[3:0]q
);
always @(posedge clk)
begin
q[3]<=q[2];
q[2]<=q[1];
q[1]<=q[0];
q[0]<=d;
end
endmodule
module up_counter(
input clk,reset,
output reg [2:0]q
);
always @(posedge clk)
begin 
if(reset)
q<=3'b000;
else
q<=q+1'b1;
end
endmodule
module down_counter(
input clk,reset,
output reg [2:0]q
);
always @(posedge clk)
begin 
if(reset)
q<=3'b111;
else
q<=q-1'b1;
end
endmodule
module up_down_ctrl_counter(
input d,clk,reset,
output reg [2:0]q
);
always @(posedge clk)
begin 


if(reset)
q<=3'b000;
else if(d==0)
q<=q+1'b1;
else if (d==1)
q<=q-1'b1;
end
endmodule
module ring_counter(
input reset,clk,
output reg[3:0]q
);
always @(posedge clk)
begin
if(reset)
q<=4'b1000;
else
begin
q[3]<=q[2];
q[2]<=q[1];
q[1]<=q[0];
q[0]<=q[3];
end
end
endmodule
module johnson_counter(
input reset,clk,
output reg[3:0]q
);
always @(posedge clk)
begin
	if(reset)
		q<=4'b0000;
	else
begin
		q[3]<=q[2];
		q[2]<=q[1];
		q[1]<=q[0];
		q[0]<=~q[3];
end
end
endmodule