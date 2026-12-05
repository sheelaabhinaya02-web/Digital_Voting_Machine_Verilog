`timescale 1ns/1ps

module seven_segment_tb;

reg [2:0] winner;
reg tie;
wire [6:0] segments;

seven_segment uut (
    .winner(winner),
    .tie(tie),
    .segments(segments)
);

initial begin
    $dumpfile("seven_segment.vcd");
    $dumpvars(0, seven_segment_tb);

    tie = 0;

    winner = 3'b001;
    #10;
    winner = 3'b010;
    #10;
    winner = 3'b011;
    #10;
    winner = 3'b100;
    #10;

    tie = 1;
    #10;

    $finish;
end

endmodule