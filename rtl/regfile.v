module register_file (
	input wire clk,
	input wire write_en,

	//reg adresses
	input wire[4:0] rs1,
	input wire[4:0] rs2,
	input wire[4:0] write_addr,

	//reg data paths
	input wire[31:0] write_data,
	output wire[31:0] read_data1,
	output wire[31:0] read_data2
	);

	//define my register file (32 by 32)
	reg [31:0] regx [31:0];

//write
always @ (posedge clk) begin
	if(write_en == 1 && write_addr != 0) 
		regx [write_addr] <= write_data;
end

//read
assign read_data1 = (rs1 == 0) ? 32'b0 : regx[rs1];
assign read_data2 = (rs2 == 0) ? 32'b0 : regx[rs2];

endmodule
	