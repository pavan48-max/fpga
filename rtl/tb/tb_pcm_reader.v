`timescale 1ns/1ps

module tb_pcm_reader;

integer samples [0:7];
integer i;

initial begin

    // PCM audio sample values
    samples[0] = 100;
    samples[1] = 250;
    samples[2] = -120;
    samples[3] = 450;
    samples[4] = -300;
    samples[5] = 0;
    samples[6] = 32767;
    samples[7] = -32768;

    $display("================================");
    $display("       PCM AUDIO SAMPLE TEST");
    $display("================================");

    for (i = 0; i < 8; i = i + 1) begin
        $display("Sample %0d = %0d", i, samples[i]);
    end

    $display("================================");
    $display("PCM TEST COMPLETED");
    $finish;

end

endmodule
