module QuickMatchTopLevel(
    input         CLOCK_12,
    input  [17:0] SW,
    output [6:0] LEDR,
    output [3:0]  LEDY,
    output [6:0]  HEX6, HEX5, HEX4, HEX1, HEX0
);

    // ----------------------------
    // Clock divider
    // ----------------------------
    wire [36:0] CLKS_out;
    Clock_Div cdiv(CLOCK_12, CLKS_out);

    wire one_second_clock, prg_clock;
    assign one_second_clock = CLKS_out[23];
    assign prg_clock = CLKS_out[2];

    // ----------------------------
    // Controller signals
    // ----------------------------
    wire ctrl_gameReady, ctrl_randomize, ctrl_playRound, ctrl_gameEnd;

    // ----------------------------
    // Datapath signals
    // ----------------------------
    wire [6:0] currentCombo;
    wire [3:0]  datapath_roundTimeLeft;
    wire [6:0]  datapath_currentScore;
    wire        datapath_isMatch;

    // ----------------------------
    // Controller
    // ----------------------------
    QuickMatchController QMC(
        .clk(one_second_clock),
        .user_reset(SW[17]),
        .user_randomizeSeed(SW[16]),
        .datapath_roundFinishing(datapath_roundTimeLeft == 2),
        .datapath_isMatch(datapath_isMatch),
        .ctrl_gameReady(ctrl_gameReady),
        .ctrl_randomize(ctrl_randomize),
        .ctrl_playRound(ctrl_playRound),
        .ctrl_gameEnd(ctrl_gameEnd)
    );

    // ----------------------------
    // Pseudorandom generator
    // ----------------------------
    PseudorandomGenerator PRG(
        .clk(prg_clock),
        .user_reset(SW[17]),
        .ctrl_randomize(ctrl_randomize),
        .currentCombo(currentCombo)
    );

    // ----------------------------
    // Datapath
    // ----------------------------
    QuickMatchDatapath QMD(
        .clk(one_second_clock),
        .user_reset(SW[17]),
        .user_match_attempt(SW[6:0]),
        .ctrl_playRound(ctrl_playRound),
        .currentCombo(currentCombo),
        .datapath_roundTimeLeft(datapath_roundTimeLeft),
        .datapath_currentScore(datapath_currentScore),
        .datapath_isMatch(datapath_isMatch)
    );

    // ----------------------------
    // LED / HEX displays
    // ----------------------------
    assign LEDY[3:0]  = {4{ctrl_gameReady | ctrl_gameEnd}};
    assign LEDR[6:0] = (datapath_roundTimeLeft > 0) ? currentCombo : 7'd0;

    ShowCurrentShuffling SCS(
        .clk(CLKS_out[20]),
        .user_reset(SW[17]),
        .ctrl_randomize(ctrl_randomize),
        .HEX_RAND_1(HEX5), .HEX_RAND_0(HEX4)
    );

    // Example HEX display (score / debug)
    wire [3:0] currentScoreTens = datapath_currentScore / 10;
    wire [3:0] currentScoreOnes = datapath_currentScore % 10;

    B4to7Seg b3(.blank(datapath_roundTimeLeft == 0), .digit(datapath_roundTimeLeft), .hexDisplay(HEX6));
    
    B4to7Seg b1(.blank(1'b0),                        .digit(currentScoreTens),       .hexDisplay(HEX1));
    B4to7Seg b2(.blank(1'b0),                        .digit(currentScoreOnes),       .hexDisplay(HEX0));

endmodule


module ShowCurrentShuffling(
    input clk,
    input user_reset,
    input ctrl_randomize,
    output [6:0] HEX_RAND_1, HEX_RAND_0
);

    reg [6:0] HEX_RAND_1_show, HEX_RAND_0_show;

    initial HEX_RAND_1_show = 7'b1010101;
    initial HEX_RAND_0_show = 7'b0101010;

    always @(posedge clk) begin
        if (user_reset) begin
            HEX_RAND_1_show <= 7'b1010100;
            HEX_RAND_0_show <= 7'b0101011;
        end else if (ctrl_randomize) begin
            HEX_RAND_1_show <= {HEX_RAND_1_show[5:0], HEX_RAND_1_show[6]};
            HEX_RAND_0_show <= {HEX_RAND_0_show[5:0], HEX_RAND_0_show[6]};
        end
    end

    assign HEX_RAND_1 = ctrl_randomize ? HEX_RAND_1_show : 7'b1111111;
    assign HEX_RAND_0 = ctrl_randomize ? HEX_RAND_0_show : 7'b1111111;


endmodule