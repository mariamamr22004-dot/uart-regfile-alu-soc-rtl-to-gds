`timescale 1ns/1ps
module UART_TX_tb;
parameter start_bit =1'b0,stop_bit=1'b1;  
reg CLK,RST;
reg PAR_EN,PAR_TYP,DATA_VALID;
reg [7:0] P_DATA;
wire TX_OUT,Busy;

always #2.5 CLK=~CLK;
TOP_UART_TX DUT(
.CLK(CLK),
.RST(RST),
.PAR_EN(PAR_EN),
.PAR_TYP(PAR_TYP),
.DATA_VALID(DATA_VALID),
.P_DATA(P_DATA),
.TX_OUT(TX_OUT),
.Busy(Busy)
);
task ch_in ; 
input PAR_EN_tb,PAR_TYP_tb,DATA_VALID_tb;
input [7:0] P_DATA_tb;
reg [10:0] exp_out;
reg [4:0] i;

begin 
case({PAR_EN_tb,PAR_TYP_tb})
2'b11  : exp_out={stop_bit,~^P_DATA_tb,P_DATA_tb,start_bit};
2'b10  : exp_out={stop_bit,^P_DATA_tb,P_DATA_tb,start_bit};
default: exp_out={stop_bit,1'b0,P_DATA_tb,start_bit};
endcase  
$display("input is        %b",P_DATA_tb);
if(PAR_EN_tb)
$display("exp output is %b",exp_out);
else 
$display("exp output is  %b%b",exp_out[10],exp_out[8:0]);  
@(posedge CLK)
PAR_EN=PAR_EN_tb;
PAR_TYP=PAR_TYP_tb;
DATA_VALID=DATA_VALID_tb;
P_DATA=P_DATA_tb;
@(posedge CLK)
DATA_VALID=1'b0;
#1;
for(i=0;i<11;i=i+1)begin  
if(!PAR_EN_tb&&i==9) i=10;
if(TX_OUT==exp_out[i]&&Busy)
  $display("%0t busy is %d out bit number %0d is %b exp bit is %b passed ",$time,Busy,i,TX_OUT,exp_out[i]);
else 
  $display("%0t busy is %d out bit number %0d is %b exp bit is %b failed ",$time,Busy,i,TX_OUT,exp_out[i]);
@(posedge CLK)#1;
end
end
endtask

initial
begin
CLK=1'b0;RST=1'b0;PAR_EN=1'b0;PAR_TYP=1'b0;DATA_VALID=1'b0;
P_DATA=1'b0;
@(negedge CLK)RST=1'b1;

$display("test case 1 Parity is enabled & Parity Type is even & DATA = xhA5 ");
//    PAR_EN,PAR_TYP,DATA_VALID,P_DATA;
ch_in('b1   ,'b0    ,'b1       ,'hA5  );
$display("test case 2 Parity is enabled & Parity Type is odd & DATA = xh1F ");
ch_in('b1   ,'b1    ,'b1       ,'h1F  );
$display("test case 3 Parity is not Enabled & DATA = xh35 ");
ch_in('b0   ,'b0    ,'b1       ,'h35  );
#20;
$stop;

end
endmodule  