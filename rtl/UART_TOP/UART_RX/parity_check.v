module parity_check #(
parameter data_width = 8
)(
input      			    CLK,RST,
input       		    PAR_TYP,par_chk_en,sampled_bit,
input [data_width-1:0]  P_DATA,
input [4:0] 			bit_cnt,
input [6:0] 			edge_cnt,
input [5:0] 			prescale,
output reg  			par_err
);

localparam even = 1'b0,odd = 1'b1;
 
wire [6:0] check_edge = (prescale / 2) + 2;
always @(negedge RST or posedge CLK)begin
	if(!RST)
		par_err<=0;
	else if(par_chk_en&& edge_cnt == check_edge) begin
		case(PAR_TYP)
		even:par_err<=(^P_DATA!=sampled_bit);  
		odd :par_err<=(~^P_DATA!=sampled_bit); 
		endcase   
	end else if (bit_cnt == 0)begin
		par_err <= 1'b0;
	end		
end

endmodule