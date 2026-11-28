module TOP_UART_TX #(
parameter data_width = 8
)(
input                  CLK,RST,
input 				   PAR_EN,PAR_TYP,DATA_VALID,
input [data_width-1:0] P_DATA,
output                 TX_OUT,Busy
);

parameter start_bit = 1'b0;
parameter stop_bit = 1'b1;

wire ser_data,ser_done,ser_en;
wire [1:0] mux_sel;
wire par_bit;


serializer #(.data_width(data_width) ) DUT0 (
.RST(RST),
.CLK(CLK),
.P_DATA(P_DATA),
.ser_en(ser_en),
.ser_done(ser_done),
.ser_data(ser_data)
);

FSM DUT1 (
.RST(RST),
.CLK(CLK),
.PAR_EN(PAR_EN),
.DATA_VALID(DATA_VALID),
.ser_done(ser_done),
.ser_en(ser_en),
.mux_sel(mux_sel),
.Busy(Busy)
);

parity_Calc #(.data_width(data_width) )DUT2 (
.CLK(CLK),
.RST(RST),
.P_DATA(P_DATA),
.DATA_VALID(DATA_VALID),
.PAR_TYP(PAR_TYP),
.par_bit(par_bit)
);

MUX DUT3 (
.mux_sel(mux_sel),
.ser_data(ser_data),
.par_bit(par_bit),
.TX_OUT(TX_OUT)
);

endmodule
