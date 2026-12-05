// Code your design here
`timescale 1ns/1ps

module pcm_input (
    input clk,
    input reset,
    input signed [15:0] pcm_in,
    input sample_valid,

    output reg signed [15:0] pcm_out,
    output reg out_valid
);

always @(posedge clk) begin

    if (reset) begin
        pcm_out <= 16'sd0;
        out_valid <= 1'b0;
    end

    else begin
        out_valid <= 1'b0;

        if (sample_valid) begin
            pcm_out <= pcm_in;
            out_valid <= 1'b1;
        end
    end

end

endmodule
