
module DATA_SYNC #(
	parameter BUS_WIDTH = 8,
	parameter NUM_STAGES = 2
)(
input  wire					CLK,
input  wire					RST, 			// Active-low reset
input  wire					bus_enable,		// Source domain enable
input  wire	[BUS_WIDTH-1:0]	unsync_bus,		// Unsynchronized data bus
output reg					enable_pulse,	// Output enable pulse
output reg	[BUS_WIDTH-1:0]	sync_bus		// Synchronized data bus

);

reg [NUM_STAGES-1:0] sync_stages;
reg 				 pulse_flop;
wire				 generated_pulse = (sync_stages[NUM_STAGES-1] && (!pulse_flop));


always @(posedge CLK or negedge RST) begin
if(!RST) begin	
	sync_stages		<= 'b0;
end else
	{sync_stages[NUM_STAGES-1:0]} <= {sync_stages[NUM_STAGES-2:0],bus_enable};
end	
	
always @(posedge CLK or negedge RST) begin
if(!RST) begin	
	pulse_flop		<= 0;
end else begin
	pulse_flop	    <=	sync_stages[NUM_STAGES-1];
	
end 
end

always @(posedge CLK or negedge RST) begin
if(!RST) begin
	enable_pulse	<= 0;
	sync_bus		<= 0; 	
end else begin
	enable_pulse	<=	generated_pulse;
	if(generated_pulse)
		sync_bus	<=	unsync_bus;
end 		
end

endmodule

