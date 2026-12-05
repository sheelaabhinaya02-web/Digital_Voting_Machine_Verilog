module voting_machine (
    input wire clk,
    input wire reset,
    input wire vote_valid,
    input wire [1:0] candidate,

    output reg [7:0] votes_A,
    output reg [7:0] votes_B,
    output reg [7:0] votes_C,
    output reg [7:0] votes_D
);

    reg previous_vote;

    always @(posedge clk) begin

        if (reset) begin
            votes_A <= 0;
            votes_B <= 0;
            votes_C <= 0;
            votes_D <= 0;
            previous_vote <= 0;
        end

        else begin
            previous_vote <= vote_valid;

            if (vote_valid && !previous_vote) begin

                case (candidate)

                    2'b00: votes_A <= votes_A + 1;
                    2'b01: votes_B <= votes_B + 1;
                    2'b10: votes_C <= votes_C + 1;
                    2'b11: votes_D <= votes_D + 1;

                endcase

            end
        end
    end

endmodule