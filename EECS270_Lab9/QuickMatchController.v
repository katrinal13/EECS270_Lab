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


    // Declaring Current & Next State of Controller
    reg [2:0] Q, Q_Next;

    // TODO: Initialize Q to be at GAME_READY
    initial Q = ;

    // TODO: Controller Next-State Logic
    always @* begin
        case (Q)
            


        endcase
    end

    // TODO: Controller State Update
    always @(posedge clk) begin

    end


    // TODO: Controller Output Logic
    assign ctrl_gameReady = ;
    assign ctrl_randomize = ;
    assign ctrl_playRound = ;
    assign ctrl_gameEnd   = ;

endmodule
