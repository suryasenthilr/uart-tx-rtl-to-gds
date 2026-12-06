module baud_counter (
    input  wire clk,
    input  wire rst_n,
    input  wire enable,
    output wire tick
);
    reg [3:0] count;

    assign tick = enable && (count == 4'd15);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 4'd0;
        end else if (enable) begin
            count <= count + 4'd1;
        end else begin
            count <= 4'd0;
        end
    end
endmodule
