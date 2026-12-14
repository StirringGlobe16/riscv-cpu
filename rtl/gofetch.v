module gofetch(
	input wire reset,
	input wire stall,
	input wire jump,
	input wire clk,
	input wire[31:0] jump_addr,

	output wire[31:0] instr,
	output wire[31:0] current_pc,
	output wire[31:0] next_pc
);

	localparam HOME = 32'd0;

	//PC reg
	reg [31:0] pc_reg;
	assign current_pc = pc_reg;
	assign next_pc = jump ? jump_addr : (pc_reg + 32'd4);

	initial begin	
		pc_reg = HOME;
	end

	always @ (posedge clk) begin
		if (reset)
			pc_reg <= HOME;
		else if (!stall)
			pc_reg <= next_pc;
	end

	imem instr_mem (
		.addr(pc_reg),
		.instr(instr)
	);
endmodule