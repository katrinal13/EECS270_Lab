// Controller to Reaction Game
module ReactionGameController(
    input clk,               // 3.052 kHz Clock

    // User Inputs
    input user_reset,        // User requesting to restart game immediately
    input user_start,        // User requesting to begin new game
    input user_showResults,  // User requesting to see results of finished game

    // Datapath Output (Inputs for Controller)
    input datapath_p1Pressed,  // Datapath informing P1 pressed their button
    input datapath_p2Pressed,  // Datapath informing P2 pressed their button

    // Control Outputs (Datapth Commands)
    output ctrl_start_game,    // Controller requesting to start the game
    output ctrl_show_results,  // Controller requesting to show the results
    output ctrl_game_ready     // Controller informing the game is ready to be played
);

    // Defining Controller States
    localparam GAME_READY =    3'd0;
    localparam PLAY_GAME =     3'd1;
    localparam PLAYING_GAME =  3'd2;
    localparam RESULTS_READY = 3'd3;
    localparam SHOW_RESULTS =  3'd4;

    // Declaring Current & Next State of Controller
    reg [2:0] Q, Q_Next;

    // Initialize Q to be at GAME_READY
    initial Q = GAME_READY;

    // Controller Next-State Logic
    always @* begin
        case(Q)
            GAME_READY:  
                Q_Next = (user_start) ? PLAY_GAME : GAME_READY;

            PLAY_GAME:
                Q_Next = PLAYING_GAME;

            PLAYING_GAME:
                Q_Next = (datapath_p1Pressed && datapath_p2Pressed) ? RESULTS_READY : PLAYING_GAME;

            RESULTS_READY:
                Q_Next = (user_showResults) ? SHOW_RESULTS : RESULTS_READY;

            SHOW_RESULTS:
                Q_Next = SHOW_RESULTS;

            default: 
                Q_Next = GAME_READY;
        endcase
    end

    // Controller State Update
    always @(posedge clk) begin
        Q <= (user_reset) ? GAME_READY : Q_Next;
    end

    // Controller Output Logic
    assign ctrl_start_game   = (Q == PLAY_GAME);
    assign ctrl_show_results = (Q == SHOW_RESULTS);
    assign ctrl_game_ready = (Q == GAME_READY);
    
endmodule

