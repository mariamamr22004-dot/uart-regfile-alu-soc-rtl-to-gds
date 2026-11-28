
`timescale 1ns/1ps
module tb_ClkDiv;
reg [7:0] i;
reg 	  i_ref_clk,i_rst_n,i_clk_en;
reg [7:0] i_div_ratio;
wire  	  o_div_clk;
parameter period = 10;

always #period i_ref_clk = !i_ref_clk;

ClkDiv DUT (
.i_ref_clk(i_ref_clk),
.i_rst_n(i_rst_n),
.i_clk_en(i_clk_en),
.i_div_ratio(i_div_ratio),
.o_div_clk(o_div_clk)
);

task ch_in;
input         i_clk_en_tb;
input   [7:0] i_div_ratio_tb;
begin
@(negedge i_ref_clk);
 i_clk_en	 = i_clk_en_tb;
 i_div_ratio = i_div_ratio_tb;
@(posedge i_ref_clk);
end
endtask
 
task check_out;
input   [9:0]  exp_out;
input   [7:0]    range;
begin 
for(i=0 ; i<range ;i=i+1) begin
@(posedge i_ref_clk or negedge i_ref_clk ) 
if(o_div_clk==exp_out[i])
$display("time = %t ,exp_out =%b ,out clk = %b passed",$time,exp_out[i],o_div_clk);
else
$display("time = %t ,exp_out =%b ,out clk = %b failed",$time,exp_out[i],o_div_clk);
end
end
endtask

initial begin

i_ref_clk   = 1;
i_rst_n     = 0;
i_clk_en    = 0;
i_div_ratio = 0;
@(negedge i_ref_clk);
i_rst_n     = 1;

$display("******");
//    i_clk_en_tb,i_div_ratio_tb
ch_in(1'b1       ,0             );
$display("time = %t ,test case 1 ref clk period = %d, div_ratio = %d ",$time,period,i_div_ratio);
repeat(12) @(posedge i_ref_clk);
//        exp_out     ,range    
check_out('b10        ,2   );

$display("******");
//    i_clk_en_tb,i_div_ratio_tb
ch_in(1'b1       ,1             );
$display("time = %t ,test case 2 ref clk period = %d, div_ratio = %d ",$time,period,i_div_ratio);
repeat(10) @(posedge i_ref_clk);
//        exp_out     ,range    
check_out('b10        ,2   );

$display("******");
//    i_clk_en_tb,i_div_ratio_tb
ch_in(1'b1       ,2             );
$display("time = %t ,test case 3 ref clk period = %d, div_ratio = %d ",$time,period,i_div_ratio);                                     
repeat(11) @(posedge i_ref_clk);
//        exp_out,range    
check_out('b1100 ,4    );

$display("******");
//    i_clk_en_tb,i_div_ratio_tb
ch_in(1'b1       ,3             );
$display("time = %t ,test case 4 ref clk period = %d, div_ratio = %d ",$time,period,i_div_ratio);
repeat(10) @(posedge i_ref_clk);
//        exp_out ,range    
check_out('b000011,6    );

$display("******");
//    i_clk_en_tb,i_div_ratio_tb
ch_in(1'b1       ,4             );
$display("time = %t ,test case 5 ref clk period = %d, div_ratio = %d ",$time,period,i_div_ratio);
repeat(11) @(posedge i_ref_clk);
//        exp_out   ,range    
check_out('b00001111,8    );

$display("******");
//    i_clk_en_tb,i_div_ratio_tb
ch_in(1'b1       ,5             );
$display("time = %t ,test case 6 ref clk period = %d, div_ratio = %d ",$time,period,i_div_ratio);
repeat(11) @(posedge i_ref_clk);
//        exp_out     ,range    
check_out('b1111000000,10    );



#50;
$stop; 
end
endmodule