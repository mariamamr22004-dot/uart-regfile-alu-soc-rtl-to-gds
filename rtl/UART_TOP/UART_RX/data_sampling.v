
module data_sampling (
input CLK,RST,  
input dat_samp_en,RX_IN,
input [6:0] edge_cnt,
input [5:0] prescale,
output reg sampled_bit
);
wire [6:0] sampled_edge=prescale/2;
reg  [1:0] sample ;
always @(posedge CLK or negedge RST)
begin
if(!RST)begin
sampled_bit<='b0;
sample<='b0;
end else if(dat_samp_en) begin
    if(edge_cnt==0) sample<=0;
    else if (edge_cnt==sampled_edge-1 ||edge_cnt==sampled_edge || edge_cnt==sampled_edge+1) 
    sample<=sample+RX_IN;
    if(edge_cnt==sampled_edge+1)sampled_bit<=((sample+ RX_IN)>=2);  
end else  sample<='b0;
    
end
endmodule