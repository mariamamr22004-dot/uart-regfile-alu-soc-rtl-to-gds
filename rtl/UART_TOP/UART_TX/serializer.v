module serializer #(
parameter data_width = 8
)(
input 						RST,CLK,  
input wire 					ser_en,
input wire [data_width-1:0] P_DATA,
output reg 					ser_done,
output reg 					ser_data 
);
parameter data=2'b10;
reg [4:0] i;
reg [data_width-1:0] temp_data;
reg [data_width-1:0] temp_data_reg;
always @(posedge CLK or negedge RST)
begin
	if (!RST) begin
		ser_done		<=1'b0;
		ser_data		<=1'b1;
		i			    <='b0;
		temp_data_reg   <='b0;
	end else if (ser_en && i<data_width) begin
		temp_data_reg <= temp_data;
		ser_data<=temp_data[i];
		i<=i+1;
		if(i+1== data_width)ser_done<=1'b1;
	end else begin 
		ser_done 		<=1'b0;
		ser_data 		<=1'b0;
		i		 		<='b0;
		temp_data_reg   <='b0;
	end  

end 

always @(*)begin
	if(ser_en && i == 0)begin
		temp_data=P_DATA;
	end else if(ser_done == 1)begin
		temp_data='b0;
	end	else temp_data = temp_data_reg;
end
endmodule 
