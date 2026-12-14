module if_id_reg(
	input wire clk,
	input wire stall,
	input wire flush,
	input wire[31:0] instr_in,
	input wire[31:0] pc_in,
	input wire[31:0] pc_plus4_in,

	output reg [31:0] instr_out,
	output reg [31:0] pc_out,
	output reg [31:0] pc_plus4_out
);

	always @(posedge clk) begin
		if (flush) begin
			instr_out <= 32'b0;
			pc_out <= 32'h00000013;
			pc_plus4_out <= 32'b0;
		end
		else if (!stall) begin
			instr_out <= instr_in;
			pc_out <= pc_in;
			pc_plus4_out <= pc_plus4_in;
		end
	end

endmodule