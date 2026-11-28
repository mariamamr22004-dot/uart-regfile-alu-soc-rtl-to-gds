module UART_TOP #(
parameter data_width = 8
)(
input 					RST, 
// UART TX
input 					TX_CLK, 
input [data_width-1:0]  TX_IN_P,
input 					TX_IN_V,
output 					TX_OUT_S,
output  				TX_OUT_V,// = Busy
// UART RX
input 					RX_CLK,
input 					RX_IN_S,
output [data_width-1:0] RX_OUT_P,
output  				RX_OUT_V,

input 					PAR_TYP,
input 					PAR_EN,
input [5:0] 			prescale,
output 					par_err,
output 					stp_err

);

UART_RX_TOP #(
.data_width(data_width)
) UART_RX(
.CLK(RX_CLK),
.RST(RST),  
.PAR_TYP(PAR_TYP),
.PAR_EN(PAR_EN),
.RX_IN(RX_IN_S),
.prescale(prescale),
.Data_valid(RX_OUT_V),
.par_err(par_err),
.stp_err(stp_err),
.P_DATA(RX_OUT_P)
);

TOP_UART_TX #(
.data_width(data_width)
) UART_TX(
.CLK(TX_CLK),
.RST(RST),
.PAR_EN(PAR_EN),
.PAR_TYP(PAR_TYP),
.DATA_VALID(TX_IN_V),
.P_DATA(TX_IN_P),
.TX_OUT(TX_OUT_S),
.Busy(TX_OUT_V)
);
endmodule