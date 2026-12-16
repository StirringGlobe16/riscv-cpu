`timescale 1ns/1ps

module alu_tb;
    reg[31:0] a,b;
    reg [3:0] alu_op;
    wire [31:0] result;
    wire zero;


    alu dut (.a(a), .b(b), .alu_op(alu_op), .result(result), .zero(zero));

    integer errors;

    task check;
        input [31:0] ta, tb;
        input [3:0] top;
        input [31:0] expected;
        begin   
            a = ta; b = tb; alu_op = top;
            #10;
            if(result !== expected) begin
                $display("FAIL op=%b a=%0d b=%0d got=%0d expected=%0d",
                    top,ta,tb,result,expected); 
                errors = errors + 1;
            end
        end
    endtask


    initial begin
        errors = 0;
        check(32'd5, 32'd3, 4'b0000, 32'd8); //ADD
        check(32'd5, 32'd3, 4'b0001, 32'd2); //SUB
        check(32'd5, 32'd3, 4'b0010, 32'b1); //AND
        check(32'd5, 32'd3, 4'b0011, 32'b111); //OR
        check(32'd5, 32'd3, 4'b0100, 32'b110); //XOR
        check(32'd5, 32'd3, 4'b0101, 32'b101000); //SLL
        check(32'd5, 32'd3, 4'b0110, 32'd0); //SRL
        check(-32'sd16, 32'd2, 4'b0111, -32'sd4); //SRA
        check(-32'sd1, 32'd1, 4'b1000, 32'd1); //SLT
        check(-32'sd1, 32'd1, 4'b1001, 32'd0); //SLTU

        if (errors == 0) $display("ALL TESTS PASSED");
    else $display("%0d TESTS FAILED", errors);
    $finish;
end

endmodule