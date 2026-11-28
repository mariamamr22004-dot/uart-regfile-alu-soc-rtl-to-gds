`timescale 1us/1ns
module TB_Register_File ();
  reg [15:0] WrData;
  reg [2:0] Address;
  reg WrEn,RdEn;
  reg CLK,RST;
  wire [15:0] RdData;
  
  always #5 CLK=~CLK;
  
  Register_File DUT(
  .WrData(WrData),
  .Address(Address),
  .WrEn(WrEn),
  .RdEn(RdEn),
  .CLK(CLK),
  .RST(RST),
  .RdData(RdData)
  );
  
  task RdWr;
  input [15:0] WrData_tb;
  input [2:0] Address_tb;
  input WrEn_tb,RdEn_tb;
  begin
  @(negedge CLK);
  WrData=WrData_tb;
  Address=Address_tb;
  WrEn=WrEn_tb;
  RdEn=RdEn_tb;
  @(posedge CLK);
  #1;
  end 
  endtask
  
  initial begin
  WrData=16'b0;
  Address=3'b0;
  WrEn=1'b0;
  RdEn=1'b0;
  CLK=1'b0;
  RST=1'b0;
  @(negedge CLK);
  RST=1'b1; 
  @(negedge CLK);
  
  $display("*** test case 1 write 50 in register 4 ***");
  //   WrData,Address,WrEn,RdEn
  RdWr(16'd50,3'd4   ,1'b1,1'b0);
  RdWr(16'd00,3'd4   ,1'b0,1'b1);
  if (RdData==16'd50)
  $display("*** register 4 save %0d passed***",RdData);
  else
  $display("*** register 4 save %0d failed***",RdData);  
  
  
  $display("*** test case 2 write 8 in register 2 ***");
  //   WrData,Address,WrEn,RdEn
  RdWr(16'd8 ,3'd2   ,1'b1,1'b0);
  RdWr(16'd00,3'd2   ,1'b0,1'b1);
  if (RdData==16'd8)
  $display("*** register 2 save %0d passed***",RdData);
  else
  $display("*** register 2 save %0d failed***",RdData);  
  
  $display("*** test case 3 read  register 2 ***");
  //   WrData ,Address,WrEn,RdEn
  RdWr(16'd00 ,3'd2   ,1'b0,1'b1);
  if (RdData==16'd8)
  $display("***read from register 2 -- %0d passed***",RdData);
  else
  $display("***read from register 2 -- %0d failed***",RdData);  
 
 
  $display("*** test case 4 read  register 4 ***");
  //   WrData ,Address,WrEn,RdEn
  RdWr(16'd00 ,3'd4   ,1'b0,1'b1);
  if (RdData==16'd50)
  $display("***read from register 4 -- %0d passed***",RdData);
  else
  $display("***read from register 4 -- %0d failed***",RdData);  
  $stop;
  end
  
endmodule
  