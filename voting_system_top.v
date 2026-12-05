module voting_system_top (
    input wire clk,
    input wire reset,
    input wire vote_valid,
    input wire [1:0] candidate,

    output wire [7:0] votes_A,
    output wire [7:0] votes_B,
    output wire [7:0] votes_C,
    output wire [7:0] votes_D,

    output wire [2:0] winner,
    output wire tie
);

    voting_machine VM (
        .clk(clk),
        .reset(reset),
        .vote_valid(vote_valid),
        .candidate(candidate),
        .votes_A(votes_A),
        .votes_B(votes_B),
        .votes_C(votes_C),
        .votes_D(votes_D)
    );

    winner_detector WD (
        .votes_A(votes_A),
        .votes_B(votes_B),
        .votes_C(votes_C),
        .votes_D(votes_D),
        .winner(winner),
        .tie(tie)
    );

endmodule