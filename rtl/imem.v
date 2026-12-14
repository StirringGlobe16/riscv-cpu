module imem(	
	parameter DEPTH = 4096  //#of 32 bit words
)(
	input wire [31:0] addr,
	output wire [31:0] instr
);

	reg [31:0] mem [0:DEPTH-1];

	initial begin
		$readmemh("program.hex", mem);
	end
	
	assign instr = mem[addr[31:3]];
endmodule
	