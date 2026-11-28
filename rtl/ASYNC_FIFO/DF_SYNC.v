module DF_SYNC #(
parameter PTR_WIDTH  = 4
)(
input	wire					CLK,
input	wire					RST,
input	wire [PTR_WIDTH-1:0]	ptr,
output	reg  [PTR_WIDTH-1:0]	SYNC
);
reg [PTR_WIDTH-1:0] SYNC_FLOP ;

always @(posedge CLK or negedge RST) begin
	if(!RST) begin
		SYNC_FLOP	<= 0;
		SYNC		<= 0;
	end else begin
		SYNC_FLOP	<= ptr;
		SYNC 		<= SYNC_FLOP;
	end
end
endmodule