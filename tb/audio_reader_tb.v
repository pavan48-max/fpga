`timescale 1ns/1ps

module audio_reader_tb;

reg               clk;
reg               rst;
reg               valid_in;
reg  signed [15:0] sample_in;

wire              valid_out;
wire signed [15:0] sample_out;

reg  [15:0] sample_memory [0:12];

integer i;

pcm_input_register dut (
    .clk(clk),
    .rst(rst),
    .valid_in(valid_in),
    .sample_in(sample_in),
    .valid_out(valid_out),
    .sample_out(sample_out)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("audio_reader.vcd");
    $dumpvars(0, audio_reader_tb);

    clk = 0;
    rst = 1;
    valid_in = 0;
    sample_in = 0;

    $readmemh("vectors/audio_samples.hex", sample_memory);

    #20;
    rst = 0;

    for (i = 0; i < 13; i = i + 1) begin
        @(negedge clk);
        sample_in = $signed(sample_memory[i]);
        valid_in = 1;

        @(negedge clk);
        valid_in = 0;
    end

    #30;
    $finish;
end

always @(negedge clk) begin
    if (valid_out) begin
        $display("PCM OUTPUT = %0d", sample_out);
    end
end

endmodule
