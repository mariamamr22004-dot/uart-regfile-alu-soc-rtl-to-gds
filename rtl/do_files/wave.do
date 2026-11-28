onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix hexadecimal /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/P_DATA
add wave -noupdate /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/Data_valid
add wave -noupdate /tb_SYS_TOP/uut/D2_SYS_CTRL/current_state
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/REF_CLK
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/UART_CLK
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/RST
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/RX_IN_S
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/TX_OUT_S
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/TX_OUT_V
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/current_state
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/PAR_ERR
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/STP_ERR
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/REF_CLK
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/UART_CLK
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/RST
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/RX_IN_S
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/TX_OUT_S
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/current_state
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/PAR_ERR
add wave -noupdate -expand -group {SYS_TOP
} /tb_SYS_TOP/STP_ERR
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/CLK
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/RST
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/DUT0/current_state
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/DUT0/next_state
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/par_err
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/stp_err
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/PAR_TYP
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/PAR_EN
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/RX_IN
add wave -noupdate -group UART_RX -radix unsigned /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/prescale
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/par_chk_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/strt_chk_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/stp_chk_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/deser_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/enable
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/dat_samp_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/strt_glitch
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/bit_cnt
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/edge_cnt
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/sampled_bit
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/rst_cnt
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/CLK
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/RST
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/DUT0/current_state
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/DUT0/next_state
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/par_err
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/stp_err
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/PAR_TYP
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/PAR_EN
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/RX_IN
add wave -noupdate -group UART_RX -radix unsigned /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/prescale
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/par_chk_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/strt_chk_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/stp_chk_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/deser_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/enable
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/dat_samp_en
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/strt_glitch
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/bit_cnt
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/edge_cnt
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/sampled_bit
add wave -noupdate -group UART_RX /tb_SYS_TOP/uut/D4_UART_TOP/UART_RX/rst_cnt
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/CLK
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/RST
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/bus_enable
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/unsync_bus
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/enable_pulse
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/sync_bus
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/sync_stages
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/pulse_flop
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/generated_pulse
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/CLK
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/RST
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/bus_enable
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/unsync_bus
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/enable_pulse
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/sync_bus
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/sync_stages
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/pulse_flop
add wave -noupdate -group Data_SYNC /tb_SYS_TOP/uut/D3_RDATA_SYNC/generated_pulse
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/CLK
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RST
add wave -noupdate -group {SYS_CTRL
} -radix hexadecimal /tb_SYS_TOP/uut/D2_SYS_CTRL/sync_bus
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/next_state
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/ALU_FUN
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/ALU_FUN_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/Enable
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/Enable_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/CLK_EN
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/CLK_EN_next
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/ALU_OUT
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/OUT_VALID
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/WrEn
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/WrEn_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RdEn
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RdEn_next
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/Address
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/Address_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/addr_reg
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/addr_next
add wave -noupdate -group {SYS_CTRL
} -radix hexadecimal /tb_SYS_TOP/uut/D2_SYS_CTRL/WrData
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/WrData_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RdData_Valid
add wave -noupdate -group {SYS_CTRL
} -radix hexadecimal /tb_SYS_TOP/uut/D2_SYS_CTRL/RdData
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/enable_pulse_d
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/FULL
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/W_INC
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/W_INC_next
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/FIFO_WrData
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/FIFO_WrData_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/clk_div_en
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/CLK
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RST
add wave -noupdate -group {SYS_CTRL
} -radix hexadecimal /tb_SYS_TOP/uut/D2_SYS_CTRL/sync_bus
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/next_state
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/ALU_FUN
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/ALU_FUN_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/Enable
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/Enable_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/CLK_EN
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/CLK_EN_next
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/ALU_OUT
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/OUT_VALID
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/WrEn
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/WrEn_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RdEn
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RdEn_next
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/Address
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/Address_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/addr_reg
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/addr_next
add wave -noupdate -group {SYS_CTRL
} -radix hexadecimal /tb_SYS_TOP/uut/D2_SYS_CTRL/WrData
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/WrData_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/RdData_Valid
add wave -noupdate -group {SYS_CTRL
} -radix hexadecimal /tb_SYS_TOP/uut/D2_SYS_CTRL/RdData
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/enable_pulse_d
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/FULL
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/W_INC
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/W_INC_next
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/FIFO_WrData
add wave -noupdate -group {SYS_CTRL
} -radix unsigned /tb_SYS_TOP/uut/D2_SYS_CTRL/FIFO_WrData_next
add wave -noupdate -group {SYS_CTRL
} /tb_SYS_TOP/uut/D2_SYS_CTRL/clk_div_en
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/CLK
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RST
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/WrData
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/Address
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/WrEn
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RdEn
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RdData_Valid
add wave -noupdate -group RegFile -radix unsigned /tb_SYS_TOP/uut/D9_Register_File/REG0
add wave -noupdate -group RegFile -radix unsigned /tb_SYS_TOP/uut/D9_Register_File/REG1
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/REG2
add wave -noupdate -group RegFile -radix unsigned /tb_SYS_TOP/uut/D9_Register_File/REG3
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RdData
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/i
add wave -noupdate -group RegFile -radix unsigned -childformat {{{/tb_SYS_TOP/uut/D9_Register_File/register[15]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[14]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[13]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[12]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[11]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[10]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[9]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[8]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[7]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[6]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[5]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[4]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3]} -radix hexadecimal -childformat {{{/tb_SYS_TOP/uut/D9_Register_File/register[3][7]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][6]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][5]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][4]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][3]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][2]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][1]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][0]} -radix hexadecimal}}} {{/tb_SYS_TOP/uut/D9_Register_File/register[2]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[1]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[0]} -radix hexadecimal}} -subitemconfig {{/tb_SYS_TOP/uut/D9_Register_File/register[15]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[14]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[13]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[12]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[11]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[10]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[9]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[8]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[7]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[6]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[5]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[4]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3]} {-height 15 -radix hexadecimal -childformat {{{/tb_SYS_TOP/uut/D9_Register_File/register[3][7]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][6]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][5]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][4]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][3]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][2]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][1]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][0]} -radix hexadecimal}}} {/tb_SYS_TOP/uut/D9_Register_File/register[3][7]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][6]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][5]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][4]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][3]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][2]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][1]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][0]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[2]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[1]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[0]} {-height 15 -radix hexadecimal}} /tb_SYS_TOP/uut/D9_Register_File/register
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/CLK
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RST
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/WrData
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/Address
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/WrEn
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RdEn
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RdData_Valid
add wave -noupdate -group RegFile -radix unsigned /tb_SYS_TOP/uut/D9_Register_File/REG0
add wave -noupdate -group RegFile -radix unsigned /tb_SYS_TOP/uut/D9_Register_File/REG1
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/REG2
add wave -noupdate -group RegFile -radix unsigned /tb_SYS_TOP/uut/D9_Register_File/REG3
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/RdData
add wave -noupdate -group RegFile /tb_SYS_TOP/uut/D9_Register_File/i
add wave -noupdate -group RegFile -radix unsigned -childformat {{{/tb_SYS_TOP/uut/D9_Register_File/register[15]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[14]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[13]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[12]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[11]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[10]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[9]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[8]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[7]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[6]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[5]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[4]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3]} -radix hexadecimal -childformat {{{/tb_SYS_TOP/uut/D9_Register_File/register[3][7]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][6]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][5]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][4]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][3]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][2]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][1]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][0]} -radix hexadecimal}}} {{/tb_SYS_TOP/uut/D9_Register_File/register[2]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[1]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[0]} -radix hexadecimal}} -subitemconfig {{/tb_SYS_TOP/uut/D9_Register_File/register[15]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[14]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[13]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[12]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[11]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[10]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[9]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[8]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[7]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[6]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[5]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[4]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3]} {-height 15 -radix hexadecimal -childformat {{{/tb_SYS_TOP/uut/D9_Register_File/register[3][7]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][6]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][5]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][4]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][3]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][2]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][1]} -radix hexadecimal} {{/tb_SYS_TOP/uut/D9_Register_File/register[3][0]} -radix hexadecimal}}} {/tb_SYS_TOP/uut/D9_Register_File/register[3][7]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][6]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][5]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][4]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][3]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][2]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][1]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[3][0]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[2]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[1]} {-height 15 -radix hexadecimal} {/tb_SYS_TOP/uut/D9_Register_File/register[0]} {-height 15 -radix hexadecimal}} /tb_SYS_TOP/uut/D9_Register_File/register
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/clk
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/RST
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/Enable
add wave -noupdate -group ALU -radix unsigned /tb_SYS_TOP/uut/D11_ALU/A
add wave -noupdate -group ALU -radix unsigned /tb_SYS_TOP/uut/D11_ALU/B
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/ALU_FUN
add wave -noupdate -group ALU -radix binary /tb_SYS_TOP/uut/D11_ALU/ALU_OUT
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/OUT_VALID
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/clk
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/RST
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/Enable
add wave -noupdate -group ALU -radix unsigned /tb_SYS_TOP/uut/D11_ALU/A
add wave -noupdate -group ALU -radix unsigned /tb_SYS_TOP/uut/D11_ALU/B
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/ALU_FUN
add wave -noupdate -group ALU -radix binary /tb_SYS_TOP/uut/D11_ALU/ALU_OUT
add wave -noupdate -group ALU /tb_SYS_TOP/uut/D11_ALU/OUT_VALID
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_CLK
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_RST
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_INC
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_CLK
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_RST
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_INC
add wave -noupdate -group {ASYNC_
FIFO} -radix unsigned /tb_SYS_TOP/uut/D5_ASYNC_FIFO/WR_DATA
add wave -noupdate -group {ASYNC_
FIFO} -radix unsigned /tb_SYS_TOP/uut/D5_ASYNC_FIFO/RD_DATA
add wave -noupdate -group {ASYNC_
FIFO} -radix unsigned /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_Addr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/FULL
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/EMPTY
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_CLK_EN
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/SYNC_W2R
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_ptr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_Addr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/SYNC_R2W
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_ptr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_CLK
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_RST
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_INC
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_CLK
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_RST
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_INC
add wave -noupdate -group {ASYNC_
FIFO} -radix unsigned /tb_SYS_TOP/uut/D5_ASYNC_FIFO/WR_DATA
add wave -noupdate -group {ASYNC_
FIFO} -radix unsigned /tb_SYS_TOP/uut/D5_ASYNC_FIFO/RD_DATA
add wave -noupdate -group {ASYNC_
FIFO} -radix unsigned /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_Addr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/FULL
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/EMPTY
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_CLK_EN
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/SYNC_W2R
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_ptr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/W_Addr
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/SYNC_R2W
add wave -noupdate -group {ASYNC_
FIFO} /tb_SYS_TOP/uut/D5_ASYNC_FIFO/R_ptr
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/CLK
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/RST
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/PAR_EN
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/PAR_TYP
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DATA_VALID
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/P_DATA
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/TX_OUT
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/Busy
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/ser_data
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/ser_done
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/ser_en
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/mux_sel
add wave -noupdate -group {UART_TX
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/par_bit
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/RST
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/CLK
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/PAR_EN
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/DATA_VALID
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/ser_done
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/ser_en
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/Busy
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/mux_sel
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/next_state
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/RST
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/CLK
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/PAR_EN
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/DATA_VALID
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/ser_done
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/ser_en
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/Busy
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/mux_sel
add wave -noupdate -group {UART_FSM
} /tb_SYS_TOP/uut/D4_UART_TOP/UART_TX/DUT1/next_state
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/RST
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/CLK
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/SYNC_RST
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/sync_flop
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/RST
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/CLK
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/SYNC_RST
add wave -noupdate -group {RST_SYNC_RF
} /tb_SYS_TOP/uut/D0_RST_SYNC_REF_CLK/sync_flop
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/RST
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/CLK
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/SYNC_RST
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/sync_flop
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/RST
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/CLK
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/SYNC_RST
add wave -noupdate -group {RST_SYNC_UART
} /tb_SYS_TOP/uut/D1_RST_SYNC_UART/sync_flop
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/CLK
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/RST
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/LVL_SIG
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/PULSE_SIG
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/lvl_d
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/CLK
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/RST
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/LVL_SIG
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/PULSE_SIG
add wave -noupdate -group {PULSE_GEN
} /tb_SYS_TOP/uut/D6_PULSE_GEN/lvl_d
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_ref_clk
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_rst_n
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_clk_en
add wave -noupdate -group RX_CLK -radix decimal /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_div_ratio
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/o_div_clk
add wave -noupdate -group RX_CLK -radix unsigned /tb_SYS_TOP/uut/D7_ClkDiv_RX/half
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/CLK_DIV_EN
add wave -noupdate -group RX_CLK -radix unsigned /tb_SYS_TOP/uut/D7_ClkDiv_RX/count
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/out_clk_temp
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_ref_clk
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_rst_n
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_clk_en
add wave -noupdate -group RX_CLK -radix decimal /tb_SYS_TOP/uut/D7_ClkDiv_RX/i_div_ratio
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/o_div_clk
add wave -noupdate -group RX_CLK -radix unsigned /tb_SYS_TOP/uut/D7_ClkDiv_RX/half
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/CLK_DIV_EN
add wave -noupdate -group RX_CLK -radix unsigned /tb_SYS_TOP/uut/D7_ClkDiv_RX/count
add wave -noupdate -group RX_CLK /tb_SYS_TOP/uut/D7_ClkDiv_RX/out_clk_temp
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_ref_clk
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_rst_n
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_clk_en
add wave -noupdate -group {TX_CLK
} -radix unsigned /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_div_ratio
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/o_div_clk
add wave -noupdate -group {TX_CLK
} -radix unsigned /tb_SYS_TOP/uut/D8_ClkDiv_TX/half
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/CLK_DIV_EN
add wave -noupdate -group {TX_CLK
} -radix unsigned /tb_SYS_TOP/uut/D8_ClkDiv_TX/count
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/out_clk_temp
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_ref_clk
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_rst_n
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_clk_en
add wave -noupdate -group {TX_CLK
} -radix unsigned /tb_SYS_TOP/uut/D8_ClkDiv_TX/i_div_ratio
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/o_div_clk
add wave -noupdate -group {TX_CLK
} -radix unsigned /tb_SYS_TOP/uut/D8_ClkDiv_TX/half
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/CLK_DIV_EN
add wave -noupdate -group {TX_CLK
} -radix unsigned /tb_SYS_TOP/uut/D8_ClkDiv_TX/count
add wave -noupdate -group {TX_CLK
} /tb_SYS_TOP/uut/D8_ClkDiv_TX/out_clk_temp
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/RST
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/TX_CLK
add wave -noupdate -group {UART_TOP
} -radix unsigned /tb_SYS_TOP/uut/D4_UART_TOP/TX_IN_P
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/TX_IN_V
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/TX_OUT_S
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/TX_OUT_V
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/RX_CLK
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/RX_IN_S
add wave -noupdate -group {UART_TOP
} -radix unsigned /tb_SYS_TOP/uut/D4_UART_TOP/RX_OUT_P
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/RX_OUT_V
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/PAR_TYP
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/PAR_EN
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/prescale
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/par_err
add wave -noupdate -group {UART_TOP
} /tb_SYS_TOP/uut/D4_UART_TOP/stp_err
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 6} {487951598 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 218
configure wave -valuecolwidth 151
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {1661799794 ps}
