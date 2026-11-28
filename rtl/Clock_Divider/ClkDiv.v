
module ClkDiv (
input  wire       i_ref_clk,i_rst_n,i_clk_en,
input  wire [7:0] i_div_ratio,
output wire  	  o_div_clk
);
wire      [7:0] half = i_div_ratio/2;
wire            CLK_DIV_EN = i_clk_en && (i_div_ratio != 0) &&(i_div_ratio != 1);
reg       [7:0] count; 
reg             out_clk_temp; 

assign o_div_clk=(CLK_DIV_EN)? out_clk_temp:i_ref_clk;
always @(posedge i_ref_clk  or negedge   i_rst_n ) begin
if(!i_rst_n)  begin
	out_clk_temp <= 0;
    count     <= 0;
end	
else if(CLK_DIV_EN ) begin
	 if(i_div_ratio[0]==0) begin
		if(count == half )begin
			out_clk_temp  <= !out_clk_temp;
			count     <= 1;
	    end else	
		    count     <= count + 1;
	 end else if((count == half ) || (count == half+1 ))begin
			out_clk_temp  <= !out_clk_temp;
			count     <= 1;
	    end else
            count     <= count + 1;				
end else if(i_div_ratio == 0 || i_div_ratio == 1) begin
	out_clk_temp <= !out_clk_temp;
    end	
end

endmodule
