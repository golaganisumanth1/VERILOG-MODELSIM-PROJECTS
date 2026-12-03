module test_bench;
reg a,b;
wire and_y,or_y,not_y,xor_y,xnor_y,nand_y,nor_y;
and_gate and_dut(
.a(a),
.b(b),
.y(and_y));
or_gate or_dut(
.a(a),
.b(b),
.y(or_y));
not_gate not_dut(
.a(a),
.y(not_y));
xor_gate xor_dut(
.a(a),
.b(b),
.y(xor_y));
xnor_gate xnor_dut(
.a(a),
.b(b),
.y(xnor_y));
nand_gate nand_dut(
.a(a),
.b(b),
.y(nand_y));
nor_gate nor_dut(
.a(a),
.b(b),
.y(nor_y));
initial begin

a=0;
b=0;
#5
$display("result and_y=%b,or_y=%b,not_y=%b,xor_y=%b,xnor_y=%b,nand_y=%b,nor_y=%b",and_y,or_y,not_y,xor_y,xnor_y,nand_y,nor_y);
a=0;
b=1;
#5
$display("result and_y=%b,or_y=%b,not_y=%b,xor_y=%b,xnor_y=%b,nand_y=%b,nor_y=%b",and_y,or_y,not_y,xor_y,xnor_y,nand_y,nor_y);
a=1;
b=0;
#5
$display("result and_y=%b,or_y=%b,not_y=%b,xor_y=%b,xnor_y=%b,nand_y=%b,nor_y=%b",and_y,or_y,not_y,xor_y,xnor_y,nand_y,nor_y);
a=1;
b=1;
#5
$display("result and_y=%b,or_y=%b,not_y=%b,xor_y=%b,xnor_y=%b,nand_y=%b,nor_y=%b",and_y,or_y,not_y,xor_y,xnor_y,nand_y,nor_y);
$finish;
end 
endmodule
