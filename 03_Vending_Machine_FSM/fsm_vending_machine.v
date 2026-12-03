module vending_machine(
input clk,reset,start,
input  [3:0]a,
input  [3:0]b,
input  [2:0]drink_id,
input select_signal,
output reg [2:0]show,
output reg valid,invalid
);

parameter idle = 3'b000;
parameter display = 3'b001;
parameter select = 3'b010;
parameter payment = 3'b011;
parameter result = 3'b100;
parameter check_stock = 3'b101;

reg [2:0] state;
reg [2:0] next_state;
reg [3:0]stock[0:7];
always @(*)
begin 
if(a==4'b1010&&b==4'b0000)
begin
valid = 1;
invalid = 0;
end
else if(a==3'b101&&b==3'b101)
begin
valid = 1;
invalid = 0;
end
else if(a==4'b0000&&b==4'b0000)
begin
valid = 0;
invalid = 0;
end
else
begin
 invalid = 1;
valid =0;
end
end
always @(posedge clk)
begin
 if(reset)
    state<=idle;
 else
    state<=next_state;
end

always @(*)
 begin 
next_state = state;
show = 3'b000;
  case(state)
   idle:
     begin
	if(start)
		next_state=display;
	else 
		next_state = idle;
      end
   display:
     begin
	next_state = select;
      end
   select:
begin 
if(select_signal)
next_state = check_stock;
else 
next_state = select;
end
check_stock:
begin
    if(stock[drink_id] > 0)
        next_state = payment;
    else
        next_state = idle;
end
 payment:
     begin
if(valid)
	next_state = result;
else if (invalid)
next_state = idle;
else
next_state = payment;

      end
 result:
     begin
	show = drink_id;
	next_state = idle;
      end
default:
    next_state = idle;
 endcase
end

always @(posedge clk)
begin
    if(reset)
    begin
         stock[0] <= 4'd5;
        stock[1] <= 4'd5;
        stock[2] <= 4'd5;
        stock[3] <= 4'd5;
        stock[4] <= 4'd5;
        stock[5] <= 4'd5;
        stock[6] <= 4'd5;
        stock[7] <= 4'd5;
    end
else if(state == result && stock[drink_id] > 0)
    begin
        stock[drink_id] <= stock[drink_id] - 1'b1;
    end
end
endmodule