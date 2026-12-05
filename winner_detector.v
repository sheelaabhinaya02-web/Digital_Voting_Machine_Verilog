module winner_detector (
    input wire [7:0] votes_A,
    input wire [7:0] votes_B,
    input wire [7:0] votes_C,
    input wire [7:0] votes_D,

    output reg [2:0] winner,
    output reg tie
);

always @(*) begin

    winner = 3'b000;
    tie = 0;

    if ((votes_A == votes_B) &&
        (votes_A == votes_C) &&
        (votes_A == votes_D)) begin
        tie = 1;
    end

    else if ((votes_A >= votes_B) &&
             (votes_A >= votes_C) &&
             (votes_A >= votes_D)) begin
        winner = 3'b001;
    end

    else if ((votes_B >= votes_A) &&
             (votes_B >= votes_C) &&
             (votes_B >= votes_D)) begin
        winner = 3'b010;
    end

    else if ((votes_C >= votes_A) &&
             (votes_C >= votes_B) &&
             (votes_C >= votes_D)) begin
        winner = 3'b011;
    end

    else begin
        winner = 3'b100;
    end

end

endmodule