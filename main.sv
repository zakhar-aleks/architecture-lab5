module ALU (
	input		[15:0]	x,
	input		[15:0]	y,
	input		zx,
	input		nx,
	input		zy,
	input		ny,
	input		f,
	input		no,
	output		[15:0]	out,
	output		zr,
	output		ng
);

	wire	[15:0]	x1;
	wire	[15:0]	y1;
	wire	[15:0]	notx1;
	wire	[15:0]	x2;
	wire	[15:0]	noty1;
	wire	[15:0]	y2;
	wire	[15:0]	xandy;
	wire	[15:0]	xplusy;
	wire	[15:0]	xy;
	wire	[15:0]	notxy;
	wire	[15:0]	result;
	wire		or1;
	wire		or2;
	wire		nonzero;

	assign	x1 = zx ? 16'h0000 : x;
	assign	y1 = zy ? 16'h0000 : y;

	assign	notx1 = ~x1;
	assign	x2 = nx ? notx1 : x1;
	assign	noty1 = ~y1;
	assign	y2 = ny ? noty1 : y1;

	assign	xandy = x2 & y2;
	assign	xplusy = x2 + y2;
	assign	xy = f ? xplusy : xandy;

	assign	notxy = ~xy;
	assign	result = no ? notxy : xy;

	assign	out = result;
	assign	ng = result[15];

	assign	or1 = |result[7:0];
	assign	or2 = |result[15:8];
	assign	nonzero = or1 | or2;
	assign	zr = ~nonzero;

endmodule