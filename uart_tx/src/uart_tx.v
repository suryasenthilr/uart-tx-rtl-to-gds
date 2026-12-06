module uart_tx #(
    parameter CLKS_PER_BIT = 16
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       tx_start,
    input  wire [7:0] tx_data,
    output reg        tx,
    output wire       tx_busy
);

    localparam [1:0] STATE_IDLE  = 2'd0;
    localparam [1:0] STATE_START = 2'd1;
    localparam [1:0] STATE_DATA  = 2'd2;
    localparam [1:0] STATE_STOP  = 2'd3;

    reg [1:0] state;
    reg [3:0] clk_cnt;
    reg [2:0] bit_idx;
    reg [7:0] shift_reg;

    assign tx_busy = (state != STATE_IDLE);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= STATE_IDLE;
            clk_cnt   <= 4'd0;
            bit_idx   <= 3'd0;
            shift_reg <= 8'd0;
            tx        <= 1'b1; // UART line idles HIGH
        end else begin
            case (state)
                STATE_IDLE: begin
                    tx      <= 1'b1;
                    clk_cnt <= 4'd0;
                    bit_idx <= 3'd0;
                    if (tx_start) begin
                        shift_reg <= tx_data;
                        state     <= STATE_START;
                    end
                end

                STATE_START: begin
                    tx <= 1'b0; // Start bit is LOW
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt <= 4'd0;
                        state   <= STATE_DATA;
                    end else begin
                        clk_cnt <= clk_cnt + 4'd1;
                    end
                end

                STATE_DATA: begin
                    tx <= shift_reg[0]; // LSB first
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt   <= 4'd0;
                        shift_reg <= {1'b0, shift_reg[7:1]};
                        if (bit_idx == 3'd7) begin
                            bit_idx <= 3'd0;
                            state   <= STATE_STOP;
                        end else begin
                            bit_idx <= bit_idx + 3'd1;
                        end
                    end else begin
                        clk_cnt <= clk_cnt + 4'd1;
                    end
                end

                STATE_STOP: begin
                    tx <= 1'b1; // Stop bit is HIGH
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt <= 4'd0;
                        state   <= STATE_IDLE;
                    end else begin
                        clk_cnt <= clk_cnt + 4'd1;
                    end
                end

                default: state <= STATE_IDLE;
            endcase
        end
    end

endmodule
