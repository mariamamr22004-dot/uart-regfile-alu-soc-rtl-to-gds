module RST_SYNC #(parameter NUM_STAGES = 2)(
input	wire	RST,CLK,
output	wire	SYNC_RST
);
reg	[NUM_STAGES-1:0]	sync_flop;

assign SYNC_RST	=	sync_flop[NUM_STAGES-1];
always @(posedge CLK or negedge RST) begin  
if(!RST) begin
sync_flop	<=	'b0;
end else begin
sync_flop	<=	{sync_flop[NUM_STAGES-2:0],1'b1};
end
end
endmodule