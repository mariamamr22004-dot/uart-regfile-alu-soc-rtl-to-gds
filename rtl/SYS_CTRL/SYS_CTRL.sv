module SYS_CTRL #(
parameter Add_width      = 4, 
parameter WrData_width   = 8,
parameter ALU_FUN_width  = 4,
parameter ALU_width      = 8,
parameter sync_bus_width = 8,
parameter FIFO_Wr_width  = 8
)(
input  wire 					CLK,//Clock Signal
input  wire 					RST,//Active Low Reset

//ALU
input  wire [ALU_width-1:0]		ALU_OUT,//ALU Result
input  wire 					OUT_VALID,//Result Valid
output reg  [ALU_FUN_width-1:0]	ALU_FUN,//ALU Function
output reg 						Enable,//ALU Enable

//CLK_GATE
output reg 						CLK_EN,//Clock gate enable

//RegFile
input  wire 					RdData_Valid,//Read Data Valid
input  wire	[WrData_width-1:0]	RdData,//Read Data Bus	
output reg						WrEn,//Write Enable
output reg						RdEn,//Read Enable
output reg	[Add_width-1:0]		Address,//Address bus
output reg	[WrData_width-1:0]	WrData,//Write Data Bus

//DATA_SYNC
input  wire [sync_bus_width-1:0] sync_bus,//UART _RX Data synchronized bus
input  wire 					 enable_pulse_d,//enable pulse signal

//ASYNC_FIFO
input  wire 					FULL,//FIFO Buffer full flag
output reg 						W_INC,//Write operation enable
output reg [FIFO_Wr_width-1:0]	FIFO_WrData,//FIFO Write Data Bus
//Clock divider
output reg 						clk_div_en//Clock divider enable
);
// Command Decoding Parameters
localparam CMD_RF_WR   = 8'hAA;//Register File Write command
localparam CMD_RF_RD   = 8'hBB;//Register File Read command
localparam CMD_ALU_WOP = 8'hCC;//ALU Operation command with operand
localparam CMD_ALU_NOP = 8'hDD;//ALU Operation command with No operand
// FSM States
typedef enum bit [3:0] {
IDLE         = 4'd0,
RF_WR_ADDR   = 4'd1,
RF_WR_DATA   = 4'd2,
RF_RD_ADDR   = 4'd3,
ALU_WOP_OPA  = 4'd4,
ALU_WOP_OPB  = 4'd5,
ALU_WOP_FUN  = 4'd6,
ALU_NOP_FUN  = 4'd7,
FIFO_WAIT    = 4'd8,
FIFO_WAIT_2  = 4'd9
}state;
 
state current_state, next_state;

// Address & Functional Registers
reg [Add_width-1:0] addr_reg, addr_next;
	
// Output Registers Next Values
reg [ALU_FUN_width-1:0] ALU_FUN_next;
reg                     Enable_next;
reg                     CLK_EN_next;
reg                     WrEn_next;
reg                     RdEn_next;
reg [Add_width-1:0]     Address_next;
reg [WrData_width-1:0]  WrData_next;
reg                     W_INC_next;
reg [FIFO_Wr_width-1:0] FIFO_WrData_next;

always @(posedge CLK or negedge RST) begin
if(!RST)begin
    current_state <= IDLE;
	addr_reg      <= 'b0;
	ALU_FUN 	  <= 'b0;
	Enable 		  <= 1'b0;
	CLK_EN 		  <= {1'b0};
	WrEn 	      <= {1'b0};
	RdEn 		  <= {1'b0};
	Address	 	  <= 'b0;
	WrData 		  <= 'b0;
	W_INC 		  <= {1'b0};
	FIFO_WrData   <= 'b0;
	clk_div_en 	  <= {1'b1};
end else begin
    current_state <= next_state;
	addr_reg      <= addr_next;
	ALU_FUN       <= ALU_FUN_next;
	Enable        <= Enable_next;
	CLK_EN        <= CLK_EN_next;
	WrEn          <= WrEn_next;
	RdEn          <= RdEn_next;
	Address       <= Address_next;
	WrData        <= WrData_next;
	W_INC         <= W_INC_next;
	FIFO_WrData   <= FIFO_WrData_next;
	clk_div_en    <= 1'b1;
end


end


	
always @(*)begin

addr_next        = addr_reg;
ALU_FUN_next     = ALU_FUN;
Enable_next      = 1'b0;// control sig
CLK_EN_next      = CLK_EN;
WrEn_next        = 1'b0;// control sig
RdEn_next        = 1'b0;// control sig
Address_next     = Address;
WrData_next      = WrData;
W_INC_next       = 1'b0;// control sig
FIFO_WrData_next = FIFO_WrData;
next_state	 = current_state;	

case (current_state)
		IDLE:begin 
			if (enable_pulse_d) begin
				case(sync_bus)
				CMD_RF_WR:   next_state = RF_WR_ADDR;
				CMD_RF_RD:   next_state = RF_RD_ADDR;
				CMD_ALU_WOP: next_state = ALU_WOP_OPA;
				CMD_ALU_NOP: next_state = ALU_NOP_FUN;
				default:     next_state = IDLE;
			    endcase	
			end
		end
		RF_WR_ADDR:begin 
			if (enable_pulse_d) begin
				addr_next      = sync_bus;
				next_state     = RF_WR_DATA;
			end
		   end
		RF_WR_DATA:begin 
			if (enable_pulse_d) begin
				Address_next = addr_reg;//send address at same time with data 
				WrData_next  = sync_bus;
				next_state   = IDLE;
				WrEn_next    = 1;
			end
		end	
		RF_RD_ADDR:begin 
			if (enable_pulse_d) begin
				Address_next   = sync_bus;
				RdEn_next      = 1'b1;
				next_state     = FIFO_WAIT;
				
			end
		end	
        ALU_WOP_OPA:begin 
			if (enable_pulse_d) begin
				WrEn_next     = 1'b1;
				Address_next  = 8'd0;
		        WrData_next   = sync_bus;
				next_state    = ALU_WOP_OPB;
				
			end
		end
		ALU_WOP_OPB:begin 
			if (enable_pulse_d) begin
				WrEn_next     = 1'b1;
				Address_next  = 8'd1;
		        WrData_next   = sync_bus;
				CLK_EN_next    = 1'b1;
				next_state    = ALU_WOP_FUN;
			end
		end	
		ALU_WOP_FUN:begin 
			if (enable_pulse_d) begin
				ALU_FUN_next = sync_bus;
		        Enable_next  = 1'b1;	
				next_state  = FIFO_WAIT;
			end
		end
		ALU_NOP_FUN:begin 
			if (enable_pulse_d) begin
			    CLK_EN_next  = 1'b1;
				ALU_FUN_next = sync_bus;
		        Enable_next  = 1'b1;	
				next_state  = FIFO_WAIT;
			end
		end	
		FIFO_WAIT:begin 
			if(OUT_VALID && !FULL) begin
				FIFO_WrData_next = ALU_OUT[7:0];
				W_INC_next       = 1'b1;
				CLK_EN_next      = 1'b0;
				next_state       = IDLE;
			end else if(RdData_Valid && !FULL) begin
				FIFO_WrData_next = RdData;
				W_INC_next       = 1'b1;
				next_state       = IDLE;
			end 
		end	
		default: next_state = IDLE;
endcase	
end

endmodule
