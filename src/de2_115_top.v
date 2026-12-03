module de2_115_top (
    input  wire [17:0] SW,    // 18 Slide Switches on the board
    output wire [8:0]  LEDG,  // 9 Green LEDs on the board
    output wire [6:0]  HEX0   // Seven-segment display 0
);

    // 1. Direct Mapping: Pass switch values straight to the Green LEDs
    assign LEDG[7:0] = SW[7:0];

    // 2. Instantiate a sub-object: Instantiate a Hex Decoder 
    // This decodes a 4-bit switch input (SW 17 down to 14) to control HEX0
    hex_decoder hex_decoder_u (
        .hex_digit(SW[17:14]),
        .segments(HEX0)
    );

endmodule

/*
Switches: PIN_AB28 (SW0), PIN_AC28 (SW1) ... up to PIN_Y23 (SW17)
Green LEDs: PIN_E21 (LEDG0), PIN_E22 (LEDG1) ... up to PIN_G21 (LEDG7)
HEX0 Display: PIN_G18 (Segment 0) ... up to PIN_H22 (Segment 6)
*/