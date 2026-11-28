`timescale 1ns/1ps
module tb_RST_SYNC;
parameter half_period	= 5;
parameter NUM_STAGES	= 2;
reg CLK,RST;
wire SYNC_RST;

always #half_period CLK = ~CLK;

RST_SYNC #(.NUM_STAGES(NUM_STAGES)) DUT (
.CLK(CLK),
.RST(RST),
.SYNC_RST(SYNC_RST)
);

initial begin
CLK = 0;
RST = 0;
$display("*******");
$display("time = %d test case 1 RST = %d assertion    at CLK = %d",$time,RST,CLK);
repeat (5) @(negedge CLK);
#1;
RST = 1;
$display("time = %d test case 1 RST = %d de-assertion at CLK = %d",$time,RST,CLK);
repeat (NUM_STAGES)@(negedge CLK); 
@(posedge CLK);
if(SYNC_RST == 1 && CLK == 1)
$display("time = %d test case 1 RST = %d, CLK = %d ,SYNC_RST = %d passed ",$time,RST,CLK,SYNC_RST);
else
$display("time = %d test case 1 RST = %d, CLK = %d ,SYNC_RST = %d failed ",$time,RST,CLK,SYNC_RST);


repeat (1) @(negedge CLK);
#1;
RST = 0;
$display("*******");
$display("time = %d test case 2 RST = %d assertion    at CLK = %d",$time,RST,CLK);
repeat (1) @(posedge CLK);
#1;
RST = 1;
$display("time = %d test case 2 RST = %d de-assertion at CLK = %d",$time,RST,CLK);
repeat (NUM_STAGES+1)@(negedge CLK); 
@(posedge CLK);
if(SYNC_RST == 1 && CLK == 1)
$display("time = %d test case 2 RST = %d, CLK = %d ,SYNC_RST = %d passed ",$time,RST,CLK,SYNC_RST);
else
$display("time = %d test case 2 RST = %d, CLK = %d ,SYNC_RST = %d failed ",$time,RST,CLK,SYNC_RST);
repeat (5) @(negedge CLK);

$stop;
end
endmodule