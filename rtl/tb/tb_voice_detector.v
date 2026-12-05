
module testbench;

reg [15:0] score;
reg [15:0] threshold;
wire fake_voice;

voice_detector uut (
    .score(score),
    .threshold(threshold),
    .fake_voice(fake_voice)
);

initial begin

    $display("Starting simulation");

    threshold = 16'd100;

    score = 16'd50;
    #10;
    $display("Score=%d Output=%b", score, fake_voice);

    score = 16'd100;
    #10;
    $display("Score=%d Output=%b", score, fake_voice);

    score = 16'd150;
    #10;
    $display("Score=%d Output=%b", score, fake_voice);

    $finish;

end

endmodule

