module clk_divider_tb;

    parameter DIV = 10;

    reg clk;
    reg rst;
    wire clk_out;

    // Instantiate the DUT
    clk_divider #(.DIV(DIV)) uut (
        .clk(clk),
        .rst(rst),
        .clk_out(clk_out)
    );

    // Clock generation (10 ns period = 100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        rst = 1;
        #20;
        rst = 0;

        // Run simulation
        #300;

        $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time=%0t | rst=%b | count=%0d | clk=%b | clk_out=%b",
                  $time, rst, uut.count, clk, clk_out);
    end

    // Generate waveform
    initial begin
        $dumpfile("clock_divider.vcd");
        $dumpvars(0, tb_clock_divider);
    end

endmodule