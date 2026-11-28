module FIFO_WR #(
parameter ADDR_WIDTH = 3,
parameter PTR_WIDTH  = ADDR_WIDTH + 1
)(
input	wire					W_CLK,
input	wire					W_RST,
input	wire					W_INC,
input	wire [PTR_WIDTH-1 :0]	SYNC_R2W,
output	reg  [ADDR_WIDTH-1:0]	W_Addr,
output	reg	 [PTR_WIDTH-1 :0]	W_ptr,
output	reg						FULL
);

reg  [PTR_WIDTH-1:0] wbin;
wire [PTR_WIDTH-1:0] wbin_next = wbin + (W_INC & ~FULL);
wire [PTR_WIDTH-1:0] wptr_next = wbin_next ^ (wbin_next >> 1);
			 
wire full_val = (wptr_next[PTR_WIDTH-1]   != SYNC_R2W[PTR_WIDTH-1]) &&
              (wptr_next[PTR_WIDTH-2]   != SYNC_R2W[PTR_WIDTH-2]) &&
              (wptr_next[PTR_WIDTH-3:0] == SYNC_R2W[PTR_WIDTH-3:0]);
			  
always @(posedge W_CLK or negedge W_RST) begin
	if(!W_RST) begin
		W_Addr	<= 0;
		W_ptr	<= 0;
		wbin	<= 0;
		FULL	<= 0;
	end else begin
		wbin   <= wbin_next;
		W_Addr <= wbin_next[ADDR_WIDTH-1:0];
		W_ptr  <= wptr_next;
		FULL   <= full_val;
	end
end

endmodule