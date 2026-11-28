module Clock_Gate (
input  wire CLK,
input  wire CLK_EN,
output wire GATED_CLK
);
reg CLK_EN_REG;
always @(negedge CLK)begin
CLK_EN_REG <= CLK_EN;
end
// Gate the clock signal
assign GATED_CLK = CLK_EN_REG &&CLK;

endmodule