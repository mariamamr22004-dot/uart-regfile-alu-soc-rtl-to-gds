`timescale 1ns/1ps
module tb_UART_RX ;
parameter TX_CLK=4340.27;  
reg CLK_tx;

reg CLK,RST;  
reg PAR_TYP,PAR_EN;
reg RX_IN;
reg [5:0] prescale;
wire Data_valid,par_err,stp_err;
wire [7:0] P_DATA;
real RX_CLK;
always @(*)begin
if(prescale!=0)RX_CLK=TX_CLK/prescale;
else RX_CLK=TX_CLK;
end            

reg [4:0] i;
reg [6:0] j;
reg [10:0] in;
always #(RX_CLK)  CLK=~CLK;
always #(TX_CLK)  CLK_tx=~CLK_tx;
UART_RX_TOP DUT(
.CLK(CLK),
.RST(RST),  
.PAR_TYP(PAR_TYP),
.PAR_EN(PAR_EN),
.RX_IN(RX_IN),
.prescale(prescale),
.Data_valid(Data_valid),
.par_err(par_err),
.stp_err(stp_err),
.P_DATA(P_DATA)
);

task ch_in;
input PAR_TYP_tb,PAR_EN_tb;
input RX_IN_tb;
input [5:0] prescale_tb;
begin
@(negedge CLK)  
PAR_TYP  = PAR_TYP_tb;
PAR_EN   = PAR_EN_tb;
RX_IN    = RX_IN_tb;
prescale = prescale_tb;
 
end
endtask  

initial 
begin
CLK_tx=0;
  
CLK     =1'b0;
RST     =1'b0;  
PAR_TYP =1'b0;
PAR_EN  =1'b0;
RX_IN   =1'b1; 
prescale='d1;
#1;
@(negedge CLK)
RST     =1'b1;
$display("  *********** "); 
$display(" test case 1 Parity is enabled & Parity Type is even & Prescale = 8");
//  sp_p_data     _sr
in='b1_0_1101_1101_0;
for(i=0;i<11;i=i+1) begin
$display("time =%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<8;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b1  ,in[i],'d8);
end
#1000;
if(i==10)begin
$display("  ***  output  ***"); 
if(in[8:1]==P_DATA &&Data_valid )
$display("time=%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time=%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

$display(" test case 2  Parity is enabled & Parity Type is odd & Prescale = 8");
//  sp_p_data     _sr
in='b1_0_1001_1011_0;
for(i=0;i<11;i=i+1) begin
$display("time=%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<8;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b1   ,1'b1  ,in[i],'d8);
end
#1000;
if(i==10)begin
$display("  *** show output  ***");  
if(in[8:1]==P_DATA &&Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end
$display("  **************** "); 
$display(" test case 3  Parity is not enabled & Prescale = 8");
//  sp_data     _sr
in='b1_0011_0011_0;
for(i=0;i<10;i=i+1) begin
$display("time=%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<8;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b0  ,in[i],'d8);
end
#1000;
if(i==9)begin
$display("  *** output  ***");  
if(in[8:1]==P_DATA &&Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

$display("  **************** "); 
$display(" test case 4 Parity is enabled & Parity Type is even & Prescale = 8 but with wrong Parity ");
//  sp_p_data     _sr
in='b1_1_1101_1101_0;
for(i=0;i<11;i=i+1) begin
$display("time =%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<8;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b1  ,in[i],'d8);
end
#1000;
if(i==10)begin
$display("  *** output  ***"); 
if(in[8:1]==P_DATA &&!Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

$display("  **************** "); 
$display(" test case 5 Parity is enabled & Parity Type is even & Prescale = 8 but with wrong STOP bit ");
//  sp_p_data     _sr
in='b0_0_1101_1101_0;
for(i=0;i<11;i=i+1) begin
$display("time =%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<8;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b1  ,in[i],'d8);
end
#1000;
if(i==10)begin
$display("  ***  output  ***"); 
if(in[8:1]==P_DATA &&!Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

#8000;
@(negedge CLK) RST=0;
#4000;
@(posedge CLK) RST=1;
$display("  **************** "); 
$display(" test case 6 Parity is enabled & Parity Type is even & Prescale = 16 ");
//  sp_p_data     _sr
in='b1_0_1101_1101_0;
for(i=0;i<11;i=i+1) begin
$display("time =%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<16;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b1  ,in[i],'d16);
end
if(i==10)begin
$display("  ***  output  ***"); 
if(in[8:1]==P_DATA && Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end


$display("  **************** "); 
$display(" test case 7 Parity is enabled & Parity Type is even & Prescale = 16 but with wrong Parity ");
//  sp_p_data     _sr
in='b1_1_1101_1101_0;
for(i=0;i<11;i=i+1) begin
$display("time =%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<16;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b1  ,in[i],'d16);
end
if(i==10)begin
$display("  *** output  ***"); 
if(in[8:1]==P_DATA &&!Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

#8000;
@(negedge CLK) RST=0;
#4000;
@(posedge CLK) RST=1;

$display(" test case 8  Parity is enabled & Parity Type is odd & Prescale = 32");
//  sp_p_data     _sr
in='b1_0_1001_1011_0;
for(i=0;i<11;i=i+1) begin
$display("time=%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<32;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b1   ,1'b1  ,in[i],'d32);
end
if(i==10)begin
$display("  *** show output  ***");  
if(in[8:1]==P_DATA &&Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

$display(" test case 9 Parity is enabled & Parity Type is even & Prescale = 32 but with wrong STOP bit ");
//  sp_p_data     _sr
in='b0_0_1101_1101_0;
for(i=0;i<11;i=i+1) begin
$display("time =%t ,RX_IN =  %b",$time,in[i]);  
for(j=0;j<32;j=j+1) begin  
//    PAR_TYP,PAR_EN,RX_IN,prescale  
ch_in(1'b0   ,1'b1  ,in[i],'d32);
end
if(i==10)begin
$display("  ***  output  ***"); 
if(in[8:1]==P_DATA &&!Data_valid )
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b passed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);
else
$display("time =%t ,Data_valid =%b ,par_err =%b ,stp_err =%b ,RX_IN =%b ,RX_out =%b failed",$time,Data_valid,par_err,stp_err,in[8:1],P_DATA);  
end  
end

#8000; 
$stop;
end

endmodule  

