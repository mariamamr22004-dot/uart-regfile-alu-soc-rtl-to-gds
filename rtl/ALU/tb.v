`timescale 1us/1ns
module tb_ALU();
reg [15:0] A_tb,B_tb;
reg [3:0] ALU_FUN_tb;
reg clk_tb;
wire [15:0] ALU_OUT_tb;
wire Carry_Flag_tb,Arith_flag_tb,Logic_flag_tb,CMP_flag_tb,Shift_flag_tb;

ALU DUT(.A(A_tb),.B(B_tb),.ALU_FUN(ALU_FUN_tb),.clk(clk_tb),.ALU_OUT(ALU_OUT_tb),.Carry_Flag(Carry_Flag_tb),.Arith_flag(Arith_flag_tb),.Logic_flag(Logic_flag_tb),.CMP_flag(CMP_flag_tb),.Shift_flag(Shift_flag_tb));
always #5 clk_tb=~clk_tb;
initial begin
A_tb=16'd4095;B_tb=16'd1023;ALU_FUN_tb=4'b0000;clk_tb=1'b0;
$monitor("time=%0t,A=%d,B=%d,ALU_FUN=%b,ALU_OUT=%d,Carry_Flag=%b,Arith_flag=%b,Logic_flag=%b,CMP_flag=%b,Shift_flag=%b",$time,A_tb,B_tb,ALU_FUN_tb,ALU_OUT_tb,Carry_Flag_tb,Arith_flag_tb,Logic_flag_tb,CMP_flag_tb,Shift_flag_tb);
#10 $display("A+B"); ALU_FUN_tb=4'b0000;//add
#10 $display("A-B"); ALU_FUN_tb=4'b0001;//sub
#10 $display("A*B"); ALU_FUN_tb=4'b0010;//mul
#10 $display("A/B"); ALU_FUN_tb=4'b0011;//divided
#10 $display("A and B");ALU_FUN_tb=4'b0100;//and
#10 $display("A or B"); ALU_FUN_tb=4'b0101;//or
#10 $display("A nand B");ALU_FUN_tb=4'b0110;//nand
#10 $display("A nor B");ALU_FUN_tb=4'b0111;//nor
#10 $display("A xor B");ALU_FUN_tb=4'b1000;//xor
#10 $display("A xnor B");ALU_FUN_tb=4'b1001;//xnor
#10 $display("A = B");ALU_FUN_tb=4'b1010;//equal
#10 $display("A > B");ALU_FUN_tb=4'b1011;//greater than
#10 $display("A < B");ALU_FUN_tb=4'b1100;//less than
#10 $display("A shift right ");ALU_FUN_tb=4'b1101;//A shift right 
#10 $display("A shift left ");ALU_FUN_tb=4'b1110;//A shift left
#10 $display("nop");ALU_FUN_tb=4'b1111;//nop
#20 $stop;
end

endmodule
