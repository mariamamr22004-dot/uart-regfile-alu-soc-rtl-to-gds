module deserializer #(
parameter data_width = 8
)(
input           			CLK,RST,  
input            			deser_en,sampled_bit,
input      [6:0] 			edge_cnt,
input      [5:0] 			prescale,
output reg [data_width-1:0] P_DATA
);
wire [6:0] state_edge = (prescale/2) + 2; 
always @(negedge RST or posedge CLK) begin
	if(!RST)begin
		P_DATA <='d0;
	end else if(deser_en && edge_cnt==state_edge)begin 
		P_DATA <={sampled_bit,P_DATA[data_width-1:1]};   
	end
end   
endmodule