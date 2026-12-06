module uart_tx (clk,
    rst_n,
    tx,
    tx_busy,
    tx_start,
    tx_data,
    VSS,
    VDD);
 input clk;
 input rst_n;
 output tx;
 output tx_busy;
 input tx_start;
 input [7:0] tx_data;
 inout VSS;
 inout VDD;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _042_;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire [3:0] _041_;
 wire [2:0] bit_idx;
 wire [3:0] clk_cnt;
 wire [7:0] shift_reg;
 wire [1:0] state;

 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_0 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_1 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_2 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_16 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_17 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_18 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_19 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_20 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_21 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_22 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_23 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_24 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_3 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_4 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_5 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_6 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_7 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_8 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_10 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_11 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_12 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_13 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_14 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_15 ();
 sky130_fd_sc_hd__and3_1 _043_ (.A(clk_cnt[1]),
    .B(clk_cnt[2]),
    .C(clk_cnt[0]),
    .X(_013_));
 sky130_fd_sc_hd__and4_1 _044_ (.A(clk_cnt[1]),
    .B(clk_cnt[2]),
    .C(clk_cnt[3]),
    .D(clk_cnt[0]),
    .X(_014_));
 sky130_fd_sc_hd__nand4_1 _045_ (.A(clk_cnt[1]),
    .B(clk_cnt[2]),
    .C(clk_cnt[3]),
    .D(clk_cnt[0]),
    .Y(_015_));
 sky130_fd_sc_hd__nand3_1 _046_ (.A(bit_idx[0]),
    .B(bit_idx[1]),
    .C(bit_idx[2]),
    .Y(_016_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _047_ (.A(state[1]),
    .SLEEP(state[0]),
    .X(_017_));
 sky130_fd_sc_hd__and2_0 _048_ (.A(_014_),
    .B(_017_),
    .X(_018_));
 sky130_fd_sc_hd__nand2_1 _049_ (.A(_014_),
    .B(_017_),
    .Y(_019_));
 sky130_fd_sc_hd__nor2_1 _050_ (.A(state[0]),
    .B(state[1]),
    .Y(_020_));
 sky130_fd_sc_hd__clkinv_1 _051_ (.A(_020_),
    .Y(tx_busy));
 sky130_fd_sc_hd__nor3b_1 _052_ (.A(state[0]),
    .B(state[1]),
    .C_N(tx_start),
    .Y(_021_));
 sky130_fd_sc_hd__a21oi_1 _053_ (.A1(_014_),
    .A2(_017_),
    .B1(_021_),
    .Y(_022_));
 sky130_fd_sc_hd__a21oi_1 _054_ (.A1(state[0]),
    .A2(_015_),
    .B1(_021_),
    .Y(_023_));
 sky130_fd_sc_hd__o21ai_0 _055_ (.A1(_016_),
    .A2(_019_),
    .B1(_023_),
    .Y(_000_));
 sky130_fd_sc_hd__nand2_1 _056_ (.A(state[1]),
    .B(_015_),
    .Y(_024_));
 sky130_fd_sc_hd__nand2_1 _057_ (.A(state[0]),
    .B(state[1]),
    .Y(_025_));
 sky130_fd_sc_hd__nand2_1 _058_ (.A(_014_),
    .B(_025_),
    .Y(_026_));
 sky130_fd_sc_hd__o21ai_0 _059_ (.A1(_020_),
    .A2(_026_),
    .B1(_024_),
    .Y(_001_));
 sky130_fd_sc_hd__and2_0 _060_ (.A(tx_data[0]),
    .B(_021_),
    .X(_027_));
 sky130_fd_sc_hd__a221o_1 _061_ (.A1(shift_reg[1]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[0]),
    .C1(_027_),
    .X(_002_));
 sky130_fd_sc_hd__and2_0 _062_ (.A(tx_data[1]),
    .B(_021_),
    .X(_028_));
 sky130_fd_sc_hd__a221o_1 _063_ (.A1(shift_reg[2]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[1]),
    .C1(_028_),
    .X(_003_));
 sky130_fd_sc_hd__and2_0 _064_ (.A(tx_data[2]),
    .B(_021_),
    .X(_029_));
 sky130_fd_sc_hd__a221o_1 _065_ (.A1(shift_reg[3]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[2]),
    .C1(_029_),
    .X(_004_));
 sky130_fd_sc_hd__and2_0 _066_ (.A(tx_data[3]),
    .B(_021_),
    .X(_030_));
 sky130_fd_sc_hd__a221o_1 _067_ (.A1(shift_reg[4]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[3]),
    .C1(_030_),
    .X(_005_));
 sky130_fd_sc_hd__and2_0 _068_ (.A(tx_data[4]),
    .B(_021_),
    .X(_031_));
 sky130_fd_sc_hd__a221o_1 _069_ (.A1(shift_reg[5]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[4]),
    .C1(_031_),
    .X(_006_));
 sky130_fd_sc_hd__and2_0 _070_ (.A(tx_data[5]),
    .B(_021_),
    .X(_032_));
 sky130_fd_sc_hd__a221o_1 _071_ (.A1(shift_reg[6]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[5]),
    .C1(_032_),
    .X(_007_));
 sky130_fd_sc_hd__and2_0 _072_ (.A(tx_data[6]),
    .B(_021_),
    .X(_033_));
 sky130_fd_sc_hd__a221o_1 _073_ (.A1(shift_reg[7]),
    .A2(_018_),
    .B1(_022_),
    .B2(shift_reg[6]),
    .C1(_033_),
    .X(_008_));
 sky130_fd_sc_hd__a22o_1 _074_ (.A1(tx_data[7]),
    .A2(_021_),
    .B1(_022_),
    .B2(shift_reg[7]),
    .X(_009_));
 sky130_fd_sc_hd__a21o_1 _075_ (.A1(state[1]),
    .A2(_015_),
    .B1(state[0]),
    .X(_034_));
 sky130_fd_sc_hd__mux2_1 _076_ (.A0(_018_),
    .A1(_034_),
    .S(bit_idx[0]),
    .X(_010_));
 sky130_fd_sc_hd__xor2_1 _077_ (.A(bit_idx[0]),
    .B(bit_idx[1]),
    .X(_035_));
 sky130_fd_sc_hd__a22o_1 _078_ (.A1(bit_idx[1]),
    .A2(_034_),
    .B1(_035_),
    .B2(_018_),
    .X(_011_));
 sky130_fd_sc_hd__a21o_1 _079_ (.A1(bit_idx[0]),
    .A2(bit_idx[1]),
    .B1(bit_idx[2]),
    .X(_036_));
 sky130_fd_sc_hd__a32o_1 _080_ (.A1(_016_),
    .A2(_018_),
    .A3(_036_),
    .B1(_034_),
    .B2(bit_idx[2]),
    .X(_012_));
 sky130_fd_sc_hd__nor2_1 _081_ (.A(clk_cnt[0]),
    .B(_020_),
    .Y(_041_[0]));
 sky130_fd_sc_hd__o21ai_0 _082_ (.A1(clk_cnt[1]),
    .A2(clk_cnt[0]),
    .B1(tx_busy),
    .Y(_037_));
 sky130_fd_sc_hd__a21oi_1 _083_ (.A1(clk_cnt[1]),
    .A2(clk_cnt[0]),
    .B1(_037_),
    .Y(_041_[1]));
 sky130_fd_sc_hd__a21oi_1 _084_ (.A1(clk_cnt[1]),
    .A2(clk_cnt[0]),
    .B1(clk_cnt[2]),
    .Y(_038_));
 sky130_fd_sc_hd__nor3_1 _085_ (.A(_013_),
    .B(_020_),
    .C(_038_),
    .Y(_041_[2]));
 sky130_fd_sc_hd__nor2_1 _086_ (.A(clk_cnt[3]),
    .B(_013_),
    .Y(_039_));
 sky130_fd_sc_hd__nor3_1 _087_ (.A(_014_),
    .B(_020_),
    .C(_039_),
    .Y(_041_[3]));
 sky130_fd_sc_hd__nand2b_1 _088_ (.A_N(state[0]),
    .B(shift_reg[0]),
    .Y(_040_));
 sky130_fd_sc_hd__nand3_1 _089_ (.A(tx_busy),
    .B(_025_),
    .C(_040_),
    .Y(_042_));
 sky130_fd_sc_hd__dfrtp_1 _090_ (.D(_000_),
    .Q(state[0]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _091_ (.D(_001_),
    .Q(state[1]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfstp_2 _092_ (.D(_042_),
    .Q(tx),
    .SET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _093_ (.D(_002_),
    .Q(shift_reg[0]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _094_ (.D(_003_),
    .Q(shift_reg[1]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _095_ (.D(_004_),
    .Q(shift_reg[2]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _096_ (.D(_005_),
    .Q(shift_reg[3]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _097_ (.D(_006_),
    .Q(shift_reg[4]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _098_ (.D(_007_),
    .Q(shift_reg[5]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _099_ (.D(_008_),
    .Q(shift_reg[6]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _100_ (.D(_009_),
    .Q(shift_reg[7]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _101_ (.D(_041_[0]),
    .Q(clk_cnt[0]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _102_ (.D(_041_[1]),
    .Q(clk_cnt[1]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _103_ (.D(_041_[2]),
    .Q(clk_cnt[2]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _104_ (.D(_041_[3]),
    .Q(clk_cnt[3]),
    .RESET_B(rst_n),
    .CLK(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _105_ (.D(_010_),
    .Q(bit_idx[0]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _106_ (.D(_011_),
    .Q(bit_idx[1]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__dfrtp_1 _107_ (.D(_012_),
    .Q(bit_idx[2]),
    .RESET_B(rst_n),
    .CLK(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_1 clkload0 (.A(clknet_1_1__leaf_clk));
endmodule
