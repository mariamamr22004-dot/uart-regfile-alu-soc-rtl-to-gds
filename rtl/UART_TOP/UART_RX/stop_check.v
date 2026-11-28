module stop_check (
input RST,CLK,  
input stp_chk_en,sampled_bit,
input [4:0] bit_cnt,
input      [6:0] edge_cnt,
input      [5:0] prescale,
output reg stp_err
);
wire [6:0] check_edge = (prescale / 2) + 2;
always @(posedge CLK or negedge RST)
begin
if(!RST)
stp_err<='b0;  
else if(stp_chk_en&& edge_cnt == check_edge) 
stp_err<=(sampled_bit!=1);
else if (bit_cnt == 1) stp_err<='b0;   
end   

endmodule