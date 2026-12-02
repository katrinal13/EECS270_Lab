// Creating a custom Fibonacci Linear-Feedback Shift Register for a Pseudorandom Output
// Assuming 0 index, this LFSR will have taps [6,0] (Wiki diagram is nopt exactly the same)
// Cycles through all 2^m-1 states (not including the all 0's case)
// Wiki Link: https://en.wikipedia.org/wiki/Linear-feedback_shift_register
module PseudorandomGenerator(
    input clk,                      // Fast clock signal
    input user_reset,               // User requesting to reset system
    input ctrl_randomize,           // Controller requesting to update LSFR
    output reg [6:0] currentCombo  // Current pseudorandom output
);

    // TODO: Using a 7-bit Starting Seed of 0b1010101
    localparam [6:0] startingSeed = 7'b1010101;

    // TODO: Have currentCombo initialized to the starting seed
    initial currentCombo = startingSeed;

    // TODO: XORing at the tap locations [6, 0]
    wire serialInBit = currentCombo[6] ^ currentCombo[5];

    // TODO: On user_reset, currentCombo should be set to the starting seed
    // The LFSR should only shift when ctrl_randomize is high for the cycle
    // NOTE: The wiki Fibonacci LFSR diagram is labelled slightly different. 
    //       The diagram has the bits going from [1 : 16].
    //       Our LFSR has the bits organized from [6 : 0].
    //       We will be performing left shifts (inserting new bits at the 0th index)
    always @(posedge clk) begin
        if (user_reset)
            currentCombo <= startingSeed;
        else if (ctrl_randomize)
            currentCombo <= {currentCombo[5:0], serialInBit};
    end

endmodule