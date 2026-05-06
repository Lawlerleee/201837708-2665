module Decoder (

	input [5:0] ControlSignal,
	output [3:0] Count,			//in binary format!
	output Green,
	output Red,
	output Amber
	
);

	wire s1, s0;
	assign s1 = ControlSignal[5];
	assign s0 = ControlSignal[4];

	assign Count = ControlSignal[3:0];

    // Red  = NOT s1 AND NOT s0 (00)
	wire not_s1, not_s0;
	not (not_s1, s1);
	not (not_s0, s0);
	and (Red, not_s1, not_s0);

    // Green = s1 AND NOT s0 (10)
	and (Green, s1, not_s0);

    // Amber = s0 
	assign Amber = s0;

endmodule