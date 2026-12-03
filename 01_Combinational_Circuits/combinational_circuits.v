module half_adder(
input a,b,
output carry,sum);
assign carry = a&b;
assign sum =a^b;
endmodule
module full_adder(
input a,b,cin,
output carry,sum);
assign carry = (a&b)|(a&cin)|(b&cin);
assign sum =a^b^cin;
endmodule
module half_subtractor(
input a,b,
output carry,diff);
assign carry = (~a)&b;
assign diff =a^b;
endmodule
module full_subtractor(
input a,b,bin,
output carry,diff);
assign carry = ((~a)&b)|((~a)&bin)|(b&bin);
assign diff =a^b^bin;
endmodule
module mux_2_1(
input a,b,s,
output y);
assign y = ((~s)&a)|(s&b);
endmodule
module mux_4_1(
input a,b,c,d,s1,s2,
output y);
assign y = ((~s1)&(~s2)&a)|((~s1)&s2&b)|(s1&(~s2)&c)|(s1&s2&d);
endmodule
module demux_1_2(
input d,s,
output y0,y1);
assign y0=d&(~s),y1=d&s;
endmodule
module encoder_4_2(
input d0,d1,d2,d3,
output y0,y1);
assign y1=d2|d3,y0=d1|d3;
endmodule
module decoder_2_4(
input a,b,
output y0,y1,y2,y3);
assign y0=(~a)&(~b),y1=(~a)&b,y2=a&(~b),y3=a&b;
endmodule
module bit_comparator(
input a,b,
output agb,aeb,alb);
assign agb =a&(~b),aeb = ~(a^b),alb = (~a)&b;
endmodule