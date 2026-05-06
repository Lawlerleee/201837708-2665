module MainCode (

	input CLK_50MHz,
	input rst_n,
	output [6:0] HexH,
	output [6:0] HexL,
	output Green,
	output Red,
	output Amber
	
);
	wire CLK_1Hz;
	wire [5:0] ControlSignal;
	wire [3:0] Count;

    // ClockDivider
	ClockDivider clk_div (
		CLK_50MHz,
		rst_n,
		CLK_1Hz
	);

    // CoreLogic
	CoreLogic core (
		CLK_1Hz,
		rst_n,
	ControlSignal
	);

    // Decoder
	Decoder dec (
		ControlSignal,
		Count,
		Green,
		Red,
		Amber
    );

    // SevenSegDisplay
	SevenSegDisplay seg (
		Count,
		HexH,
		HexL
    );

endmodule