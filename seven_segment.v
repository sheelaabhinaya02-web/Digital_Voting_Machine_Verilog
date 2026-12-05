module seven_segment (
    input wire [2:0] winner,
    input wire tie,
    output reg [6:0] segments
);

always @(*) begin
    if (tie)
        segments = 7'b0000001; // -
    else begin
        case (winner)
            3'b001: segments = 7'b0001000; // A
            3'b010: segments = 7'b0100100; // B
            3'b011: segments = 7'b0110000; // C
            3'b100: segments = 7'b0011000; // D
            default: segments = 7'b1111111; // Blank
        endcase
    end
end

endmodule