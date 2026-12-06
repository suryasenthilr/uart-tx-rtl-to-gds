`timescale 1ns/1ps

module uart_tx_tb;
    localparam CLKS_PER_BIT = 16;

    reg        clk = 0;
    reg        rst_n = 0;
    reg        tx_start = 0;
    reg  [7:0] tx_data = 8'h00;
    wire       tx;
    wire       tx_busy;

    uart_tx #(.CLKS_PER_BIT(CLKS_PER_BIT)) dut (
        .clk      (clk),
        .rst_n    (rst_n),
        .tx_start (tx_start),
        .tx_data  (tx_data),
        .tx       (tx),
        .tx_busy  (tx_busy)
    );

    always #5 clk = ~clk; // 100 MHz clock (10 ns period)

    integer i;
    reg [7:0] rx_byte;

    task send_and_check(input [7:0] byte_to_send);
        begin
            @(negedge clk);
            tx_data  = byte_to_send;
            tx_start = 1'b1;
            @(negedge clk);
            tx_start = 1'b0;

            // Wait for start bit (tx goes low)
            @(negedge tx);
            // Sample in the middle of the start bit
            repeat (CLKS_PER_BIT / 2) @(posedge clk);
            if (tx !== 1'b0) begin
                $display("FAIL: Expected start bit 0, got %b", tx);
                $finish(1);
            end

            // Sample 8 data bits (LSB first)
            for (i = 0; i < 8; i = i + 1) begin
                repeat (CLKS_PER_BIT) @(posedge clk);
                rx_byte[i] = tx;
            end

            // Sample stop bit
            repeat (CLKS_PER_BIT) @(posedge clk);
            if (tx !== 1'b1) begin
                $display("FAIL: Expected stop bit 1, got %b", tx);
                $finish(1);
            end

            if (rx_byte !== byte_to_send) begin
                $display("FAIL: Sent 0x%02h, received 0x%02h", byte_to_send, rx_byte);
                $finish(1);
            end else begin
                $display("PASS: Verified UART frame for 0x%02h ('%c')", byte_to_send, byte_to_send);
            end

            // Wait until idle
            wait (!tx_busy);
            repeat (4) @(posedge clk);
        end
    endtask

    initial begin
        $dumpfile("uart_tx_tb.vcd");
        $dumpvars(0, uart_tx_tb);

        rst_n = 0;
        repeat (4) @(posedge clk);
        rst_n = 1;
        repeat (2) @(posedge clk);

        send_and_check(8'h41); // 'A'
        send_and_check(8'hA5); // alternating bits

        $display("ALL TESTS PASSED!");
        $finish(0);
    end
endmodule
