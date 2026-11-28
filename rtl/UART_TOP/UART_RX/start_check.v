
module start_check (
input       RST,CLK,
input       strt_chk_en,sampled_bit,
input [6:0] edge_cnt,
input [5:0] prescale,
output reg  strt_glitch
);

wire [6:0] check_edge = (prescale / 2) + 2;
always @(posedge CLK or negedge RST)begin
if(!RST)
strt_glitch<='b0;  
else if(strt_chk_en&& edge_cnt == check_edge)
  strt_glitch<=(sampled_bit!=0);
else if(!strt_chk_en)
  strt_glitch<=0;
else if (edge_cnt == 1)
  strt_glitch <= 1'b0;       
end   

endmodule

