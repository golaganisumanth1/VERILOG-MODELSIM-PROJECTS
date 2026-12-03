module test_bench;

reg s,r,d,j,k,t,clk,reset,serial_in;
wire q_sr,q_d,q_jk,q_t;
wire [3:0] q_siso,q_ring,q_johnson;
wire [2:0] q_up,q_down,q_up_down;

sr_ff sr_ff_dut(
.s(s),
.r(r),
.clk(clk),
.q(q_sr));

d_ff d_ff_dut(
.d(d),
.clk(clk),
.q(q_d));

jk_ff jk_ff_dut(
.j(j),
.k(k),
.clk(clk),
.q(q_jk));

t_ff t_ff_dut(
.t(t),
.clk(clk),
.reset(reset),
.q(q_t));

siso_shft_reg siso_dut(
.d(serial_in),
.clk(clk),
.q(q_siso));

up_counter up_dut(
.clk(clk),
.reset(reset),
.q(q_up));

down_counter down_dut(
.clk(clk),
.reset(reset),
.q(q_down));

up_down_ctrl_counter up_down_dut(
.d(d),
.clk(clk),
.reset(reset),
.q(q_up_down));

ring_counter ring_dut(
.reset(reset),
.clk(clk),
.q(q_ring));

johnson_counter johnson_dut(
.reset(reset),
.clk(clk),
.q(q_johnson));

always #5 clk=~clk;

initial
begin
    clk=0;
    s=0; r=0; d=0; j=0; k=0; t=0;
    reset=1;
    serial_in=0;

    #10;
    reset=0;

    s=0; r=0; d=0; j=0; k=0; t=0;
    serial_in=1;

    #10;
    s=0; r=1; d=1; j=0; k=1; t=1;
    serial_in=0;

    #10;
    s=1; r=0; d=0; j=1; k=0; t=0;
    serial_in=1;

    #10;
    s=1; r=1; d=1; j=1; k=1; t=1;
    serial_in=1;

    #10;
    d=0;

    #40;
    d=1;

    #40;
    serial_in=0;

    #40;
    $finish;
end

always @(posedge clk)
begin
    #1;
    $display("q_sr=%b q_d=%b q_jk=%b q_t=%b",q_sr,q_d,q_jk,q_t);
    $display("q_siso=%b",q_siso);
    $display("q_up=%b q_down=%b q_up_down=%b",q_up,q_down,q_up_down);
    $display("q_ring=%b q_johnson=%b",q_ring,q_johnson);
end

endmodule
