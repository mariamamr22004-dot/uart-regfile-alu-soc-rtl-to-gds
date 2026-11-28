module MUX(
input [1:0] mux_sel,
input ser_data,par_bit,
output reg TX_OUT
);
parameter start_bit =1'b0,stop_bit=1'b1;
parameter start=2'b00,stop=2'b01,data=2'b10,parity=2'b11;
always @(*)
begin
  case(mux_sel)
  start :TX_OUT=start_bit;
  stop  :TX_OUT=stop_bit;
  data  :TX_OUT=ser_data;
  parity:TX_OUT=par_bit;
  endcase    
end 
endmodule 
