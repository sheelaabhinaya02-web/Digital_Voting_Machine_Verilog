`timescale 1ns/1ps

module voting_machine_tb;

    reg clk;
    reg reset;
    reg vote_valid;
    reg [1:0] candidate;

    wire [7:0] votes_A;
    wire [7:0] votes_B;
    wire [7:0] votes_C;
    wire [7:0] votes_D;

    voting_machine uut (
        .clk(clk),
        .reset(reset),
        .vote_valid(vote_valid),
        .candidate(candidate),
        .votes_A(votes_A),
        .votes_B(votes_B),
        .votes_C(votes_C),
        .votes_D(votes_D)
    );

    always #5 clk = ~clk;

    task cast_vote;
        input [1:0] cand;
        begin
            @(negedge clk);
            candidate = cand;
            vote_valid = 1;

            @(negedge clk);
            vote_valid = 0;
        end
    endtask

    initial begin

        $dumpfile("voting.vcd");
        $dumpvars(0, voting_machine_tb);

        clk = 0;
        reset = 1;
        vote_valid = 0;
        candidate = 0;

        repeat(2) @(negedge clk);
        reset = 0;

        // Cast votes
        cast_vote(2'b00);
        cast_vote(2'b00);
        cast_vote(2'b01);
        cast_vote(2'b10);
        cast_vote(2'b11);

        repeat(2) @(negedge clk);

        $display("--------------------------------");
        $display("       VOTING RESULTS");
        $display("--------------------------------");
        $display("Candidate A = %d", votes_A);
        $display("Candidate B = %d", votes_B);
        $display("Candidate C = %d", votes_C);
        $display("Candidate D = %d", votes_D);
        $display("--------------------------------");

        $finish;

    end

endmodule