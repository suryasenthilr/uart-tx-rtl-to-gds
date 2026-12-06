`timescale 1ns/1ps

module shift_reg_tb;
    reg        clk     = 0;
    reg        rst_n   = 0;
    reg        load    = 0;
    reg        shift   = 0;
    reg  [7:0] data_in = 8'h00;
    wire       bit_out;

    shift_reg dut (
        .clk     (clk),
        .rst_n   (rst_n),
        .load    (load),
        .shift   (shift),
        .data_in (data_in),
        .bit_out (bit_out)
    );

    always #5 clk = ~clk;

    integer i;

    initial begin
        // Reset
        rst_n = 0; load = 0; shift = 0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1;

        // Load 'A' = 8'b0100_0001
        data_in = 8'b0100_0001;
        load    = 1;
        @(posedge clk); #1;
        $display("Loaded  : reg_data = %b | bit_out = %b", dut.reg_data, bit_out);

        // Shift 8 times, 1 bit per clock
        @(negedge clk);
        load  = 0;
        shift = 1;
        for (i = 0; i < 8; i = i + 1) begin
            $display("Bit %0d   : reg_data = %b | bit_out = %b", i, dut.reg_data, bit_out);
            @(posedge clk); #1;
        end

        $finish;
    end
endmodule
