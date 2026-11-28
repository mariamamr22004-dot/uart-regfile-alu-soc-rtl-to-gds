module FIFO_RD #(
parameter ADDR_WIDTH = 3,
parameter PTR_WIDTH  = ADDR_WIDTH+1
)(
input	wire					R_CLK,
input	wire					R_RST,	
input	wire					R_INC,
input	wire [PTR_WIDTH-1 :0]	SYNC_W2R,
output	reg  [ADDR_WIDTH-1:0]	R_Addr,
output	reg	 [PTR_WIDTH-1 :0]	R_ptr,
output	wire					EMPTY
);

assign EMPTY = (R_ptr == SYNC_W2R);

reg  [PTR_WIDTH-1:0] rbin;
wire [PTR_WIDTH-1:0] rbin_next = rbin + (R_INC & ~EMPTY);
wire [PTR_WIDTH-1:0] rptr_next = rbin_next ^ (rbin_next >> 1);

always @(posedge R_CLK or negedge R_RST) begin
	if(!R_RST) begin
	R_Addr	<= 0;
	R_ptr	<= 0;
	rbin    <= 0;
	end  else  begin
	rbin   <= rbin_next;
	R_ptr  <= rptr_next;
	R_Addr <= rbin_next[ADDR_WIDTH-1:0];
	end 
	

end

endmodule
