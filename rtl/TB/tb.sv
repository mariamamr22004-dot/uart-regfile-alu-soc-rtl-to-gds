`timescale 1ns/1ps
module tb_SYS_TOP;
parameter Add_width      = 4; 
parameter WrData_width   = 8;
parameter ALU_FUN_width  = 4;
parameter ALU_width      = 8;
parameter sync_bus_width = 8;
parameter FIFO_Wr_width  = 8;
parameter DATA_WIDTH     = 8;
parameter div_ratio      = 32;
parameter prescale       = 32;
parameter REF_CLK_PER    = 20;
parameter UART_CLK_PER   = 271.26;

reg   [DATA_WIDTH-1:0]   expected_queue    [$];	
reg   [4:0]   			 expected_tc_queue    [$];
reg REF_CLK;
reg UART_CLK;
reg RST;
reg RX_IN_S;
wire TX_OUT_S;
wire TX_OUT_V;
wire PAR_ERR;
wire STP_ERR;


SYS_TOP #(
	.Add_width(Add_width), 
	.WrData_width(WrData_width) ,
	.ALU_FUN_width(ALU_FUN_width),
	.ALU_width(ALU_width),
	.sync_bus_width(sync_bus_width) ,
	.FIFO_Wr_width(FIFO_Wr_width) ,
	.DATA_WIDTH(DATA_WIDTH)
)uut(
	.REF_CLK  (REF_CLK),
	.UART_CLK (UART_CLK),
	.RST      (RST),
	.RX_IN_S  (RX_IN_S),
	.TX_OUT_S (TX_OUT_S),
	.TX_OUT_V (TX_OUT_V),
	.PAR_ERR  (PAR_ERR),
	.STP_ERR  (STP_ERR)
);
always #(REF_CLK_PER/2) REF_CLK = ~REF_CLK;
always #(UART_CLK_PER/2) UART_CLK = ~UART_CLK;

task load_input;
	input [7:0] RX_IN_tb;
	input       PAR_bit;	
	integer  i, j;
	begin
		for(j = 0; j < prescale; j=j+1)begin
			@(negedge UART_CLK)
			RX_IN_S = 0;//start bit
		end
		for(i = 0; i < 8; i=i+1)begin
			for(j = 0; j < prescale; j=j+1)begin
				@(negedge UART_CLK)
				RX_IN_S = RX_IN_tb[i];
			end
		end
		for(j = 0; j < prescale; j=j+1)begin
			@(negedge UART_CLK)
			RX_IN_S = PAR_bit;//PAR_bi
		end
		for(j = 0; j < prescale; j=j+1)begin
			@(negedge UART_CLK)
			RX_IN_S = 1;//stop bit
		end
		//$display("time=%t [Sent RX Frame: 0x%h]", $time, RX_IN_tb);			
		
	end
endtask

task check_out;
reg   [10:0] exp_out;
reg   [7:0]  DATA;
reg   [4:0]  TC;
integer k;
begin
	if (expected_queue.size() > 0 && expected_tc_queue.size()> 0) begin
		TC = expected_tc_queue.pop_front();
		DATA = expected_queue.pop_front();
	//           stop,party,data,start  
		exp_out={1'b1,^DATA,DATA,1'b0};
		@(negedge TX_OUT_S);
		for(k = 0; k < 11; k=k+1)begin
			if(k==0)$display("					start bit = 0");
			if(k==1)$display("					DATA = %b( %0d )",DATA,DATA);
			if(k==9)$display("					parity bit = %b",^DATA);
		   if(k==10)$display("					stop bit = 1");
			if(TX_OUT_S==exp_out[k] &&(!PAR_ERR | !STP_ERR)&& TX_OUT_V==1  )
			  $display("time =%0t | Test Case %0d | bit number %0d is %b | exp bit is %b | PAR_ERR = %b | STP_ERR =%b | passed ",$time,TC,k,TX_OUT_S,exp_out[k],PAR_ERR,STP_ERR);
			else 
			  $display("time =%0t | Test Case %0d | bit number %0d is %b | exp bit is %b | PAR_ERR = %b | STP_ERR =%b | failed ",$time,TC,k,TX_OUT_S,exp_out[k],PAR_ERR,STP_ERR);
			repeat(div_ratio)@(posedge UART_CLK)#1;
		end	
	end	
end
endtask

initial begin
	forever begin
		@(posedge TX_OUT_V); 
		check_out;
	end
end
initial begin
REF_CLK  = 0;
RST		 = 0;
UART_CLK = 0;
RX_IN_S  = 0;
@(negedge REF_CLK) RST =1;
@(negedge REF_CLK) 
$display("  *********** "); 
$display(" Test Case 1 Register File Write command | address = 5 | data = 8 ");
//  	   RX_IN,PAR_bit   
load_input(8'hAA,0		);// Register File Write command
load_input(8'd5 ,0    	);// Adress
load_input(8'd8 ,1		);// DATA
$display("  check output ");
expected_queue.push_back(8'd8 );
expected_tc_queue.push_back(1);
load_input(8'hBB,0		);// Register File Read command
load_input(8'd5 ,0    	);// Address

@(negedge TX_OUT_V);
$display("  *********** "); 
$display(" test case 2 Register File Read command | address = 5 | expected read data = 8  ");
$display("  check output ");
expected_queue.push_back(8'd8 );
expected_tc_queue.push_back(2);
load_input(8'hBB,0		);// CMD
load_input(8'd5 ,0    	);// Address

@(negedge TX_OUT_V);
$display("  *********** "); 
$display(" test case 3 ALU Operation command with operand | A = 2 | B = 3 | Function = multiplication ");
$display("  check output ");
expected_queue.push_back(8'd6 );
expected_tc_queue.push_back(3);
//  		data,PAR_bit     
load_input(8'hCC,0		);// CMD
load_input(8'd2 ,1    	);// A
load_input(8'd3 ,0		);// B
load_input(8'd2 ,1		);// FUN

@(negedge TX_OUT_V);
$display("  *********** "); 
$display(" test case 4 ALU Operation command with No operand | Function = Addition ");
$display("  check output ");
expected_queue.push_back(8'd5 );
expected_tc_queue.push_back(4);
//  		data,PAR_bit     
load_input(8'hDD,0		);// CMD
load_input(8'd0 ,0		);// FUN
repeat(450) @(posedge UART_CLK);
$stop;
end


endmodule