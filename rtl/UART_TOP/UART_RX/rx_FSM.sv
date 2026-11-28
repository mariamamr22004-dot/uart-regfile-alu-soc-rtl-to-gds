module FSM_RX (
input       CLK,RST,  
input       RX_IN,PAR_EN,par_err,strt_glitch,stp_err,
input [4:0] bit_cnt,
input [6:0] edge_cnt,
input [5:0] prescale,
output reg  par_chk_en,strt_chk_en,stp_chk_en,rst_cnt,
output reg  Data_valid,deser_en,enable,dat_samp_en
);
typedef enum bit [2:0]{
IDEL   =3'b000,
START  =3'b001,
DATA   =3'b011,
PARITY =3'b010,
STOP   =3'b110
}state; 
state current_state,next_state;
reg Data_valid_reg ;

always @(posedge CLK or negedge RST)
begin
if(!RST)begin
current_state<= IDEL;
Data_valid <= 1'b0;
end else begin 
current_state<= next_state;
Data_valid <= Data_valid_reg;  
end 
end


always @(*)
begin 
rst_cnt      =0;   
par_chk_en   =(current_state==PARITY);
strt_chk_en  =(current_state==START); 
stp_chk_en   =(current_state==STOP);
Data_valid_reg =(current_state==STOP)? ~(par_err|stp_err):0;  
deser_en     =(bit_cnt>=1&&bit_cnt<=8);
enable       =(current_state != IDEL);
dat_samp_en  =(current_state != IDEL);
next_state   =current_state; 
  case(current_state)
  IDEL   :begin 
          if(RX_IN == 0)begin 
          rst_cnt    =1'b1; 
          next_state =START;
          end 
          end
  START  :begin
          if (edge_cnt == prescale - 1) begin  
          if(!strt_glitch)next_state=DATA;
          else next_state=IDEL;
          end
          end   
  DATA   :begin 
          if (edge_cnt == prescale - 1) begin  
          if(bit_cnt==8)begin
          if(PAR_EN)next_state=PARITY;
          else next_state=STOP;
          end 
          end
          end 
  PARITY :begin
          if (edge_cnt == prescale - 1)
          next_state=STOP; 
          end
   STOP  :begin
          if (edge_cnt == prescale - 1) begin
          if(RX_IN==0)begin 
          rst_cnt    =1'b1; 
          next_state =START;
          end   
          else next_state=IDEL;
          end
          end
   endcase   
end 
endmodule
