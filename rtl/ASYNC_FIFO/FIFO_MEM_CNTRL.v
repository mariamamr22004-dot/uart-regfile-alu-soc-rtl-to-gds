module FIFO_MEM_CNTRL #(
parameter DATA_WIDTH = 8,
parameter FIFO_DEPTH = 8,
parameter ADDR_WIDTH = 3
)(
input  wire                  W_CLK,
input  wire		     W_RST,
input  wire                  W_CLK_EN,
input  wire [ADDR_WIDTH-1:0] W_Addr,
input  wire [DATA_WIDTH-1:0] WR_DATA,
input  wire [ADDR_WIDTH-1:0] R_Addr,
output wire  [DATA_WIDTH-1:0] RD_DATA
);
integer i;
reg [DATA_WIDTH-1:0] Memory [FIFO_DEPTH-1:0]  ;
assign RD_DATA = Memory[R_Addr];	
always @(posedge W_CLK or negedge W_RST)begin
	if(!W_RST)begin
		for(i=0;i<FIFO_DEPTH;i=i+1)begin
		Memory[i]			<=	0;
		end
	end else if(W_CLK_EN) begin
		Memory[W_Addr]	<=	WR_DATA;
	end 
end


endmodule
