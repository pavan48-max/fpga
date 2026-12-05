module pcm_input_register (
    input  wire               clk,
    input  wire               rst,
    input  wire               valid_in,
    input  wire signed [15:0] sample_in,
    output reg                valid_out,
    output reg  signed [15:0] sample_out
);

always @(posedge clk or posedge rst) begin
    if (rst) begin
        sample_out <= 16'sd0;
        valid_out  <= 1'b0;
    end
    else begin
        valid_out <= valid_in;
        if (valid_in)
            sample_out <= sample_in;
    end
end

endmodule
