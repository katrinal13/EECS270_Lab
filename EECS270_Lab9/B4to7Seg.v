// Helper module to convert digit to hexDisplay
module B4to7Seg(
    input        blank,
    input  [3:0] digit,
    output [6:0] hexDisplay
);

    reg [6:0] displayTable [0:9];

    initial begin
        displayTable[0] = 7'b1000000;  // Display for 0
        displayTable[1] = 7'b1111001;  // Display for 1
        displayTable[2] = 7'b0100100;  // Display for 2
        displayTable[3] = 7'b0110000;  // Display for 3
        displayTable[4] = 7'b0011001;  // Display for 4
        displayTable[5] = 7'b0010010;  // Display for 5
        displayTable[6] = 7'b0000010;  // Display for 6
        displayTable[7] = 7'b1111000;  // Display for 7
        displayTable[8] = 7'b0000000;  // Display for 8
        displayTable[9] = 7'b0010000;  // Display for 9
    end

    assign hexDisplay = blank ? 7'b1111111 : displayTable[digit];

endmodule
