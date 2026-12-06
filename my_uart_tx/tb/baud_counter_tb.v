`timescale 1ns/1ps

module baud_counter_tb;
    reg  clk    = 0;
    reg  rst_n  = 0;
    reg  enable = 0;
    wire tick;

    baud_counter dut (
        .clk    (clk),
        .rst_n  (rst_n),
        .enable (enable),
        .tick   (tick)
    );

    always #5 clk = ~clk; // 10 ns clock (100 MHz)

    integer cycle;

    initial begin
        $display("cycle | rst_n | enable | count | tick");
        $display("------+-------+--------+-------+-----");

        // Hold reset low for 2 clock cycles
        rst_n = 0; enable = 0;
        repeat (2) @(posedge clk);

        // Release reset and turn enable ON
        @(negedge clk);
        rst_n  = 1;
        enable = 1;

        for (cycle = 0; cycle < 18; cycle = cycle + 1) begin
            @(posedge clk);
            #1; // wait 1ns after clock edge so we see the updated value
            $display("  %2d  |   %b   |   %b    |  %2d   |  %b",
                     cycle, rst_n, enable, dut.count, tick);
        end

        $finish;
    end
endmodule
