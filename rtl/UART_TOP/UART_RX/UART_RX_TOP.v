
module UART_RX_TOP #(
parameter data_width = 8
)(
input                   CLK,RST,  
input                   PAR_TYP,PAR_EN,
input                   RX_IN,
input  [5:0]            prescale,
output                  Data_valid,par_err,stp_err,
output [data_width-1:0] P_DATA
);
wire par_chk_en,strt_chk_en,stp_chk_en,deser_en,enable,dat_samp_en;
wire strt_glitch;
wire [4:0] bit_cnt;
wire [6:0] edge_cnt;
wire sampled_bit;
wire rst_cnt;

FSM_RX DUT0 (
.CLK(CLK),
.RST(RST),
.rst_cnt(rst_cnt),
.RX_IN(RX_IN),
.PAR_EN(PAR_EN),
.par_chk_en(par_chk_en),
.par_err(par_err),
.strt_chk_en(strt_chk_en),
.strt_glitch(strt_glitch),
.stp_chk_en(stp_chk_en),
.stp_err(stp_err),
.Data_valid(Data_valid),
.deser_en(deser_en),
.enable(enable),
.bit_cnt(bit_cnt),
.edge_cnt(edge_cnt),
.dat_samp_en(dat_samp_en),
.prescale(prescale)
);

parity_check #(.data_width(data_width) ) DUT1 (
.CLK(CLK),
.RST(RST),
.bit_cnt(bit_cnt),
.prescale(prescale),
.edge_cnt(edge_cnt),
.PAR_TYP(PAR_TYP),
.par_chk_en(par_chk_en),
.sampled_bit(sampled_bit),
.par_err(par_err),
.P_DATA(P_DATA)
);

start_check DUT2 (
.CLK(CLK),
.RST(RST),
.edge_cnt(edge_cnt),
.prescale(prescale),
.strt_chk_en(strt_chk_en),
.sampled_bit(sampled_bit),
.strt_glitch(strt_glitch)
);

stop_check DUT3 (
.CLK(CLK),
.RST(RST),
.bit_cnt(bit_cnt),
.edge_cnt(edge_cnt),
.prescale(prescale),
.stp_chk_en(stp_chk_en),
.sampled_bit(sampled_bit),
.stp_err(stp_err)
);

deserializer #(.data_width(data_width) ) DUT4 (
.CLK(CLK),
.RST(RST),
.deser_en(deser_en),
.sampled_bit(sampled_bit),
.prescale(prescale),
.edge_cnt(edge_cnt),
.P_DATA(P_DATA)
);

edge_bit_counter DUT5 (
.CLK(CLK),
.RST(RST),
.rst_cnt(rst_cnt),
.enable(enable),
.bit_cnt(bit_cnt),
.prescale(prescale),
.PAR_EN(PAR_EN),
.edge_cnt(edge_cnt)
);

data_sampling DUT6 (
.CLK(CLK),
.RST(RST),
.edge_cnt(edge_cnt),
.dat_samp_en(dat_samp_en),
.RX_IN(RX_IN),
.prescale(prescale),
.sampled_bit(sampled_bit)
);

endmodule