module parity_Calc #(
parameter data_width = 8
)(
input  					CLK,
input 					RST,
input 					PAR_TYP,DATA_VALID,
input [data_width-1:0]  P_DATA,
output reg 				par_bit
);
localparam even=1'b0,odd=1'b1;
reg [data_width-1:0] temp_data;
reg save_parity;
reg par_v;

always@(posedge CLK or negedge RST)begin
	if(!RST)begin
		par_bit<=1'b0;
	end else if(par_v)begin
		par_bit<=save_parity;
	end
end
always@(*)begin
  par_v = 0;
  temp_data='b0;
  save_parity='b0;
  if(DATA_VALID)begin
	  temp_data=P_DATA;  
	  case(PAR_TYP)
	  even:save_parity= ^temp_data; //xor give 1 if numbers of 1 is odd 
	  odd:save_parity= ~^temp_data; //xnor give 1 if numbers of 1 is even  
	  endcase
	  par_v = 1;
  end 
end 
endmodule 
