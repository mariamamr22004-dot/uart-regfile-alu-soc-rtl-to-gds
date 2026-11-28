
module PULSE_GEN (
input  wire					CLK,
input  wire					RST, 			// Active-low reset
input  wire					LVL_SIG,		// Level signal

output wire					PULSE_SIG       // Pulse signal
);
reg lvl_d;

always @(posedge CLK or negedge RST) begin
if(!RST) begin	
	lvl_d 	<= 'b0;
end else begin
	lvl_d   <=  LVL_SIG;
end	
end	

assign PULSE_SIG = ~lvl_d & LVL_SIG;
endmodule

