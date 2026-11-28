
module ALU #(
    parameter OPER_WD = 8,
    parameter OUT_WD  = 8
)(
	input  wire                 clk,
    input  wire                 RST,
    input  wire                 Enable,
    input  wire [OPER_WD-1:0]   A,
    input  wire [OPER_WD-1:0]   B,
    input  wire [3:0]           ALU_FUN,
    output reg  [OUT_WD-1:0]    ALU_OUT,
    output reg                  OUT_VALID
);

always @(posedge clk or negedge RST)
begin
if(!RST)begin
	ALU_OUT		<= 'b0;
	OUT_VALID	<=1'b0;
end else if(Enable) begin
	case (ALU_FUN)
		4'b0000: ALU_OUT <= A + B;                      // Addition
		4'b0001: ALU_OUT <= A - B;                      // Subtraction
		4'b0010: ALU_OUT <= A * B;                      // Multiplication
		4'b0011: ALU_OUT <= (B != 0) ? (A / B) : 'b0;   // Division
		4'b0100: ALU_OUT <= A & B;                      // AND
		4'b0101: ALU_OUT <= A | B;                      // OR
		4'b0110: ALU_OUT <= ~(A & B);                   // NAND
		4'b0111: ALU_OUT <= ~(A | B);                   // NOR
		4'b1000: ALU_OUT <= A ^ B;                      // XOR
		4'b1001: ALU_OUT <= ~(A ^ B);                   // XNOR
		4'b1010: ALU_OUT <= (A == B); 					// CMP: A = B
		4'b1011: ALU_OUT <= (A > B);  					// CMP: A > B
		4'b1100: ALU_OUT <= (A < B);  					// CMP: A < B
		4'b1101: ALU_OUT <= A >> 1;                     // SHIFT: A >> 1
		4'b1110: ALU_OUT <= A << 1;                     // SHIFT: A << 1
		default: ALU_OUT <= 'b0;
    endcase
	OUT_VALID <= 1'b1;		
	end else begin
		OUT_VALID <= 1'b0;
	end	
end
endmodule