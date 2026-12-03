
module test_bench;

reg clk, reset, start;
reg [3:0] a, b;
reg [2:0] drink_id;
reg select_signal;

wire [2:0] show;
wire valid, invalid;

vending_machine dut(
    .clk(clk),
    .reset(reset),
    .start(start),
    .a(a),
    .b(b),
    .drink_id(drink_id),
    .select_signal(select_signal),
    .show(show),
    .valid(valid),
    .invalid(invalid)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    start = 0;
    select_signal = 0;
    drink_id = 3'b011;
    a = 0;
    b = 0;

    #20 reset = 0;
    #10 start = 1;
    #10 start = 0;
    #20 select_signal = 1;
    #10 select_signal = 0;
    #20 a = 4'd5;
        b = 4'd5;
    #20 a = 0;
        b = 0;
    #20;

    $display("Selected drink = %b", show);
    $display("Drink 3 remaining stock = %d", dut.stock[3]);

    #20 $finish;
end

initial begin
    $monitor("Time=%0t State=%b Drink=%b A=%d B=%d Valid=%b Invalid=%b Show=%b",
    $time, dut.state, drink_id, a, b, valid, invalid, show);
end

endmodule

