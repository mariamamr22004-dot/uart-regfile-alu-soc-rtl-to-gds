
`timescale 1ns/1ps

module tb_DATA_SYNC ;

parameter period	 = 10;
parameter BUS_WIDTH  = 8;
parameter NUM_STAGES = 4;
reg						CLK,RST;
reg						bus_enable;
reg		[BUS_WIDTH-1:0]	unsync_bus;
wire					enable_pulse;
wire	[BUS_WIDTH-1:0]	sync_bus;

always #(period/2) CLK = ~ CLK;

DATA_SYNC #(
	.BUS_WIDTH(BUS_WIDTH),
	.NUM_STAGES(NUM_STAGES)
) DUT (
	.CLK(CLK),
	.RST(RST),
	.bus_enable(bus_enable),
	.unsync_bus(unsync_bus),
	.enable_pulse(enable_pulse),
	.sync_bus(sync_bus)
);

task send_data;		
input	[BUS_WIDTH-1:0]	unsync_bus_tb;
begin
@(negedge CLK);
bus_enable	=	1;		
unsync_bus	=	unsync_bus_tb;
repeat (NUM_STAGES+1)@(posedge CLK);
@(negedge CLK);
bus_enable	=	0;	
end
endtask

task check_out;		
input	[BUS_WIDTH-1:0]	unsync_bus_tb;
begin
@(posedge CLK);
if(sync_bus == unsync_bus_tb && enable_pulse == 1)
	$display("time = %t,enable_pulse = %b,sync_bus = %b,unsync_bus = %b passed",$time,enable_pulse,sync_bus,unsync_bus_tb);
else
	$display("time = %t,enable_pulse = %b,sync_bus = %b,unsync_bus = %b failed",$time,enable_pulse,sync_bus,unsync_bus_tb);
end
endtask

initial begin
CLK				=	0;
RST				=	0;
bus_enable		=	0;
unsync_bus		=	0;
@(negedge CLK)
RST				=	1;

$display("*****");
$display("test case 1 : 1100_1010 ");
//        unsync_bus
send_data(8'b1100_1010);
check_out(8'b1100_1010);

$display("*****");
$display("test case 2 : 1001_1101 ");
//        unsync_bus
send_data(8'b1001_1101);
check_out(8'b1001_1101);

$display("*****");
$display("test case 3 : 1111_1001 ");
//        unsync_bus
send_data(8'b1111_1001);
check_out(8'b1111_1001);

#50;
$stop;
end

endmodule