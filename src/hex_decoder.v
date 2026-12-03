module hex_decoder (
    input  wire [3:0] hex_digit,
    output reg  [6:0] segments
);
    // Active-LOW logic: 0 turns the segment ON, 1 turns it OFF
    always @(*) begin
        case (hex_digit)
            4'h0: segments = 7'b1000000; // Displays '0'
            4'h1: segments = 7'b1111001; // Displays '1'
            4'h2: segments = 7'b0100100; // Displays '2'
            4'h3: segments = 7'b0110000; // Displays '3'
            4'h4: segments = 7'b0011001; // Displays '4'
            4'h5: segments = 7'b0010010; // Displays '5'
            4'h6: segments = 7'b0000010; // Displays '6'
            4'h7: segments = 7'b1111000; // Displays '7'
            4'h8: segments = 7'b0000000; // Displays '8'
            4'h9: segments = 7'b0010000; // Displays '9'
            default: segments = 7'b1111111; // Blank
        endcase
    end
endmodule
