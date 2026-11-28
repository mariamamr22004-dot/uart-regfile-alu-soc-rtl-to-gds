module ASYNC_FIFO #(
parameter DATA_WIDTH = 8 ,
parameter FIFO_DEPTH = 6 ,
parameter ADDR_WIDTH = 3,
parameter PTR_WIDTH  = 4
)(
input	wire						W_CLK,
input	wire						W_RST,
input	wire						W_INC,
input	wire						R_CLK,
input	wire						R_RST,
input	wire						R_INC,
input	wire	[DATA_WIDTH-1:0]	WR_DATA,
output	wire						FULL,
output	wire						EMPTY,
output	wire	[DATA_WIDTH-1:0]	RD_DATA
);
wire W_CLK_EN = W_INC & ~ FULL;
wire [PTR_WIDTH-1 :0] SYNC_W2R;
wire [PTR_WIDTH-1 :0] W_ptr;
wire [ADDR_WIDTH-1:0] W_Addr;
wire [PTR_WIDTH-1 :0] SYNC_R2W;
wire [PTR_WIDTH-1 :0] R_ptr;
wire [ADDR_WIDTH-1:0] R_Addr;

FIFO_MEM_CNTRL #(
.DATA_WIDTH(DATA_WIDTH),
.FIFO_DEPTH(FIFO_DEPTH),
.ADDR_WIDTH(ADDR_WIDTH)
) DUT0 (
.W_CLK(W_CLK),
.W_RST(W_RST),
.W_Addr(W_Addr),
.W_CLK_EN(W_CLK_EN),
.WR_DATA(WR_DATA),
.RD_DATA(RD_DATA),
.R_Addr(R_Addr)
);

FIFO_WR #(
.ADDR_WIDTH(ADDR_WIDTH),
.PTR_WIDTH(PTR_WIDTH)
) DUT1 (
.W_CLK(W_CLK),
.W_RST(W_RST),
.W_INC(W_INC),
.W_Addr(W_Addr),
.W_ptr(W_ptr),
.FULL(FULL),
.SYNC_R2W(SYNC_R2W)
);

FIFO_RD #(
.ADDR_WIDTH(ADDR_WIDTH),
.PTR_WIDTH(PTR_WIDTH)
) DUT2 (
.R_CLK(R_CLK),
.R_RST(R_RST),
.R_INC(R_INC),
.R_Addr(R_Addr),
.R_ptr(R_ptr),
.EMPTY(EMPTY),
.SYNC_W2R(SYNC_W2R)
);

DF_SYNC #(
.PTR_WIDTH(PTR_WIDTH)
) DUT3(
.CLK(R_CLK),
.RST(R_RST),
.ptr(W_ptr),
.SYNC(SYNC_W2R)
);

DF_SYNC #(
.PTR_WIDTH(PTR_WIDTH)
) DUT4(
.CLK(W_CLK),
.RST(W_RST),
.ptr(R_ptr),
.SYNC(SYNC_R2W)
);
endmodule

