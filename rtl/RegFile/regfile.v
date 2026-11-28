module Register_File #(
parameter DATA_WIDTH = 8,
parameter ADDR_WIDTH = 4,
parameter DEPTH      = 16,
parameter Div_ratio  = 8'd32,
parameter Parity_Enable = 1'b1,
parameter Parity_Type   = 1'b0,
parameter Prescale      = 32
)(
input  wire                  CLK,
input  wire                  RST,
input  wire [DATA_WIDTH-1:0] WrData,
input  wire [ADDR_WIDTH-1:0] Address,
input  wire                  WrEn,
input  wire                  RdEn,
output reg                   RdData_Valid,
output reg  [DATA_WIDTH-1:0] REG0,
output reg  [DATA_WIDTH-1:0] REG1,
output reg  [DATA_WIDTH-1:0] REG2,
output reg  [DATA_WIDTH-1:0] REG3,
output reg  [DATA_WIDTH-1:0] RdData
);
 reg [DATA_WIDTH-1:0] register [DEPTH-1:0];
 integer i;
always @(posedge CLK or negedge RST) begin
 if(!RST) begin
	for (i = 0; i < DEPTH; i = i + 1) begin
        register[i] <= {DATA_WIDTH{1'b0}};
     end
 register[2]	<={Prescale, Parity_Type, Parity_Enable};
 register[3]	<=Div_ratio;
 RdData			<= 8'b0; 
 RdData_Valid	<= 1'b0;
 end else if(WrEn)begin
    register[Address]	<=WrData; //write
	RdData_Valid		<= 1'b0;
 end else if(RdEn)begin	
    RdData			<=register[Address]; //read
	RdData_Valid	<= 1'b1;
 end else begin		  
    RdData_Valid	<= 1'b0;
 end	
 end  
always @(*)begin
 REG0 		= register[0];
 REG1 		= register[1];
 REG2 		= register[2];
 REG3 		= register[3];

end   

endmodule
