module FSM (
input RST,CLK,  
input wire PAR_EN,DATA_VALID,ser_done,
output reg ser_en,Busy,
output reg [1:0] mux_sel 
);

typedef enum bit [2:0] {
IDEL   = 3'b000,
START  = 3'b001,
DATA   = 3'b011,
PARITY = 3'b010,
STOP   = 3'b110
} state;
state current_state,next_state;


always @(*)
begin
next_state=current_state;
ser_en=1'b0;
Busy=1'b1;
mux_sel=2'b01;  
begin  
  case (current_state)
  IDEL :begin mux_sel=2'b01;if(DATA_VALID) next_state=START;Busy=1'b0;
  end 

  START:begin mux_sel=2'b00;ser_en=1'b1;next_state=DATA;Busy=1'b1;
  end 

  DATA :begin ser_en=1'b1;
    mux_sel=2'b10;
    case({ser_done,PAR_EN})
    2'b11  :begin next_state=PARITY;
    end 
    2'b10  :begin next_state=STOP;
    end 
    default:begin next_state=current_state;
    end 
    endcase
  end  
   
  PARITY:begin mux_sel=2'b11;next_state=STOP;
  end 
  
  STOP  :begin mux_sel=2'b01;next_state=IDEL;
  end
  endcase 
  
end
end  

always @(posedge CLK or negedge RST)
begin
if (!RST) begin
current_state<=IDEL;
end 
else begin
current_state<=next_state;   
end  
end  
endmodule 
