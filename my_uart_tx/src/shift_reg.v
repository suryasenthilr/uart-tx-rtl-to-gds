module shift_reg (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       load,
    input  wire       shift,
    input  wire [7:0] data_in,
    output wire       bit_out
);
    reg [7:0] reg_data;

    assign bit_out = reg_data[0];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            reg_data <= 8'd0;
        end else if (load) begin
            reg_data <= data_in;
        end else if (shift) begin
            reg_data <= {1'b0, reg_data[7:1]};
        end
    end
endmodule
