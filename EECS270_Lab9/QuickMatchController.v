// Controller for the Quick-Match Game
module QuickMatchController(
    input clk,                      // Slow, 1 second, clock signal

    // User Inputs
    input user_reset,               // User requesting to reset system
    input user_randomizeSeed,       // User requesting to randomize starting seed

    // Datapath Outputs (Inputs for Controller)
    input datapath_roundFinishing,  // Datapath sets high one cycle before round ends (when time remaining = 2)
    input datapath_isMatch,         // Datapath informing that the user's switches matches the combo

    // Control Outputs (Datapth Commands)
    output ctrl_gameReady,          // Controller informing that the game is ready to be played
    output ctrl_randomize,          // Controller requesting to randomize the seed
    output ctrl_playRound,          // Controller requesting to start the round
    output ctrl_gameEnd             // Controller informing that the game has concluded (player lost)
);

    // TODO: Defining Controller States

    localparam Init = 3'b00; // Waiting for game to start
    localparam GameStart = 3'b001; // Game started randomization process
    localparam PlayRound = 3'b010; // Begin round start, one randomization cycle
    localparam RoundInProgress = 3'b011; // Round in progress
    localparam MatchOccurred = 3'b100; // Did a match occur or no
    localparam GameEnd = 3'b101; // Game end

    // Declaring Current & Next State of Controller
    reg [2:0] Q, Q_Next;

    // TODO: Initialize Q to be at GAME_READY
    initial Q = Init;

    // TODO: Controller Next-State Logic
    always @* begin
        Q_Next = Q;
        case (Q)
            Init:
                if (user_randomizeSeed) begin
                    Q_Next <= GameStart;
                end else begin
                    Q_Next <= Init;
                end
            GameStart:
                if (user_randomizeSeed) begin
                    Q_Next <= GameStart;
                end else begin
                    Q_Next <= PlayRound;
                end
            PlayRound:
                Q_Next <= RoundInProgress;
            RoundInProgress:
                if (datapath_roundFinishing) 
                    Q_Next <= MatchOccurred;
                else
                    Q_Next <= RoundInProgress;
            MatchOccurred:
                if (datapath_isMatch)
                    Q_Next <= PlayRound;
                else
                    Q_Next <= GameEnd;
            GameEnd:
                Q_Next <= GameEnd;
        endcase
        
        if (user_reset) begin
            Q_Next <= Init;
        end
    end

    // TODO: Controller State Update
    always @(posedge clk) begin
        Q <= Q_Next;
    end


    // TODO: Controller Output Logic
    assign ctrl_gameReady = (Q == GameStart);
    assign ctrl_randomize = (Q == GameStart) || (Q == PlayRound);
    assign ctrl_playRound = (Q == PlayRound);
    assign ctrl_gameEnd   = (Q == GameEnd);

endmodule
