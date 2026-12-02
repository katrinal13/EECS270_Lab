// Datapath for Quick-Match Game
module QuickMatchDatapath(
    input clk,                                // Slow, 1 second, clock signal

    // User Inputs
    input            user_reset,              // User requesting to reset system
    input [6:0]     user_match_attempt,      // User's current switch positions\

    // Control Outputs (Datapth Commands)
    input            ctrl_playRound,          // Controller requesting to start the round

    // Pseudorandom Generator Combination
    input [6:0]     currentCombo,            // Current pseudorandom output

    // Datapath Outputs
    output reg [3:0] datapath_roundTimeLeft,  // Datapath informing time left in round
    output reg [6:0] datapath_currentScore,   // Datapath informing current score of Quick-Match game
    output           datapath_isMatch         // Datapath informing that the user's switches matches the combo
);

    // TODO: Parameterized starting time (Can be between 2-9)
    localparam [3:0] START_TIME = 4'd9;

    // TODO: Initialize current score and round time left to 0
    initial datapath_currentScore = 7'b0000000;
    initial datapath_roundTimeLeft = 7'b0000000;

    // TODO: Compare the user's match attempt with the current pseudorandom output combination
    // HINT: For a nice equation, look at reduction operators in Verilog
    assign datapath_isMatch = (user_match_attempt == currentCombo);

    // TODO: Procedural block to handle datapath_roundTimeLeft
    // On reset, should be set to 0. 
    // Should set time left to START_TIME when the playRound signal is received
    // Should continue to decrement time until time reaches 0
    // ctrl_playRound will only be high for 1 cycle to start the round
    always @(posedge clk) begin
        if (user_reset)
            datapath_roundTimeLeft <= 7'd0;
        else if (ctrl_playRound)
            datapath_roundTimeLeft <= START_TIME;
        else if (datapath_roundTimeLeft != 7'd0)
            datapath_roundTimeLeft <= datapath_roundTimeLeft - 7'd1;
    end

    // TODO: Procedural block to handle datapath_currentScore
    // On reset, should be set to 0.
    // Increment the score if, at the clock edge where time left == 1, the user's input matches.
    // (This corresponds to the moment the timer will transition from 1 → 0.)
    always @(posedge clk) begin
        if (user_reset)
            datapath_currentScore <= 7'd0;
        else if (datapath_roundTimeLeft == 7'd1)
            if (datapath_isMatch) 
                datapath_currentScore <= datapath_currentScore + 7'd1;
    end

endmodule
