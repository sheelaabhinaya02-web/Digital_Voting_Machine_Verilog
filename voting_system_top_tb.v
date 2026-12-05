
`timescale 1ns/1ps

module voting_system_top_tb;

    reg clk;
    reg reset;
    reg vote_valid;
    reg [1:0] candidate;

    wire [7:0] votes_A, votes_B, votes_C, votes_D;
    wire [2:0] winner;
    wire tie;

    voting_system_top DUT (
        .clk(clk),
        .reset(reset),
        .vote_valid(vote_valid),
        .candidate(candidate),
        .votes_A(votes_A),
        .votes_B(votes_B),
        .votes_C(votes_C),
        .votes_D(votes_D),
        .winner(winner),
        .tie(tie)
    );

    always #5 clk = ~clk;

    task cast_vote(input [1:0] c);
    begin
        @(negedge clk);
        candidate = c;
        vote_valid = 1;

        @(negedge clk);
        vote_valid = 0;
    end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        vote_valid = 0;
        candidate = 0;

        repeat(2) @(negedge clk);
        reset = 0;

        cast_vote(0);
        cast_vote(0);
        cast_vote(1);
        cast_vote(2);
        cast_vote(3);

        #10;

        $display("INTEGRATION TEST RESULTS");
        $display("A = %d", votes_A);
        $display("B = %d", votes_B);
        $display("C = %d", votes_C);
        $display("D = %d", votes_D);
        $display("Winner = %b", winner);
        $display("Tie = %b", tie);

        $finish;
    end

endmodule
