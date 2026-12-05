// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_pcm_input;

reg clk;
reg reset;
reg signed [15:0] pcm_in;
reg sample_valid;

wire signed [15:0] pcm_out;
wire out_valid;

integer i;
integer samples [0:7];

pcm_input uut (
    .clk(clk),
    .reset(reset),
    .pcm_in(pcm_in),
    .sample_valid(sample_valid),
    .pcm_out(pcm_out),
    .out_valid(out_valid)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Send one PCM sample
task send_sample;
    input integer value;
    begin
        @(negedge clk);
        pcm_in = value;
        sample_valid = 1'b1;

        @(posedge clk);
        #1;

        if (out_valid)
            $display("Input = %0d | Output = %0d | PASS",
                     value, pcm_out);
        else
            $display("Input = %0d | FAIL", value);

        @(negedge clk);
        sample_valid = 1'b0;
    end
endtask

initial begin

    reset = 1'b1;
    pcm_in = 16'sd0;
    sample_valid = 1'b0;

    samples[0] = 100;
    samples[1] = 250;
    samples[2] = -120;
    samples[3] = 450;
    samples[4] = -300;
    samples[5] = 0;
    samples[6] = 32767;
    samples[7] = -32768;

    repeat (2) @(posedge clk);
    @(negedge clk);
    reset = 1'b0;

    $display("Starting PCM Input Module Test");

    for (i = 0; i < 8; i = i + 1)
        send_sample(samples[i]);

    $display("PCM Input Module Test Completed");

    $finish;
end

endmodule
