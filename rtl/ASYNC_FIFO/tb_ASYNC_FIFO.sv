`timescale 1ns/1ps

module tb_ASYNC_FIFO ;

parameter integer DATA_WIDTH 	= 8;
parameter integer WR_frq		= 100e6; 		//write frequncy 100MHz
parameter integer RD_frq		= 40e6;  		//read frequncy   40MHz
parameter integer Burst_length 	= 9;			//bytes

// Calculate  minimum depth (9 - 3 = 6)
parameter integer MIN_DEPTH 	= Burst_length-((Burst_length*RD_frq)/WR_frq);

// Calculate address bits needed for minimum depth ($clog2(6) = 3)
parameter integer ADDR_WIDTH    = $clog2(integer'(MIN_DEPTH));
parameter integer PTR_WIDTH     = ADDR_WIDTH + 1;

// Power of 2 Depth: 2^ADDR_WIDTH (1 << 3 = 8)
parameter integer FIFO_DEPTH    = 1 << ADDR_WIDTH; 


parameter WR_period		= 1e9/WR_frq;  	//write period in ns
parameter RD_period		= 1e9/RD_frq;  	//read  period in ns


reg							W_CLK;
reg							W_RST;
reg							W_INC;
reg							R_CLK;
reg							R_RST;
reg							R_INC;
reg		[DATA_WIDTH-1:0]	WR_DATA;
wire						FULL;
wire						EMPTY;
wire	[DATA_WIDTH-1:0]	RD_DATA;


reg   [DATA_WIDTH-1:0]   expected_queue    [$];
integer                  expected_tc_queue [$];
integer                  test_case_cnt = 0;

always #(WR_period/2) W_CLK = ~ W_CLK;
always #(RD_period/2) R_CLK = ~ R_CLK;

ASYNC_FIFO #(
	.DATA_WIDTH(DATA_WIDTH),
	.FIFO_DEPTH(FIFO_DEPTH),
	.ADDR_WIDTH(ADDR_WIDTH),
	.PTR_WIDTH(PTR_WIDTH)
) DUT (
	.W_CLK(W_CLK),
	.W_RST(W_RST),
	.W_INC(W_INC),
	.R_CLK(R_CLK),
	.R_RST(R_RST),
	.R_INC(R_INC),
	.WR_DATA(WR_DATA),
	.FULL(FULL),
	.EMPTY(EMPTY),
	.RD_DATA(RD_DATA)
);

task WRITE_BURST;
	input [DATA_WIDTH-1:0] burst_data [0:Burst_length-1];
	integer i;
	begin
		test_case_cnt = test_case_cnt + 1;
		$display("---------------------------------------------");
		$display("time %t [WRITE] Starting Burst Test Case %0d", $time, test_case_cnt);
		$display("---------------------------------------------");
		
		for(i = 0;i < Burst_length ;i = i + 1)begin
			@(negedge W_CLK);
			while(FULL) begin
				W_INC = 0;
				@(negedge W_CLK);//puse if fifo is full
			end
				W_INC   = 1'b1;
				$display("time %0t [WRITE] TC %0d | WR_Data: x%h",$time,test_case_cnt,burst_data[i]);
				WR_DATA = burst_data[i];
				expected_queue.push_back(burst_data[i]);
				expected_tc_queue.push_back(test_case_cnt);
		end
		@(negedge W_CLK);
		W_INC	= 1'b0;
	end
endtask

task AUTOMATIC_READ_CHECKER;
	reg     [DATA_WIDTH-1:0] expected_data;
	integer                  current_tc;
	
	begin
		forever begin
			@(negedge R_CLK);
				if (!EMPTY && R_RST) begin
					R_INC = 1'b1;
					@(posedge R_CLK);
					#1; 
                if (expected_queue.size() > 0) begin
					current_tc    = expected_tc_queue.pop_front();
                    expected_data = expected_queue.pop_front();
					if (RD_DATA == expected_data) begin
                        $display("time %0t [READ ] TC %0d | RD_DATA = 0x%h | Expected = 0x%h | PASSED ", $time,current_tc, RD_DATA, expected_data);
                    end else begin
                        $display("time %0t [READ ] TC %0d | RD_DATA = 0x%h | Expected = 0x%h | FAILED ", $time,current_tc, RD_DATA, expected_data);
                    end
					R_INC = 1'b0;
					
					if(expected_queue.size() == 0 )begin 
						$display("---------------------------------------------");
						$display("time %0t start EMPTY FLAG TEST TC %0d", $time,test_case_cnt);
						$display("---------------------------------------------");
						if(FULL == 0 && EMPTY ==1)
						$display("time %0t, FULL = %b, EMPTY = %b PASSED",$time,FULL,EMPTY);
						else
						$display("time %0t, FULL = %b, EMPTY = %b FAILED",$time,FULL,EMPTY);
					end	
                end else begin
					R_INC = 1'b0;
				end
            end
        end
    end
endtask

task TEST_FULL;
	integer i;
	begin
		test_case_cnt = test_case_cnt + 1;
		$display("---------------------------------------------");
		$display("time %0t start FULL FLAG TEST TC %0d", $time,test_case_cnt);
		$display("---------------------------------------------");
		
		for(i = 0;i < FIFO_DEPTH ;i = i + 1)begin
			@(negedge W_CLK);
			while(FULL) begin
				W_INC = 0;
				@(negedge W_CLK);//puse if fifo is full
			end
			W_INC   = 1'b1;
			$display("time %0t [WRITE] TC %0d | WR_Data: x%1h",$time,test_case_cnt,i);
			WR_DATA = i;
			expected_queue.push_back(i);
			expected_tc_queue.push_back(test_case_cnt);
		end
		@(negedge W_CLK);
		W_INC	= 1'b0;
		repeat (2) @(posedge W_CLK);
		if(FULL == 1 && EMPTY ==0)
		$display("time %0t, FULL = %b, EMPTY = %b PASSED",$time,FULL,EMPTY);
		else
		$display("time %0t, FULL = %b, EMPTY = %b FAILED",$time,FULL,EMPTY);
	end
endtask


//write initial
initial begin
W_CLK	= 0;
W_RST	= 0;
W_INC	= 0;
WR_DATA	= 0;

@(negedge W_CLK);
W_RST	= 1;

WRITE_BURST('{8'hAB, 8'hF0, 8'h8F, 8'h00, 8'h13, 8'hCE, 8'h12, 8'h23, 8'h34});
WRITE_BURST('{8'h52, 8'h35, 8'h18, 8'h39, 8'h37, 8'h53, 8'h40, 8'hFF, 8'h17});
repeat(20)@(negedge W_CLK);
W_RST = 0;
R_RST = 0;
@(negedge W_CLK);
W_RST = 1;
R_RST = 1;
TEST_FULL;

// Timeout-protected wait condition
    fork : wait_or_timeout
        begin
            while (expected_queue.size() > 0 || !EMPTY) #10;
        end
        begin
            #1000000; // 1 ms 
            $display("[WARNING] Testbench forced stop due to timeout.");
        end
    join_any
    disable wait_or_timeout;
$stop;
end

//read  initial
initial begin
R_CLK	= 0;
R_RST	= 0;
R_INC	= 0;

@(negedge R_CLK);
R_RST	= 1;
AUTOMATIC_READ_CHECKER();
	
	
end
endmodule