// Code your design here

`timescale 1ns/1ps

module voice_detector (
    input [15:0] score,
    input [15:0] threshold,
    output reg fake_voice
);

always @(*) begin
    if (score >= threshold)
        fake_voice = 1'b1;
    else
        fake_voice = 1'b0;
end

endmodule

