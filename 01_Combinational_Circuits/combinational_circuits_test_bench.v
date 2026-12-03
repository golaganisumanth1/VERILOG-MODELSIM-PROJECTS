
module test_bench;

reg a,b,cin,bin,c,d,s,s1,s2;
reg d0,d1,d2,d3;

wire sum,carry,diff,borrow;
wire fa_sum,fa_carry,fs_diff,fs_borrow;
wire mux2_y,mux4_y;
wire demux_y0,demux_y1;
wire enc_y0,enc_y1;
wire dec_y0,dec_y1,dec_y2,dec_y3;
wire agb,aeb,alb;

half_adder half_adder_dut(
.a(a),.b(b),.carry(carry),.sum(sum)
);

full_adder full_adder_dut(
.a(a),.b(b),.cin(cin),.carry(fa_carry),.sum(fa_sum)
);

half_subtractor half_subtractor_dut(
.a(a),.b(b),.carry(borrow),.diff(diff)
);

full_subtractor full_subtractor_dut(
.a(a),.b(b),.bin(bin),.carry(fs_borrow),.diff(fs_diff)
);

mux_2_1 mux2_dut(
.a(a),.b(b),.s(s),.y(mux2_y)
);

mux_4_1 mux4_dut(
.a(a),.b(b),.c(c),.d(d),
.s1(s1),.s2(s2),.y(mux4_y)
);

demux_1_2 demux_dut(
.d(a),.s(s),.y0(demux_y0),.y1(demux_y1)
);

encoder_4_2 encoder_dut(
.d0(d0),.d1(d1),.d2(d2),.d3(d3),
.y0(enc_y0),.y1(enc_y1)
);

decoder_2_4 decoder_dut(
.a(a),.b(b),
.y0(dec_y0),.y1(dec_y1),.y2(dec_y2),.y3(dec_y3)
);

bit_comparator comparator_dut(
.a(a),.b(b),.agb(agb),.aeb(aeb),.alb(alb)
);

initial begin

a=0; b=0;
#5;
$display("A=%b B=%b | HA Sum=%b Carry=%b | HS Diff=%b Borrow=%b | DEC=%b%b%b%b | COMP=%b%b%b",
a,b,sum,carry,diff,borrow,dec_y3,dec_y2,dec_y1,dec_y0,agb,aeb,alb);

a=0; b=1;
#5;
$display("A=%b B=%b | HA Sum=%b Carry=%b | HS Diff=%b Borrow=%b | DEC=%b%b%b%b | COMP=%b%b%b",
a,b,sum,carry,diff,borrow,dec_y3,dec_y2,dec_y1,dec_y0,agb,aeb,alb);

a=1; b=0;
#5;
$display("A=%b B=%b | HA Sum=%b Carry=%b | HS Diff=%b Borrow=%b | DEC=%b%b%b%b | COMP=%b%b%b",
a,b,sum,carry,diff,borrow,dec_y3,dec_y2,dec_y1,dec_y0,agb,aeb,alb);

a=1; b=1;
#5;
$display("A=%b B=%b | HA Sum=%b Carry=%b | HS Diff=%b Borrow=%b | DEC=%b%b%b%b | COMP=%b%b%b",
a,b,sum,carry,diff,borrow,dec_y3,dec_y2,dec_y1,dec_y0,agb,aeb,alb);

a=0; b=0; cin=0;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=0; b=0; cin=1;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=0; b=1; cin=0;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=0; b=1; cin=1;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=1; b=0; cin=0;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=1; b=0; cin=1;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=1; b=1; cin=0;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=1; b=1; cin=1;
#5;
$display("FA A=%b B=%b Cin=%b Sum=%b Carry=%b",a,b,cin,fa_sum,fa_carry);

a=0; b=0; bin=0;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=0; b=0; bin=1;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=0; b=1; bin=0;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=0; b=1; bin=1;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=1; b=0; bin=0;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=1; b=0; bin=1;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=1; b=1; bin=0;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=1; b=1; bin=1;
#5;
$display("FS A=%b B=%b Bin=%b Diff=%b Borrow=%b",a,b,bin,fs_diff,fs_borrow);

a=1; b=0; c=0; d=0; s1=0; s2=0;
#5;
$display("MUX4=%b",mux4_y);

a=0; b=1; c=0; d=0; s1=0; s2=1;
#5;
$display("MUX4=%b",mux4_y);

a=0; b=0; c=1; d=0; s1=1; s2=0;
#5;
$display("MUX4=%b",mux4_y);

a=0; b=0; c=0; d=1; s1=1; s2=1;
#5;
$display("MUX4=%b",mux4_y);

a=0; b=1; s=0;
#5;
$display("MUX2=%b",mux2_y);

a=1; b=0; s=0;
#5;
$display("MUX2=%b",mux2_y);

a=0; b=1; s=1;
#5;
$display("MUX2=%b",mux2_y);

a=1; b=0; s=1;
#5;
$display("MUX2=%b",mux2_y);

a=0; s=0;
#5;
$display("DEMUX=%b%b",demux_y1,demux_y0);

a=0; s=1;
#5;
$display("DEMUX=%b%b",demux_y1,demux_y0);

a=1; s=0;
#5;
$display("DEMUX=%b%b",demux_y1,demux_y0);

a=1; s=1;
#5;
$display("DEMUX=%b%b",demux_y1,demux_y0);

d0=1; d1=0; d2=0; d3=0;
#5;
$display("ENCODER=%b%b",enc_y1,enc_y0);

d0=0; d1=1; d2=0; d3=0;
#5;
$display("ENCODER=%b%b",enc_y1,enc_y0);

d0=0; d1=0; d2=1; d3=0;
#5;
$display("ENCODER=%b%b",enc_y1,enc_y0);

d0=0; d1=0; d2=0; d3=1;
#5;
$display("ENCODER=%b%b",enc_y1,enc_y0);

$finish;
end

endmodule
