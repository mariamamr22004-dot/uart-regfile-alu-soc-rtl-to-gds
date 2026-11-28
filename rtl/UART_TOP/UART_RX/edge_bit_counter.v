module edge_bit_counter (
input            CLK,RST,  
input            enable,PAR_EN,rst_cnt,
input      [5:0] prescale,
output reg [4:0] bit_cnt,
output reg [6:0] edge_cnt
);

always @(posedge CLK or negedge RST)begin
if(!RST)begin
bit_cnt<='d0; 
edge_cnt<='d0;
end 
else if(!enable) begin          
  bit_cnt<='d0;
  edge_cnt<='d0;
end
else begin
  if (rst_cnt) begin
  bit_cnt  <= 'd0;
  edge_cnt <= 'd0; 
  end else if(edge_cnt==prescale-1)begin
 	edge_cnt<='d0; 
  bit_cnt<=bit_cnt+1;
 	end else if(PAR_EN&&bit_cnt==11) begin
  bit_cnt<='d0; 
  edge_cnt<='d0;
  end else if(!PAR_EN&&bit_cnt==10)begin
  bit_cnt<='d0; 
  edge_cnt<='d0;
  end 
 	else edge_cnt<=edge_cnt+1;
 	
end  
end 
endmodule
