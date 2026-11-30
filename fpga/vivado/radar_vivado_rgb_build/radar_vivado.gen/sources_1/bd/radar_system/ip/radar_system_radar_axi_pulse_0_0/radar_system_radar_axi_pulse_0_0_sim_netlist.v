// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Mon Nov 30 15:01:12 2026
// Host        : DESKTOP-FKE42VV running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Dell/zynq-radar-sp/fpga/vivado/radar_vivado_rgb_build/radar_vivado.gen/sources_1/bd/radar_system/ip/radar_system_radar_axi_pulse_0_0/radar_system_radar_axi_pulse_0_0_sim_netlist.v
// Design      : radar_system_radar_axi_pulse_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "radar_system_radar_axi_pulse_0_0,radar_axi_pulse,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "radar_axi_pulse,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module radar_system_radar_axi_pulse_0_0
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    tx_gate,
    rx_packet_led,
    result_led,
    reply_queued_led);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ACLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN radar_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN radar_system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [5:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input s_axi_rready;
  output tx_gate;
  output rx_packet_led;
  output result_led;
  output reply_queued_led;

  wire \<const0> ;
  wire reply_queued_led;
  wire result_led;
  wire rx_packet_led;
  wire s_axi_aclk;
  wire [5:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire [1:1]\^s_axi_bresp ;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [1:1]\^s_axi_rresp ;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire tx_gate;
  wire [0:0]NLW_inst_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_inst_s_axi_rresp_UNCONNECTED;

  assign s_axi_bresp[1] = \^s_axi_bresp [1];
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \^s_axi_rresp [1];
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* COUNTER_WIDTH = "32" *) 
  (* REG_CONTROL = "6'b000000" *) 
  (* REG_PRI_TICKS = "6'b001000" *) 
  (* REG_PULSE_COUNT = "6'b010000" *) 
  (* REG_PW_TICKS = "6'b000100" *) 
  (* REG_REPLY_EVENT = "6'b011100" *) 
  (* REG_RESULT_EVENT = "6'b010100" *) 
  (* REG_RX_EVENT = "6'b011000" *) 
  (* REG_STATUS = "6'b001100" *) 
  radar_system_radar_axi_pulse_0_0_radar_axi_pulse inst
       (.reply_queued_led(reply_queued_led),
        .result_led(result_led),
        .rx_packet_led(rx_packet_led),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bresp({\^s_axi_bresp ,NLW_inst_s_axi_bresp_UNCONNECTED[0]}),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rresp({\^s_axi_rresp ,NLW_inst_s_axi_rresp_UNCONNECTED[0]}),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid),
        .tx_gate(tx_gate));
endmodule

(* COUNTER_WIDTH = "32" *) (* ORIG_REF_NAME = "radar_axi_pulse" *) (* REG_CONTROL = "6'b000000" *) 
(* REG_PRI_TICKS = "6'b001000" *) (* REG_PULSE_COUNT = "6'b010000" *) (* REG_PW_TICKS = "6'b000100" *) 
(* REG_REPLY_EVENT = "6'b011100" *) (* REG_RESULT_EVENT = "6'b010100" *) (* REG_RX_EVENT = "6'b011000" *) 
(* REG_STATUS = "6'b001100" *) 
module radar_system_radar_axi_pulse_0_0_radar_axi_pulse
   (s_axi_aclk,
    s_axi_aresetn,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    tx_gate,
    rx_packet_led,
    result_led,
    reply_queued_led);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK" *) (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN" *) input s_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST" *) (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *) input s_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWADDR" *) input [5:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARADDR" *) input [5:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RREADY" *) input s_axi_rready;
  output tx_gate;
  output rx_packet_led;
  output result_led;
  output reply_queued_led;

  wire \<const0> ;
  wire aw_handshake;
  wire aw_hold_valid;
  wire aw_hold_valid_i_1_n_0;
  wire [5:0]awaddr_hold;
  wire bresp_error_i_2_n_0;
  wire bresp_error_i_6_n_0;
  wire clear;
  wire [31:7]p_1_in;
  wire p_1_in__0;
  wire p_6_in;
  wire [31:0]pri_ticks_reg;
  wire \pri_ticks_reg[15]_i_1_n_0 ;
  wire \pri_ticks_reg[23]_i_1_n_0 ;
  wire \pri_ticks_reg[31]_i_1_n_0 ;
  wire \pri_ticks_reg[31]_i_2_n_0 ;
  wire \pri_ticks_reg[7]_i_1_n_0 ;
  wire pulse_core_n_3;
  wire pulse_core_n_4;
  wire pulse_core_n_5;
  wire pulse_core_n_6;
  wire pulse_core_n_7;
  wire \pulse_count_reg[0]_i_2_n_0 ;
  wire [31:0]pulse_count_reg_reg;
  wire \pulse_count_reg_reg[0]_i_1_n_0 ;
  wire \pulse_count_reg_reg[0]_i_1_n_1 ;
  wire \pulse_count_reg_reg[0]_i_1_n_2 ;
  wire \pulse_count_reg_reg[0]_i_1_n_3 ;
  wire \pulse_count_reg_reg[0]_i_1_n_4 ;
  wire \pulse_count_reg_reg[0]_i_1_n_5 ;
  wire \pulse_count_reg_reg[0]_i_1_n_6 ;
  wire \pulse_count_reg_reg[0]_i_1_n_7 ;
  wire \pulse_count_reg_reg[12]_i_1_n_0 ;
  wire \pulse_count_reg_reg[12]_i_1_n_1 ;
  wire \pulse_count_reg_reg[12]_i_1_n_2 ;
  wire \pulse_count_reg_reg[12]_i_1_n_3 ;
  wire \pulse_count_reg_reg[12]_i_1_n_4 ;
  wire \pulse_count_reg_reg[12]_i_1_n_5 ;
  wire \pulse_count_reg_reg[12]_i_1_n_6 ;
  wire \pulse_count_reg_reg[12]_i_1_n_7 ;
  wire \pulse_count_reg_reg[16]_i_1_n_0 ;
  wire \pulse_count_reg_reg[16]_i_1_n_1 ;
  wire \pulse_count_reg_reg[16]_i_1_n_2 ;
  wire \pulse_count_reg_reg[16]_i_1_n_3 ;
  wire \pulse_count_reg_reg[16]_i_1_n_4 ;
  wire \pulse_count_reg_reg[16]_i_1_n_5 ;
  wire \pulse_count_reg_reg[16]_i_1_n_6 ;
  wire \pulse_count_reg_reg[16]_i_1_n_7 ;
  wire \pulse_count_reg_reg[20]_i_1_n_0 ;
  wire \pulse_count_reg_reg[20]_i_1_n_1 ;
  wire \pulse_count_reg_reg[20]_i_1_n_2 ;
  wire \pulse_count_reg_reg[20]_i_1_n_3 ;
  wire \pulse_count_reg_reg[20]_i_1_n_4 ;
  wire \pulse_count_reg_reg[20]_i_1_n_5 ;
  wire \pulse_count_reg_reg[20]_i_1_n_6 ;
  wire \pulse_count_reg_reg[20]_i_1_n_7 ;
  wire \pulse_count_reg_reg[24]_i_1_n_0 ;
  wire \pulse_count_reg_reg[24]_i_1_n_1 ;
  wire \pulse_count_reg_reg[24]_i_1_n_2 ;
  wire \pulse_count_reg_reg[24]_i_1_n_3 ;
  wire \pulse_count_reg_reg[24]_i_1_n_4 ;
  wire \pulse_count_reg_reg[24]_i_1_n_5 ;
  wire \pulse_count_reg_reg[24]_i_1_n_6 ;
  wire \pulse_count_reg_reg[24]_i_1_n_7 ;
  wire \pulse_count_reg_reg[28]_i_1_n_1 ;
  wire \pulse_count_reg_reg[28]_i_1_n_2 ;
  wire \pulse_count_reg_reg[28]_i_1_n_3 ;
  wire \pulse_count_reg_reg[28]_i_1_n_4 ;
  wire \pulse_count_reg_reg[28]_i_1_n_5 ;
  wire \pulse_count_reg_reg[28]_i_1_n_6 ;
  wire \pulse_count_reg_reg[28]_i_1_n_7 ;
  wire \pulse_count_reg_reg[4]_i_1_n_0 ;
  wire \pulse_count_reg_reg[4]_i_1_n_1 ;
  wire \pulse_count_reg_reg[4]_i_1_n_2 ;
  wire \pulse_count_reg_reg[4]_i_1_n_3 ;
  wire \pulse_count_reg_reg[4]_i_1_n_4 ;
  wire \pulse_count_reg_reg[4]_i_1_n_5 ;
  wire \pulse_count_reg_reg[4]_i_1_n_6 ;
  wire \pulse_count_reg_reg[4]_i_1_n_7 ;
  wire \pulse_count_reg_reg[8]_i_1_n_0 ;
  wire \pulse_count_reg_reg[8]_i_1_n_1 ;
  wire \pulse_count_reg_reg[8]_i_1_n_2 ;
  wire \pulse_count_reg_reg[8]_i_1_n_3 ;
  wire \pulse_count_reg_reg[8]_i_1_n_4 ;
  wire \pulse_count_reg_reg[8]_i_1_n_5 ;
  wire \pulse_count_reg_reg[8]_i_1_n_6 ;
  wire \pulse_count_reg_reg[8]_i_1_n_7 ;
  wire pulse_start;
  wire [31:0]pw_ticks_reg;
  wire pw_ticks_reg1;
  wire \pw_ticks_reg[0]_i_1_n_0 ;
  wire \pw_ticks_reg[10]_i_1_n_0 ;
  wire \pw_ticks_reg[11]_i_1_n_0 ;
  wire \pw_ticks_reg[12]_i_1_n_0 ;
  wire \pw_ticks_reg[13]_i_1_n_0 ;
  wire \pw_ticks_reg[14]_i_1_n_0 ;
  wire \pw_ticks_reg[15]_i_2_n_0 ;
  wire \pw_ticks_reg[16]_i_1_n_0 ;
  wire \pw_ticks_reg[17]_i_1_n_0 ;
  wire \pw_ticks_reg[18]_i_1_n_0 ;
  wire \pw_ticks_reg[19]_i_1_n_0 ;
  wire \pw_ticks_reg[1]_i_1_n_0 ;
  wire \pw_ticks_reg[20]_i_1_n_0 ;
  wire \pw_ticks_reg[21]_i_1_n_0 ;
  wire \pw_ticks_reg[22]_i_1_n_0 ;
  wire \pw_ticks_reg[23]_i_2_n_0 ;
  wire \pw_ticks_reg[24]_i_1_n_0 ;
  wire \pw_ticks_reg[25]_i_1_n_0 ;
  wire \pw_ticks_reg[26]_i_1_n_0 ;
  wire \pw_ticks_reg[27]_i_1_n_0 ;
  wire \pw_ticks_reg[28]_i_1_n_0 ;
  wire \pw_ticks_reg[29]_i_1_n_0 ;
  wire \pw_ticks_reg[2]_i_1_n_0 ;
  wire \pw_ticks_reg[30]_i_1_n_0 ;
  wire \pw_ticks_reg[31]_i_2_n_0 ;
  wire \pw_ticks_reg[31]_i_3_n_0 ;
  wire \pw_ticks_reg[31]_i_4_n_0 ;
  wire \pw_ticks_reg[3]_i_1_n_0 ;
  wire \pw_ticks_reg[4]_i_1_n_0 ;
  wire \pw_ticks_reg[5]_i_1_n_0 ;
  wire \pw_ticks_reg[6]_i_1_n_0 ;
  wire \pw_ticks_reg[7]_i_2_n_0 ;
  wire \pw_ticks_reg[7]_i_3_n_0 ;
  wire \pw_ticks_reg[8]_i_1_n_0 ;
  wire \pw_ticks_reg[9]_i_1_n_0 ;
  wire reply_indicator_n_1;
  wire reply_queued_led;
  wire result_led;
  wire rresp_error_i_1_n_0;
  wire rx_packet_indicator_n_1;
  wire rx_packet_indicator_n_2;
  wire rx_packet_indicator_n_3;
  wire rx_packet_indicator_n_4;
  wire rx_packet_led;
  wire s_axi_aclk;
  wire [5:0]s_axi_araddr;
  wire s_axi_aresetn;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire [1:1]\^s_axi_bresp ;
  wire s_axi_bvalid;
  wire s_axi_bvalid_i_1_n_0;
  wire [31:0]s_axi_rdata;
  wire \s_axi_rdata[10]_i_1_n_0 ;
  wire \s_axi_rdata[11]_i_1_n_0 ;
  wire \s_axi_rdata[12]_i_1_n_0 ;
  wire \s_axi_rdata[13]_i_1_n_0 ;
  wire \s_axi_rdata[14]_i_1_n_0 ;
  wire \s_axi_rdata[15]_i_1_n_0 ;
  wire \s_axi_rdata[16]_i_1_n_0 ;
  wire \s_axi_rdata[17]_i_1_n_0 ;
  wire \s_axi_rdata[18]_i_1_n_0 ;
  wire \s_axi_rdata[19]_i_1_n_0 ;
  wire \s_axi_rdata[20]_i_1_n_0 ;
  wire \s_axi_rdata[21]_i_1_n_0 ;
  wire \s_axi_rdata[22]_i_1_n_0 ;
  wire \s_axi_rdata[23]_i_1_n_0 ;
  wire \s_axi_rdata[24]_i_1_n_0 ;
  wire \s_axi_rdata[25]_i_1_n_0 ;
  wire \s_axi_rdata[26]_i_1_n_0 ;
  wire \s_axi_rdata[27]_i_1_n_0 ;
  wire \s_axi_rdata[28]_i_1_n_0 ;
  wire \s_axi_rdata[29]_i_1_n_0 ;
  wire \s_axi_rdata[30]_i_1_n_0 ;
  wire \s_axi_rdata[31]_i_1_n_0 ;
  wire \s_axi_rdata[31]_i_2_n_0 ;
  wire \s_axi_rdata[31]_i_5_n_0 ;
  wire \s_axi_rdata[3]_i_1_n_0 ;
  wire \s_axi_rdata[4]_i_1_n_0 ;
  wire \s_axi_rdata[5]_i_1_n_0 ;
  wire \s_axi_rdata[6]_i_1_n_0 ;
  wire \s_axi_rdata[7]_i_1_n_0 ;
  wire \s_axi_rdata[8]_i_1_n_0 ;
  wire \s_axi_rdata[9]_i_1_n_0 ;
  wire s_axi_rready;
  wire [1:1]\^s_axi_rresp ;
  wire s_axi_rvalid;
  wire s_axi_rvalid_i_1_n_0;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire start_request_i_1_n_0;
  wire start_request_reg_n_0;
  wire stop_request;
  wire stop_request_i_1_n_0;
  wire stop_request_i_2_n_0;
  wire stop_request_i_3_n_0;
  wire stop_request_reg_n_0;
  wire tx_gate;
  wire w_handshake;
  wire w_hold_valid_i_1_n_0;
  wire w_hold_valid_reg_n_0;
  wire [31:0]wdata_hold;
  wire [3:0]wstrb_hold;
  wire [3:3]\NLW_pulse_count_reg_reg[28]_i_1_CO_UNCONNECTED ;

  assign s_axi_bresp[1] = \^s_axi_bresp [1];
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \^s_axi_rresp [1];
  assign s_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  LUT6 #(
    .INIT(64'h888A0002888A0000)) 
    aw_hold_valid_i_1
       (.I0(s_axi_aresetn),
        .I1(s_axi_bvalid),
        .I2(s_axi_wvalid),
        .I3(w_hold_valid_reg_n_0),
        .I4(aw_hold_valid),
        .I5(s_axi_awvalid),
        .O(aw_hold_valid_i_1_n_0));
  FDRE aw_hold_valid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(aw_hold_valid_i_1_n_0),
        .Q(aw_hold_valid),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h04)) 
    \awaddr_hold[5]_i_1 
       (.I0(s_axi_bvalid),
        .I1(s_axi_awvalid),
        .I2(aw_hold_valid),
        .O(aw_handshake));
  FDRE \awaddr_hold_reg[0] 
       (.C(s_axi_aclk),
        .CE(aw_handshake),
        .D(s_axi_awaddr[0]),
        .Q(awaddr_hold[0]),
        .R(clear));
  FDRE \awaddr_hold_reg[1] 
       (.C(s_axi_aclk),
        .CE(aw_handshake),
        .D(s_axi_awaddr[1]),
        .Q(awaddr_hold[1]),
        .R(clear));
  FDRE \awaddr_hold_reg[2] 
       (.C(s_axi_aclk),
        .CE(aw_handshake),
        .D(s_axi_awaddr[2]),
        .Q(awaddr_hold[2]),
        .R(clear));
  FDRE \awaddr_hold_reg[3] 
       (.C(s_axi_aclk),
        .CE(aw_handshake),
        .D(s_axi_awaddr[3]),
        .Q(awaddr_hold[3]),
        .R(clear));
  FDRE \awaddr_hold_reg[4] 
       (.C(s_axi_aclk),
        .CE(aw_handshake),
        .D(s_axi_awaddr[4]),
        .Q(awaddr_hold[4]),
        .R(clear));
  FDRE \awaddr_hold_reg[5] 
       (.C(s_axi_aclk),
        .CE(aw_handshake),
        .D(s_axi_awaddr[5]),
        .Q(awaddr_hold[5]),
        .R(clear));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    bresp_error_i_2
       (.I0(pw_ticks_reg1),
        .I1(p_6_in),
        .I2(\^s_axi_bresp ),
        .O(bresp_error_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFFF5740)) 
    bresp_error_i_3
       (.I0(rx_packet_indicator_n_3),
        .I1(stop_request_i_3_n_0),
        .I2(reply_indicator_n_1),
        .I3(bresp_error_i_6_n_0),
        .I4(rx_packet_indicator_n_4),
        .O(pw_ticks_reg1));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    bresp_error_i_6
       (.I0(s_axi_awaddr[4]),
        .I1(awaddr_hold[4]),
        .I2(s_axi_awaddr[5]),
        .I3(aw_hold_valid),
        .I4(awaddr_hold[5]),
        .O(bresp_error_i_6_n_0));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BRESP" *) 
  FDRE bresp_error_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(bresp_error_i_2_n_0),
        .Q(\^s_axi_bresp ),
        .R(clear));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \pri_ticks_reg[15]_i_1 
       (.I0(wstrb_hold[1]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[1]),
        .I3(\pri_ticks_reg[31]_i_2_n_0 ),
        .I4(\pw_ticks_reg[31]_i_4_n_0 ),
        .O(\pri_ticks_reg[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \pri_ticks_reg[23]_i_1 
       (.I0(wstrb_hold[2]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[2]),
        .I3(\pri_ticks_reg[31]_i_2_n_0 ),
        .I4(\pw_ticks_reg[31]_i_4_n_0 ),
        .O(\pri_ticks_reg[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \pri_ticks_reg[31]_i_1 
       (.I0(wstrb_hold[3]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[3]),
        .I3(\pri_ticks_reg[31]_i_2_n_0 ),
        .I4(\pw_ticks_reg[31]_i_4_n_0 ),
        .O(\pri_ticks_reg[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h000ACC0A)) 
    \pri_ticks_reg[31]_i_2 
       (.I0(s_axi_awaddr[3]),
        .I1(awaddr_hold[3]),
        .I2(s_axi_awaddr[2]),
        .I3(aw_hold_valid),
        .I4(awaddr_hold[2]),
        .O(\pri_ticks_reg[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8880008000000000)) 
    \pri_ticks_reg[7]_i_1 
       (.I0(\pri_ticks_reg[31]_i_2_n_0 ),
        .I1(p_6_in),
        .I2(s_axi_wstrb[0]),
        .I3(w_hold_valid_reg_n_0),
        .I4(wstrb_hold[0]),
        .I5(\pw_ticks_reg[7]_i_3_n_0 ),
        .O(\pri_ticks_reg[7]_i_1_n_0 ));
  FDRE \pri_ticks_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[0]_i_1_n_0 ),
        .Q(pri_ticks_reg[0]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[10]_i_1_n_0 ),
        .Q(pri_ticks_reg[10]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[11]_i_1_n_0 ),
        .Q(pri_ticks_reg[11]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[12]_i_1_n_0 ),
        .Q(pri_ticks_reg[12]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[13]_i_1_n_0 ),
        .Q(pri_ticks_reg[13]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[14]_i_1_n_0 ),
        .Q(pri_ticks_reg[14]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[15]_i_2_n_0 ),
        .Q(pri_ticks_reg[15]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[16] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[16]_i_1_n_0 ),
        .Q(pri_ticks_reg[16]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[17] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[17]_i_1_n_0 ),
        .Q(pri_ticks_reg[17]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[18] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[18]_i_1_n_0 ),
        .Q(pri_ticks_reg[18]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[19] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[19]_i_1_n_0 ),
        .Q(pri_ticks_reg[19]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[1]_i_1_n_0 ),
        .Q(pri_ticks_reg[1]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[20] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[20]_i_1_n_0 ),
        .Q(pri_ticks_reg[20]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[21] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[21]_i_1_n_0 ),
        .Q(pri_ticks_reg[21]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[22] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[22]_i_1_n_0 ),
        .Q(pri_ticks_reg[22]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[23] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[23]_i_1_n_0 ),
        .D(\pw_ticks_reg[23]_i_2_n_0 ),
        .Q(pri_ticks_reg[23]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[24] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[24]_i_1_n_0 ),
        .Q(pri_ticks_reg[24]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[25] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[25]_i_1_n_0 ),
        .Q(pri_ticks_reg[25]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[26] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[26]_i_1_n_0 ),
        .Q(pri_ticks_reg[26]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[27] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[27]_i_1_n_0 ),
        .Q(pri_ticks_reg[27]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[28] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[28]_i_1_n_0 ),
        .Q(pri_ticks_reg[28]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[29] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[29]_i_1_n_0 ),
        .Q(pri_ticks_reg[29]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[2]_i_1_n_0 ),
        .Q(pri_ticks_reg[2]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[30] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[30]_i_1_n_0 ),
        .Q(pri_ticks_reg[30]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[31] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[31]_i_1_n_0 ),
        .D(\pw_ticks_reg[31]_i_2_n_0 ),
        .Q(pri_ticks_reg[31]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[3]_i_1_n_0 ),
        .Q(pri_ticks_reg[3]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[4]_i_1_n_0 ),
        .Q(pri_ticks_reg[4]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[5]_i_1_n_0 ),
        .Q(pri_ticks_reg[5]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[6]_i_1_n_0 ),
        .Q(pri_ticks_reg[6]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[7]_i_1_n_0 ),
        .D(\pw_ticks_reg[7]_i_2_n_0 ),
        .Q(pri_ticks_reg[7]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[8]_i_1_n_0 ),
        .Q(pri_ticks_reg[8]),
        .R(clear));
  FDRE \pri_ticks_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(\pri_ticks_reg[15]_i_1_n_0 ),
        .D(\pw_ticks_reg[9]_i_1_n_0 ),
        .Q(pri_ticks_reg[9]),
        .R(clear));
  radar_system_radar_axi_pulse_0_0_radar_pulse_timing pulse_core
       (.D({pulse_core_n_3,pulse_core_n_4,pulse_core_n_5}),
        .Q(pw_ticks_reg),
        .\active_pri_ticks_reg[31]_0 (pri_ticks_reg),
        .busy_reg_0(stop_request_reg_n_0),
        .busy_reg_1(start_request_reg_n_0),
        .clear(clear),
        .pulse_count_reg_reg(pulse_count_reg_reg[2:0]),
        .pulse_start(pulse_start),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_araddr(s_axi_araddr),
        .s_axi_araddr_0_sp_1(pulse_core_n_6),
        .s_axi_araddr_3_sp_1(pulse_core_n_7),
        .s_axi_aresetn(s_axi_aresetn),
        .tx_gate_reg_0(tx_gate));
  LUT1 #(
    .INIT(2'h1)) 
    \pulse_count_reg[0]_i_2 
       (.I0(pulse_count_reg_reg[0]),
        .O(\pulse_count_reg[0]_i_2_n_0 ));
  FDRE \pulse_count_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[0]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[0]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\pulse_count_reg_reg[0]_i_1_n_0 ,\pulse_count_reg_reg[0]_i_1_n_1 ,\pulse_count_reg_reg[0]_i_1_n_2 ,\pulse_count_reg_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\pulse_count_reg_reg[0]_i_1_n_4 ,\pulse_count_reg_reg[0]_i_1_n_5 ,\pulse_count_reg_reg[0]_i_1_n_6 ,\pulse_count_reg_reg[0]_i_1_n_7 }),
        .S({pulse_count_reg_reg[3:1],\pulse_count_reg[0]_i_2_n_0 }));
  FDRE \pulse_count_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[8]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[10]),
        .R(clear));
  FDRE \pulse_count_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[8]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[11]),
        .R(clear));
  FDRE \pulse_count_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[12]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[12]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[12]_i_1 
       (.CI(\pulse_count_reg_reg[8]_i_1_n_0 ),
        .CO({\pulse_count_reg_reg[12]_i_1_n_0 ,\pulse_count_reg_reg[12]_i_1_n_1 ,\pulse_count_reg_reg[12]_i_1_n_2 ,\pulse_count_reg_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[12]_i_1_n_4 ,\pulse_count_reg_reg[12]_i_1_n_5 ,\pulse_count_reg_reg[12]_i_1_n_6 ,\pulse_count_reg_reg[12]_i_1_n_7 }),
        .S(pulse_count_reg_reg[15:12]));
  FDRE \pulse_count_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[12]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[13]),
        .R(clear));
  FDRE \pulse_count_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[12]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[14]),
        .R(clear));
  FDRE \pulse_count_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[12]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[15]),
        .R(clear));
  FDRE \pulse_count_reg_reg[16] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[16]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[16]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[16]_i_1 
       (.CI(\pulse_count_reg_reg[12]_i_1_n_0 ),
        .CO({\pulse_count_reg_reg[16]_i_1_n_0 ,\pulse_count_reg_reg[16]_i_1_n_1 ,\pulse_count_reg_reg[16]_i_1_n_2 ,\pulse_count_reg_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[16]_i_1_n_4 ,\pulse_count_reg_reg[16]_i_1_n_5 ,\pulse_count_reg_reg[16]_i_1_n_6 ,\pulse_count_reg_reg[16]_i_1_n_7 }),
        .S(pulse_count_reg_reg[19:16]));
  FDRE \pulse_count_reg_reg[17] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[16]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[17]),
        .R(clear));
  FDRE \pulse_count_reg_reg[18] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[16]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[18]),
        .R(clear));
  FDRE \pulse_count_reg_reg[19] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[16]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[19]),
        .R(clear));
  FDRE \pulse_count_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[0]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[1]),
        .R(clear));
  FDRE \pulse_count_reg_reg[20] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[20]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[20]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[20]_i_1 
       (.CI(\pulse_count_reg_reg[16]_i_1_n_0 ),
        .CO({\pulse_count_reg_reg[20]_i_1_n_0 ,\pulse_count_reg_reg[20]_i_1_n_1 ,\pulse_count_reg_reg[20]_i_1_n_2 ,\pulse_count_reg_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[20]_i_1_n_4 ,\pulse_count_reg_reg[20]_i_1_n_5 ,\pulse_count_reg_reg[20]_i_1_n_6 ,\pulse_count_reg_reg[20]_i_1_n_7 }),
        .S(pulse_count_reg_reg[23:20]));
  FDRE \pulse_count_reg_reg[21] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[20]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[21]),
        .R(clear));
  FDRE \pulse_count_reg_reg[22] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[20]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[22]),
        .R(clear));
  FDRE \pulse_count_reg_reg[23] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[20]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[23]),
        .R(clear));
  FDRE \pulse_count_reg_reg[24] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[24]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[24]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[24]_i_1 
       (.CI(\pulse_count_reg_reg[20]_i_1_n_0 ),
        .CO({\pulse_count_reg_reg[24]_i_1_n_0 ,\pulse_count_reg_reg[24]_i_1_n_1 ,\pulse_count_reg_reg[24]_i_1_n_2 ,\pulse_count_reg_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[24]_i_1_n_4 ,\pulse_count_reg_reg[24]_i_1_n_5 ,\pulse_count_reg_reg[24]_i_1_n_6 ,\pulse_count_reg_reg[24]_i_1_n_7 }),
        .S(pulse_count_reg_reg[27:24]));
  FDRE \pulse_count_reg_reg[25] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[24]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[25]),
        .R(clear));
  FDRE \pulse_count_reg_reg[26] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[24]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[26]),
        .R(clear));
  FDRE \pulse_count_reg_reg[27] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[24]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[27]),
        .R(clear));
  FDRE \pulse_count_reg_reg[28] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[28]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[28]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[28]_i_1 
       (.CI(\pulse_count_reg_reg[24]_i_1_n_0 ),
        .CO({\NLW_pulse_count_reg_reg[28]_i_1_CO_UNCONNECTED [3],\pulse_count_reg_reg[28]_i_1_n_1 ,\pulse_count_reg_reg[28]_i_1_n_2 ,\pulse_count_reg_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[28]_i_1_n_4 ,\pulse_count_reg_reg[28]_i_1_n_5 ,\pulse_count_reg_reg[28]_i_1_n_6 ,\pulse_count_reg_reg[28]_i_1_n_7 }),
        .S(pulse_count_reg_reg[31:28]));
  FDRE \pulse_count_reg_reg[29] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[28]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[29]),
        .R(clear));
  FDRE \pulse_count_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[0]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[2]),
        .R(clear));
  FDRE \pulse_count_reg_reg[30] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[28]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[30]),
        .R(clear));
  FDRE \pulse_count_reg_reg[31] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[28]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[31]),
        .R(clear));
  FDRE \pulse_count_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[0]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[3]),
        .R(clear));
  FDRE \pulse_count_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[4]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[4]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[4]_i_1 
       (.CI(\pulse_count_reg_reg[0]_i_1_n_0 ),
        .CO({\pulse_count_reg_reg[4]_i_1_n_0 ,\pulse_count_reg_reg[4]_i_1_n_1 ,\pulse_count_reg_reg[4]_i_1_n_2 ,\pulse_count_reg_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[4]_i_1_n_4 ,\pulse_count_reg_reg[4]_i_1_n_5 ,\pulse_count_reg_reg[4]_i_1_n_6 ,\pulse_count_reg_reg[4]_i_1_n_7 }),
        .S(pulse_count_reg_reg[7:4]));
  FDRE \pulse_count_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[4]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[5]),
        .R(clear));
  FDRE \pulse_count_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[4]_i_1_n_5 ),
        .Q(pulse_count_reg_reg[6]),
        .R(clear));
  FDRE \pulse_count_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[4]_i_1_n_4 ),
        .Q(pulse_count_reg_reg[7]),
        .R(clear));
  FDRE \pulse_count_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[8]_i_1_n_7 ),
        .Q(pulse_count_reg_reg[8]),
        .R(clear));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg_reg[8]_i_1 
       (.CI(\pulse_count_reg_reg[4]_i_1_n_0 ),
        .CO({\pulse_count_reg_reg[8]_i_1_n_0 ,\pulse_count_reg_reg[8]_i_1_n_1 ,\pulse_count_reg_reg[8]_i_1_n_2 ,\pulse_count_reg_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg_reg[8]_i_1_n_4 ,\pulse_count_reg_reg[8]_i_1_n_5 ,\pulse_count_reg_reg[8]_i_1_n_6 ,\pulse_count_reg_reg[8]_i_1_n_7 }),
        .S(pulse_count_reg_reg[11:8]));
  FDRE \pulse_count_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(pulse_start),
        .D(\pulse_count_reg_reg[8]_i_1_n_6 ),
        .Q(pulse_count_reg_reg[9]),
        .R(clear));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[0]_i_1 
       (.I0(wdata_hold[0]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[0]),
        .O(\pw_ticks_reg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[10]_i_1 
       (.I0(wdata_hold[10]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[10]),
        .O(\pw_ticks_reg[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[11]_i_1 
       (.I0(wdata_hold[11]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[11]),
        .O(\pw_ticks_reg[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[12]_i_1 
       (.I0(wdata_hold[12]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[12]),
        .O(\pw_ticks_reg[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[13]_i_1 
       (.I0(wdata_hold[13]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[13]),
        .O(\pw_ticks_reg[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[14]_i_1 
       (.I0(wdata_hold[14]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[14]),
        .O(\pw_ticks_reg[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \pw_ticks_reg[15]_i_1 
       (.I0(wstrb_hold[1]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[1]),
        .I3(\pw_ticks_reg[31]_i_3_n_0 ),
        .I4(\pw_ticks_reg[31]_i_4_n_0 ),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[15]_i_2 
       (.I0(wdata_hold[15]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[15]),
        .O(\pw_ticks_reg[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[16]_i_1 
       (.I0(wdata_hold[16]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[16]),
        .O(\pw_ticks_reg[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[17]_i_1 
       (.I0(wdata_hold[17]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[17]),
        .O(\pw_ticks_reg[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[18]_i_1 
       (.I0(wdata_hold[18]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[18]),
        .O(\pw_ticks_reg[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[19]_i_1 
       (.I0(wdata_hold[19]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[19]),
        .O(\pw_ticks_reg[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[1]_i_1 
       (.I0(wdata_hold[1]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[1]),
        .O(\pw_ticks_reg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[20]_i_1 
       (.I0(wdata_hold[20]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[20]),
        .O(\pw_ticks_reg[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[21]_i_1 
       (.I0(wdata_hold[21]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[21]),
        .O(\pw_ticks_reg[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[22]_i_1 
       (.I0(wdata_hold[22]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[22]),
        .O(\pw_ticks_reg[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \pw_ticks_reg[23]_i_1 
       (.I0(wstrb_hold[2]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[2]),
        .I3(\pw_ticks_reg[31]_i_3_n_0 ),
        .I4(\pw_ticks_reg[31]_i_4_n_0 ),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[23]_i_2 
       (.I0(wdata_hold[23]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[23]),
        .O(\pw_ticks_reg[23]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[24]_i_1 
       (.I0(wdata_hold[24]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[24]),
        .O(\pw_ticks_reg[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[25]_i_1 
       (.I0(wdata_hold[25]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[25]),
        .O(\pw_ticks_reg[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[26]_i_1 
       (.I0(wdata_hold[26]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[26]),
        .O(\pw_ticks_reg[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[27]_i_1 
       (.I0(wdata_hold[27]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[27]),
        .O(\pw_ticks_reg[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[28]_i_1 
       (.I0(wdata_hold[28]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[28]),
        .O(\pw_ticks_reg[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[29]_i_1 
       (.I0(wdata_hold[29]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[29]),
        .O(\pw_ticks_reg[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[2]_i_1 
       (.I0(wdata_hold[2]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[2]),
        .O(\pw_ticks_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[30]_i_1 
       (.I0(wdata_hold[30]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[30]),
        .O(\pw_ticks_reg[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hB8000000)) 
    \pw_ticks_reg[31]_i_1 
       (.I0(wstrb_hold[3]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[3]),
        .I3(\pw_ticks_reg[31]_i_3_n_0 ),
        .I4(\pw_ticks_reg[31]_i_4_n_0 ),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[31]_i_2 
       (.I0(wdata_hold[31]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[31]),
        .O(\pw_ticks_reg[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h000ACC0A)) 
    \pw_ticks_reg[31]_i_3 
       (.I0(s_axi_awaddr[2]),
        .I1(awaddr_hold[2]),
        .I2(s_axi_awaddr[3]),
        .I3(aw_hold_valid),
        .I4(awaddr_hold[3]),
        .O(\pw_ticks_reg[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \pw_ticks_reg[31]_i_4 
       (.I0(pw_ticks_reg1),
        .I1(stop_request_i_2_n_0),
        .I2(p_6_in),
        .O(\pw_ticks_reg[31]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[3]_i_1 
       (.I0(wdata_hold[3]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[3]),
        .O(\pw_ticks_reg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[4]_i_1 
       (.I0(wdata_hold[4]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[4]),
        .O(\pw_ticks_reg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[5]_i_1 
       (.I0(wdata_hold[5]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[5]),
        .O(\pw_ticks_reg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[6]_i_1 
       (.I0(wdata_hold[6]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[6]),
        .O(\pw_ticks_reg[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8880008000000000)) 
    \pw_ticks_reg[7]_i_1 
       (.I0(\pw_ticks_reg[31]_i_3_n_0 ),
        .I1(p_6_in),
        .I2(s_axi_wstrb[0]),
        .I3(w_hold_valid_reg_n_0),
        .I4(wstrb_hold[0]),
        .I5(\pw_ticks_reg[7]_i_3_n_0 ),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[7]_i_2 
       (.I0(wdata_hold[7]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[7]),
        .O(\pw_ticks_reg[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \pw_ticks_reg[7]_i_3 
       (.I0(stop_request_i_2_n_0),
        .I1(pw_ticks_reg1),
        .O(\pw_ticks_reg[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[8]_i_1 
       (.I0(wdata_hold[8]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[8]),
        .O(\pw_ticks_reg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \pw_ticks_reg[9]_i_1 
       (.I0(wdata_hold[9]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wdata[9]),
        .O(\pw_ticks_reg[9]_i_1_n_0 ));
  FDRE \pw_ticks_reg_reg[0] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[0]_i_1_n_0 ),
        .Q(pw_ticks_reg[0]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[10] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[10]_i_1_n_0 ),
        .Q(pw_ticks_reg[10]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[11] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[11]_i_1_n_0 ),
        .Q(pw_ticks_reg[11]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[12] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[12]_i_1_n_0 ),
        .Q(pw_ticks_reg[12]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[13] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[13]_i_1_n_0 ),
        .Q(pw_ticks_reg[13]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[14] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[14]_i_1_n_0 ),
        .Q(pw_ticks_reg[14]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[15] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[15]_i_2_n_0 ),
        .Q(pw_ticks_reg[15]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[16] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[16]_i_1_n_0 ),
        .Q(pw_ticks_reg[16]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[17] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[17]_i_1_n_0 ),
        .Q(pw_ticks_reg[17]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[18] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[18]_i_1_n_0 ),
        .Q(pw_ticks_reg[18]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[19] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[19]_i_1_n_0 ),
        .Q(pw_ticks_reg[19]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[1] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[1]_i_1_n_0 ),
        .Q(pw_ticks_reg[1]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[20] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[20]_i_1_n_0 ),
        .Q(pw_ticks_reg[20]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[21] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[21]_i_1_n_0 ),
        .Q(pw_ticks_reg[21]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[22] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[22]_i_1_n_0 ),
        .Q(pw_ticks_reg[22]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[23] 
       (.C(s_axi_aclk),
        .CE(p_1_in[23]),
        .D(\pw_ticks_reg[23]_i_2_n_0 ),
        .Q(pw_ticks_reg[23]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[24] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[24]_i_1_n_0 ),
        .Q(pw_ticks_reg[24]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[25] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[25]_i_1_n_0 ),
        .Q(pw_ticks_reg[25]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[26] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[26]_i_1_n_0 ),
        .Q(pw_ticks_reg[26]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[27] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[27]_i_1_n_0 ),
        .Q(pw_ticks_reg[27]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[28] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[28]_i_1_n_0 ),
        .Q(pw_ticks_reg[28]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[29] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[29]_i_1_n_0 ),
        .Q(pw_ticks_reg[29]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[2] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[2]_i_1_n_0 ),
        .Q(pw_ticks_reg[2]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[30] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[30]_i_1_n_0 ),
        .Q(pw_ticks_reg[30]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[31] 
       (.C(s_axi_aclk),
        .CE(p_1_in[31]),
        .D(\pw_ticks_reg[31]_i_2_n_0 ),
        .Q(pw_ticks_reg[31]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[3] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[3]_i_1_n_0 ),
        .Q(pw_ticks_reg[3]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[4] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[4]_i_1_n_0 ),
        .Q(pw_ticks_reg[4]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[5] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[5]_i_1_n_0 ),
        .Q(pw_ticks_reg[5]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[6] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[6]_i_1_n_0 ),
        .Q(pw_ticks_reg[6]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[7] 
       (.C(s_axi_aclk),
        .CE(p_1_in[7]),
        .D(\pw_ticks_reg[7]_i_2_n_0 ),
        .Q(pw_ticks_reg[7]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[8] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[8]_i_1_n_0 ),
        .Q(pw_ticks_reg[8]),
        .R(clear));
  FDRE \pw_ticks_reg_reg[9] 
       (.C(s_axi_aclk),
        .CE(p_1_in[15]),
        .D(\pw_ticks_reg[9]_i_1_n_0 ),
        .Q(pw_ticks_reg[9]),
        .R(clear));
  radar_system_radar_axi_pulse_0_0_radar_event_led reply_indicator
       (.Q(awaddr_hold[2]),
        .aw_hold_valid(aw_hold_valid),
        .\awaddr_hold_reg[2] (reply_indicator_n_1),
        .clear(clear),
        .\phase_reg[0]_0 (rx_packet_indicator_n_1),
        .reply_queued_led(reply_queued_led),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_awaddr(s_axi_awaddr[2]));
  radar_system_radar_axi_pulse_0_0_radar_event_led_0 result_indicator
       (.Q(wdata_hold[0]),
        .aw_hold_valid(aw_hold_valid),
        .clear(clear),
        .led_i_3_0(rx_packet_indicator_n_4),
        .led_i_3_1(rx_packet_indicator_n_3),
        .led_i_3_2(awaddr_hold[3]),
        .led_i_3_3(reply_indicator_n_1),
        .\phase_reg[3]_0 (w_hold_valid_reg_n_0),
        .\phase_reg[3]_1 (rx_packet_indicator_n_2),
        .result_led(result_led),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_awaddr(s_axi_awaddr[3]),
        .s_axi_wdata(s_axi_wdata[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFA9)) 
    rresp_error_i_1
       (.I0(s_axi_araddr[4]),
        .I1(s_axi_araddr[2]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[5]),
        .I4(s_axi_araddr[1]),
        .I5(s_axi_araddr[0]),
        .O(rresp_error_i_1_n_0));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RRESP" *) 
  FDRE rresp_error_reg
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(rresp_error_i_1_n_0),
        .Q(\^s_axi_rresp ),
        .R(clear));
  radar_system_radar_axi_pulse_0_0_radar_event_led_1 rx_packet_indicator
       (.Q(awaddr_hold),
        .aw_hold_valid(aw_hold_valid),
        .clear(clear),
        .led_i_3(wstrb_hold[0]),
        .p_6_in(p_6_in),
        .\phase_reg[0]_0 (wdata_hold[0]),
        .\phase_reg[0]_1 (w_hold_valid_reg_n_0),
        .\phase_reg[0]_2 (reply_indicator_n_1),
        .\pw_ticks_reg_reg[0] (s_axi_bvalid),
        .rx_packet_led(rx_packet_led),
        .s_axi_aclk(s_axi_aclk),
        .s_axi_aresetn(s_axi_aresetn),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awaddr_1_sp_1(rx_packet_indicator_n_4),
        .s_axi_awaddr_4_sp_1(rx_packet_indicator_n_3),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_wdata(s_axi_wdata[0]),
        .s_axi_wstrb(s_axi_wstrb[0]),
        .s_axi_wstrb_0_sp_1(rx_packet_indicator_n_2),
        .s_axi_wvalid(s_axi_wvalid),
        .\wdata_hold_reg[0] (rx_packet_indicator_n_1));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT1 #(
    .INIT(2'h1)) 
    s_axi_arready_INST_0
       (.I0(s_axi_rvalid),
        .O(s_axi_arready));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h1)) 
    s_axi_awready_INST_0
       (.I0(aw_hold_valid),
        .I1(s_axi_bvalid),
        .O(s_axi_awready));
  LUT6 #(
    .INIT(64'h55555555FCFCFC00)) 
    s_axi_bvalid_i_1
       (.I0(s_axi_bready),
        .I1(s_axi_awvalid),
        .I2(aw_hold_valid),
        .I3(w_hold_valid_reg_n_0),
        .I4(s_axi_wvalid),
        .I5(s_axi_bvalid),
        .O(s_axi_bvalid_i_1_n_0));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI BVALID" *) 
  FDRE s_axi_bvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_bvalid_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(clear));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[10]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[10]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[10]),
        .I4(pw_ticks_reg[10]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[11]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[11]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[11]),
        .I4(pw_ticks_reg[11]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[12]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[12]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[12]),
        .I4(pw_ticks_reg[12]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[13]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[13]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[13]),
        .I4(pw_ticks_reg[13]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[14]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[14]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[14]),
        .I4(pw_ticks_reg[14]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[15]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[15]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[15]),
        .I4(pw_ticks_reg[15]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[16]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[16]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[16]),
        .I4(pw_ticks_reg[16]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[17]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[17]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[17]),
        .I4(pw_ticks_reg[17]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[18]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[18]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[18]),
        .I4(pw_ticks_reg[18]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[18]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[19]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[19]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[19]),
        .I4(pw_ticks_reg[19]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[20]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[20]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[20]),
        .I4(pw_ticks_reg[20]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[20]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[21]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[21]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[21]),
        .I4(pw_ticks_reg[21]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[22]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[22]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[22]),
        .I4(pw_ticks_reg[22]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[23]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[23]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[23]),
        .I4(pw_ticks_reg[23]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[24]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[24]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[24]),
        .I4(pw_ticks_reg[24]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[25]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[25]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[25]),
        .I4(pw_ticks_reg[25]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[26]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[26]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[26]),
        .I4(pw_ticks_reg[26]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[27]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[27]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[27]),
        .I4(pw_ticks_reg[27]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[28]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[28]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[28]),
        .I4(pw_ticks_reg[28]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[29]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[29]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[29]),
        .I4(pw_ticks_reg[29]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[30]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[30]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[30]),
        .I4(pw_ticks_reg[30]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[30]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \s_axi_rdata[31]_i_1 
       (.I0(s_axi_arvalid),
        .I1(s_axi_rvalid),
        .O(\s_axi_rdata[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[31]_i_2 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[31]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[31]),
        .I4(pw_ticks_reg[31]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \s_axi_rdata[31]_i_5 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[4]),
        .I2(s_axi_araddr[5]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[0]),
        .I5(s_axi_araddr[3]),
        .O(\s_axi_rdata[31]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[3]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[3]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[3]),
        .I4(pw_ticks_reg[3]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[4]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[4]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[4]),
        .I4(pw_ticks_reg[4]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[5]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[5]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[5]),
        .I4(pw_ticks_reg[5]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[6]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[6]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[6]),
        .I4(pw_ticks_reg[6]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[7]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[7]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[7]),
        .I4(pw_ticks_reg[7]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[8]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[8]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[8]),
        .I4(pw_ticks_reg[8]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \s_axi_rdata[9]_i_1 
       (.I0(pulse_core_n_7),
        .I1(pulse_count_reg_reg[9]),
        .I2(pulse_core_n_6),
        .I3(pri_ticks_reg[9]),
        .I4(pw_ticks_reg[9]),
        .I5(\s_axi_rdata[31]_i_5_n_0 ),
        .O(\s_axi_rdata[9]_i_1_n_0 ));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[0] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(pulse_core_n_5),
        .Q(s_axi_rdata[0]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[10] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[10]_i_1_n_0 ),
        .Q(s_axi_rdata[10]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[11] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[11]_i_1_n_0 ),
        .Q(s_axi_rdata[11]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[12] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[12]_i_1_n_0 ),
        .Q(s_axi_rdata[12]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[13] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[13]_i_1_n_0 ),
        .Q(s_axi_rdata[13]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[14] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[14]_i_1_n_0 ),
        .Q(s_axi_rdata[14]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[15] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[15]_i_1_n_0 ),
        .Q(s_axi_rdata[15]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[16] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[16]_i_1_n_0 ),
        .Q(s_axi_rdata[16]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[17] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[17]_i_1_n_0 ),
        .Q(s_axi_rdata[17]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[18] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[18]_i_1_n_0 ),
        .Q(s_axi_rdata[18]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[19] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[19]_i_1_n_0 ),
        .Q(s_axi_rdata[19]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[1] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(pulse_core_n_4),
        .Q(s_axi_rdata[1]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[20] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[20]_i_1_n_0 ),
        .Q(s_axi_rdata[20]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[21] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[21]_i_1_n_0 ),
        .Q(s_axi_rdata[21]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[22] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[22]_i_1_n_0 ),
        .Q(s_axi_rdata[22]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[23] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[23]_i_1_n_0 ),
        .Q(s_axi_rdata[23]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[24] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[24]_i_1_n_0 ),
        .Q(s_axi_rdata[24]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[25] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[25]_i_1_n_0 ),
        .Q(s_axi_rdata[25]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[26] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[26]_i_1_n_0 ),
        .Q(s_axi_rdata[26]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[27] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[27]_i_1_n_0 ),
        .Q(s_axi_rdata[27]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[28] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[28]_i_1_n_0 ),
        .Q(s_axi_rdata[28]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[29] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[29]_i_1_n_0 ),
        .Q(s_axi_rdata[29]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[2] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(pulse_core_n_3),
        .Q(s_axi_rdata[2]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[30] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[30]_i_1_n_0 ),
        .Q(s_axi_rdata[30]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[31] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[31]_i_2_n_0 ),
        .Q(s_axi_rdata[31]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[3] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[3]_i_1_n_0 ),
        .Q(s_axi_rdata[3]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[4] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[4]_i_1_n_0 ),
        .Q(s_axi_rdata[4]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[5] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[5]_i_1_n_0 ),
        .Q(s_axi_rdata[5]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[6] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[6]_i_1_n_0 ),
        .Q(s_axi_rdata[6]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[7] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[7]_i_1_n_0 ),
        .Q(s_axi_rdata[7]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[8] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[8]_i_1_n_0 ),
        .Q(s_axi_rdata[8]),
        .R(clear));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RDATA" *) 
  FDRE \s_axi_rdata_reg[9] 
       (.C(s_axi_aclk),
        .CE(\s_axi_rdata[31]_i_1_n_0 ),
        .D(\s_axi_rdata[9]_i_1_n_0 ),
        .Q(s_axi_rdata[9]),
        .R(clear));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h2E)) 
    s_axi_rvalid_i_1
       (.I0(s_axi_arvalid),
        .I1(s_axi_rvalid),
        .I2(s_axi_rready),
        .O(s_axi_rvalid_i_1_n_0));
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI RVALID" *) 
  FDRE s_axi_rvalid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(s_axi_rvalid_i_1_n_0),
        .Q(s_axi_rvalid),
        .R(clear));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h1)) 
    s_axi_wready_INST_0
       (.I0(w_hold_valid_reg_n_0),
        .I1(s_axi_bvalid),
        .O(s_axi_wready));
  LUT6 #(
    .INIT(64'h0000000000200000)) 
    start_request_i_1
       (.I0(stop_request_i_2_n_0),
        .I1(reply_indicator_n_1),
        .I2(p_1_in__0),
        .I3(stop_request_i_3_n_0),
        .I4(\pw_ticks_reg[0]_i_1_n_0 ),
        .I5(stop_request),
        .O(start_request_i_1_n_0));
  FDRE start_request_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(start_request_i_1_n_0),
        .Q(start_request_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000000200000)) 
    stop_request_i_1
       (.I0(stop_request_i_2_n_0),
        .I1(reply_indicator_n_1),
        .I2(\pw_ticks_reg[1]_i_1_n_0 ),
        .I3(stop_request_i_3_n_0),
        .I4(p_1_in__0),
        .I5(stop_request),
        .O(stop_request_i_1_n_0));
  LUT6 #(
    .INIT(64'h0000000000440347)) 
    stop_request_i_2
       (.I0(awaddr_hold[5]),
        .I1(aw_hold_valid),
        .I2(s_axi_awaddr[5]),
        .I3(awaddr_hold[4]),
        .I4(s_axi_awaddr[4]),
        .I5(rx_packet_indicator_n_4),
        .O(stop_request_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    stop_request_i_3
       (.I0(awaddr_hold[3]),
        .I1(aw_hold_valid),
        .I2(s_axi_awaddr[3]),
        .O(stop_request_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    stop_request_i_4
       (.I0(wstrb_hold[0]),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wstrb[0]),
        .O(p_1_in__0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    stop_request_i_5
       (.I0(p_6_in),
        .I1(pw_ticks_reg1),
        .I2(s_axi_aresetn),
        .O(stop_request));
  FDRE stop_request_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(stop_request_i_1_n_0),
        .Q(stop_request_reg_n_0),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h880088008800AA20)) 
    w_hold_valid_i_1
       (.I0(s_axi_aresetn),
        .I1(s_axi_bvalid),
        .I2(s_axi_wvalid),
        .I3(w_hold_valid_reg_n_0),
        .I4(aw_hold_valid),
        .I5(s_axi_awvalid),
        .O(w_hold_valid_i_1_n_0));
  FDRE w_hold_valid_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(w_hold_valid_i_1_n_0),
        .Q(w_hold_valid_reg_n_0),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h10)) 
    \wdata_hold[31]_i_1 
       (.I0(s_axi_bvalid),
        .I1(w_hold_valid_reg_n_0),
        .I2(s_axi_wvalid),
        .O(w_handshake));
  FDRE \wdata_hold_reg[0] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[0]),
        .Q(wdata_hold[0]),
        .R(clear));
  FDRE \wdata_hold_reg[10] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[10]),
        .Q(wdata_hold[10]),
        .R(clear));
  FDRE \wdata_hold_reg[11] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[11]),
        .Q(wdata_hold[11]),
        .R(clear));
  FDRE \wdata_hold_reg[12] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[12]),
        .Q(wdata_hold[12]),
        .R(clear));
  FDRE \wdata_hold_reg[13] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[13]),
        .Q(wdata_hold[13]),
        .R(clear));
  FDRE \wdata_hold_reg[14] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[14]),
        .Q(wdata_hold[14]),
        .R(clear));
  FDRE \wdata_hold_reg[15] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[15]),
        .Q(wdata_hold[15]),
        .R(clear));
  FDRE \wdata_hold_reg[16] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[16]),
        .Q(wdata_hold[16]),
        .R(clear));
  FDRE \wdata_hold_reg[17] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[17]),
        .Q(wdata_hold[17]),
        .R(clear));
  FDRE \wdata_hold_reg[18] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[18]),
        .Q(wdata_hold[18]),
        .R(clear));
  FDRE \wdata_hold_reg[19] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[19]),
        .Q(wdata_hold[19]),
        .R(clear));
  FDRE \wdata_hold_reg[1] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[1]),
        .Q(wdata_hold[1]),
        .R(clear));
  FDRE \wdata_hold_reg[20] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[20]),
        .Q(wdata_hold[20]),
        .R(clear));
  FDRE \wdata_hold_reg[21] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[21]),
        .Q(wdata_hold[21]),
        .R(clear));
  FDRE \wdata_hold_reg[22] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[22]),
        .Q(wdata_hold[22]),
        .R(clear));
  FDRE \wdata_hold_reg[23] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[23]),
        .Q(wdata_hold[23]),
        .R(clear));
  FDRE \wdata_hold_reg[24] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[24]),
        .Q(wdata_hold[24]),
        .R(clear));
  FDRE \wdata_hold_reg[25] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[25]),
        .Q(wdata_hold[25]),
        .R(clear));
  FDRE \wdata_hold_reg[26] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[26]),
        .Q(wdata_hold[26]),
        .R(clear));
  FDRE \wdata_hold_reg[27] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[27]),
        .Q(wdata_hold[27]),
        .R(clear));
  FDRE \wdata_hold_reg[28] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[28]),
        .Q(wdata_hold[28]),
        .R(clear));
  FDRE \wdata_hold_reg[29] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[29]),
        .Q(wdata_hold[29]),
        .R(clear));
  FDRE \wdata_hold_reg[2] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[2]),
        .Q(wdata_hold[2]),
        .R(clear));
  FDRE \wdata_hold_reg[30] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[30]),
        .Q(wdata_hold[30]),
        .R(clear));
  FDRE \wdata_hold_reg[31] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[31]),
        .Q(wdata_hold[31]),
        .R(clear));
  FDRE \wdata_hold_reg[3] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[3]),
        .Q(wdata_hold[3]),
        .R(clear));
  FDRE \wdata_hold_reg[4] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[4]),
        .Q(wdata_hold[4]),
        .R(clear));
  FDRE \wdata_hold_reg[5] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[5]),
        .Q(wdata_hold[5]),
        .R(clear));
  FDRE \wdata_hold_reg[6] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[6]),
        .Q(wdata_hold[6]),
        .R(clear));
  FDRE \wdata_hold_reg[7] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[7]),
        .Q(wdata_hold[7]),
        .R(clear));
  FDRE \wdata_hold_reg[8] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[8]),
        .Q(wdata_hold[8]),
        .R(clear));
  FDRE \wdata_hold_reg[9] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wdata[9]),
        .Q(wdata_hold[9]),
        .R(clear));
  FDRE \wstrb_hold_reg[0] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wstrb[0]),
        .Q(wstrb_hold[0]),
        .R(clear));
  FDRE \wstrb_hold_reg[1] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wstrb[1]),
        .Q(wstrb_hold[1]),
        .R(clear));
  FDRE \wstrb_hold_reg[2] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wstrb[2]),
        .Q(wstrb_hold[2]),
        .R(clear));
  FDRE \wstrb_hold_reg[3] 
       (.C(s_axi_aclk),
        .CE(w_handshake),
        .D(s_axi_wstrb[3]),
        .Q(wstrb_hold[3]),
        .R(clear));
endmodule

(* ORIG_REF_NAME = "radar_event_led" *) 
module radar_system_radar_axi_pulse_0_0_radar_event_led
   (reply_queued_led,
    \awaddr_hold_reg[2] ,
    s_axi_aclk,
    clear,
    \phase_reg[0]_0 ,
    s_axi_awaddr,
    aw_hold_valid,
    Q,
    s_axi_aresetn);
  output reply_queued_led;
  output \awaddr_hold_reg[2] ;
  input s_axi_aclk;
  input clear;
  input \phase_reg[0]_0 ;
  input [0:0]s_axi_awaddr;
  input aw_hold_valid;
  input [0:0]Q;
  input s_axi_aresetn;

  wire [0:0]Q;
  wire active_i_1__1_n_0;
  wire active_reg_n_0;
  wire aw_hold_valid;
  wire \awaddr_hold_reg[2] ;
  wire clear;
  wire led_i_1__1_n_0;
  wire led_i_2__1_n_0;
  wire led_i_3__1_n_0;
  wire led_i_4__1_n_0;
  wire led_i_5__0_n_0;
  wire led_i_6__0_n_0;
  wire led_i_7__1_n_0;
  wire led_i_8__1_n_0;
  wire led_i_9__1_n_0;
  wire phase;
  wire \phase[0]_i_1_n_0 ;
  wire \phase[1]_i_1__1_n_0 ;
  wire \phase[2]_i_1__1_n_0 ;
  wire \phase[3]_i_1__1_n_0 ;
  wire \phase[4]_i_1__1_n_0 ;
  wire \phase[5]_i_1__1_n_0 ;
  wire \phase[5]_i_2__1_n_0 ;
  wire \phase[6]_i_1__1_n_0 ;
  wire \phase[7]_i_1__0_n_0 ;
  wire \phase[7]_i_3__1_n_0 ;
  wire \phase[7]_i_4__1_n_0 ;
  wire \phase_count[0]_i_2__1_n_0 ;
  wire \phase_count[0]_i_3__1_n_0 ;
  wire \phase_count[0]_i_4__1_n_0 ;
  wire \phase_count[0]_i_5__1_n_0 ;
  wire \phase_count[0]_i_6__1_n_0 ;
  wire \phase_count[12]_i_2__1_n_0 ;
  wire \phase_count[12]_i_3__1_n_0 ;
  wire \phase_count[12]_i_4__1_n_0 ;
  wire \phase_count[12]_i_5__1_n_0 ;
  wire \phase_count[16]_i_2__1_n_0 ;
  wire \phase_count[16]_i_3__1_n_0 ;
  wire \phase_count[16]_i_4__1_n_0 ;
  wire \phase_count[16]_i_5__1_n_0 ;
  wire \phase_count[20]_i_2__1_n_0 ;
  wire \phase_count[20]_i_3__1_n_0 ;
  wire \phase_count[20]_i_4__1_n_0 ;
  wire \phase_count[20]_i_5__1_n_0 ;
  wire \phase_count[24]_i_2__1_n_0 ;
  wire \phase_count[24]_i_3__1_n_0 ;
  wire \phase_count[4]_i_2__1_n_0 ;
  wire \phase_count[4]_i_3__1_n_0 ;
  wire \phase_count[4]_i_4__1_n_0 ;
  wire \phase_count[4]_i_5__1_n_0 ;
  wire \phase_count[8]_i_2__1_n_0 ;
  wire \phase_count[8]_i_3__1_n_0 ;
  wire \phase_count[8]_i_4__1_n_0 ;
  wire \phase_count[8]_i_5__1_n_0 ;
  wire [25:0]phase_count_reg;
  wire \phase_count_reg[0]_i_1__1_n_0 ;
  wire \phase_count_reg[0]_i_1__1_n_1 ;
  wire \phase_count_reg[0]_i_1__1_n_2 ;
  wire \phase_count_reg[0]_i_1__1_n_3 ;
  wire \phase_count_reg[0]_i_1__1_n_4 ;
  wire \phase_count_reg[0]_i_1__1_n_5 ;
  wire \phase_count_reg[0]_i_1__1_n_6 ;
  wire \phase_count_reg[0]_i_1__1_n_7 ;
  wire \phase_count_reg[12]_i_1__1_n_0 ;
  wire \phase_count_reg[12]_i_1__1_n_1 ;
  wire \phase_count_reg[12]_i_1__1_n_2 ;
  wire \phase_count_reg[12]_i_1__1_n_3 ;
  wire \phase_count_reg[12]_i_1__1_n_4 ;
  wire \phase_count_reg[12]_i_1__1_n_5 ;
  wire \phase_count_reg[12]_i_1__1_n_6 ;
  wire \phase_count_reg[12]_i_1__1_n_7 ;
  wire \phase_count_reg[16]_i_1__1_n_0 ;
  wire \phase_count_reg[16]_i_1__1_n_1 ;
  wire \phase_count_reg[16]_i_1__1_n_2 ;
  wire \phase_count_reg[16]_i_1__1_n_3 ;
  wire \phase_count_reg[16]_i_1__1_n_4 ;
  wire \phase_count_reg[16]_i_1__1_n_5 ;
  wire \phase_count_reg[16]_i_1__1_n_6 ;
  wire \phase_count_reg[16]_i_1__1_n_7 ;
  wire \phase_count_reg[20]_i_1__1_n_0 ;
  wire \phase_count_reg[20]_i_1__1_n_1 ;
  wire \phase_count_reg[20]_i_1__1_n_2 ;
  wire \phase_count_reg[20]_i_1__1_n_3 ;
  wire \phase_count_reg[20]_i_1__1_n_4 ;
  wire \phase_count_reg[20]_i_1__1_n_5 ;
  wire \phase_count_reg[20]_i_1__1_n_6 ;
  wire \phase_count_reg[20]_i_1__1_n_7 ;
  wire \phase_count_reg[24]_i_1__1_n_3 ;
  wire \phase_count_reg[24]_i_1__1_n_6 ;
  wire \phase_count_reg[24]_i_1__1_n_7 ;
  wire \phase_count_reg[4]_i_1__1_n_0 ;
  wire \phase_count_reg[4]_i_1__1_n_1 ;
  wire \phase_count_reg[4]_i_1__1_n_2 ;
  wire \phase_count_reg[4]_i_1__1_n_3 ;
  wire \phase_count_reg[4]_i_1__1_n_4 ;
  wire \phase_count_reg[4]_i_1__1_n_5 ;
  wire \phase_count_reg[4]_i_1__1_n_6 ;
  wire \phase_count_reg[4]_i_1__1_n_7 ;
  wire \phase_count_reg[8]_i_1__1_n_0 ;
  wire \phase_count_reg[8]_i_1__1_n_1 ;
  wire \phase_count_reg[8]_i_1__1_n_2 ;
  wire \phase_count_reg[8]_i_1__1_n_3 ;
  wire \phase_count_reg[8]_i_1__1_n_4 ;
  wire \phase_count_reg[8]_i_1__1_n_5 ;
  wire \phase_count_reg[8]_i_1__1_n_6 ;
  wire \phase_count_reg[8]_i_1__1_n_7 ;
  wire \phase_reg[0]_0 ;
  wire \phase_reg_n_0_[0] ;
  wire \phase_reg_n_0_[1] ;
  wire \phase_reg_n_0_[2] ;
  wire \phase_reg_n_0_[3] ;
  wire \phase_reg_n_0_[4] ;
  wire \phase_reg_n_0_[5] ;
  wire \phase_reg_n_0_[6] ;
  wire \phase_reg_n_0_[7] ;
  wire reply_queued_led;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [0:0]s_axi_awaddr;
  wire [3:1]\NLW_phase_count_reg[24]_i_1__1_CO_UNCONNECTED ;
  wire [3:2]\NLW_phase_count_reg[24]_i_1__1_O_UNCONNECTED ;

  LUT5 #(
    .INIT(32'h7777F000)) 
    active_i_1__1
       (.I0(led_i_3__1_n_0),
        .I1(led_i_2__1_n_0),
        .I2(\phase_reg[0]_0 ),
        .I3(\awaddr_hold_reg[2] ),
        .I4(active_reg_n_0),
        .O(active_i_1__1_n_0));
  FDRE active_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(active_i_1__1_n_0),
        .Q(active_reg_n_0),
        .R(clear));
  LUT6 #(
    .INIT(64'h00FFC0C05500C0C0)) 
    led_i_1__1
       (.I0(led_i_2__1_n_0),
        .I1(\phase_reg[0]_0 ),
        .I2(\awaddr_hold_reg[2] ),
        .I3(led_i_3__1_n_0),
        .I4(active_reg_n_0),
        .I5(reply_queued_led),
        .O(led_i_1__1_n_0));
  LUT5 #(
    .INIT(32'h00010000)) 
    led_i_2__1
       (.I0(\phase_reg_n_0_[4] ),
        .I1(\phase_reg_n_0_[5] ),
        .I2(\phase_reg_n_0_[6] ),
        .I3(\phase_reg_n_0_[7] ),
        .I4(led_i_4__1_n_0),
        .O(led_i_2__1_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    led_i_3__1
       (.I0(led_i_5__0_n_0),
        .I1(phase_count_reg[0]),
        .I2(phase_count_reg[1]),
        .I3(phase_count_reg[2]),
        .I4(led_i_6__0_n_0),
        .I5(led_i_7__1_n_0),
        .O(led_i_3__1_n_0));
  LUT3 #(
    .INIT(8'hB8)) 
    led_i_4
       (.I0(Q),
        .I1(aw_hold_valid),
        .I2(s_axi_awaddr),
        .O(\awaddr_hold_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    led_i_4__1
       (.I0(\phase_reg_n_0_[0] ),
        .I1(\phase_reg_n_0_[1] ),
        .I2(\phase_reg_n_0_[3] ),
        .I3(\phase_reg_n_0_[2] ),
        .O(led_i_4__1_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    led_i_5__0
       (.I0(phase_count_reg[9]),
        .I1(phase_count_reg[10]),
        .I2(phase_count_reg[12]),
        .I3(phase_count_reg[15]),
        .I4(phase_count_reg[20]),
        .I5(phase_count_reg[19]),
        .O(led_i_5__0_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    led_i_6__0
       (.I0(phase_count_reg[6]),
        .I1(phase_count_reg[5]),
        .I2(phase_count_reg[4]),
        .I3(phase_count_reg[3]),
        .O(led_i_6__0_n_0));
  LUT5 #(
    .INIT(32'h00020000)) 
    led_i_7__1
       (.I0(led_i_8__1_n_0),
        .I1(phase_count_reg[11]),
        .I2(phase_count_reg[8]),
        .I3(phase_count_reg[7]),
        .I4(led_i_9__1_n_0),
        .O(led_i_7__1_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    led_i_8__1
       (.I0(phase_count_reg[17]),
        .I1(phase_count_reg[16]),
        .I2(phase_count_reg[14]),
        .I3(phase_count_reg[13]),
        .O(led_i_8__1_n_0));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    led_i_9__1
       (.I0(phase_count_reg[18]),
        .I1(phase_count_reg[21]),
        .I2(phase_count_reg[23]),
        .I3(phase_count_reg[22]),
        .I4(phase_count_reg[25]),
        .I5(phase_count_reg[24]),
        .O(led_i_9__1_n_0));
  FDRE led_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(led_i_1__1_n_0),
        .Q(reply_queued_led),
        .R(clear));
  LUT6 #(
    .INIT(64'h3333FFFF4444F000)) 
    \phase[0]_i_1 
       (.I0(led_i_2__1_n_0),
        .I1(led_i_3__1_n_0),
        .I2(\phase_reg[0]_0 ),
        .I3(\awaddr_hold_reg[2] ),
        .I4(active_reg_n_0),
        .I5(\phase_reg_n_0_[0] ),
        .O(\phase[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \phase[1]_i_1__1 
       (.I0(led_i_2__1_n_0),
        .I1(\phase_reg_n_0_[0] ),
        .I2(\phase_reg_n_0_[1] ),
        .O(\phase[1]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h1540)) 
    \phase[2]_i_1__1 
       (.I0(led_i_2__1_n_0),
        .I1(\phase_reg_n_0_[0] ),
        .I2(\phase_reg_n_0_[1] ),
        .I3(\phase_reg_n_0_[2] ),
        .O(\phase[2]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h15554000)) 
    \phase[3]_i_1__1 
       (.I0(led_i_2__1_n_0),
        .I1(\phase_reg_n_0_[2] ),
        .I2(\phase_reg_n_0_[1] ),
        .I3(\phase_reg_n_0_[0] ),
        .I4(\phase_reg_n_0_[3] ),
        .O(\phase[3]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h00007FFF00008000)) 
    \phase[4]_i_1__1 
       (.I0(\phase_reg_n_0_[2] ),
        .I1(\phase_reg_n_0_[1] ),
        .I2(\phase_reg_n_0_[0] ),
        .I3(\phase_reg_n_0_[3] ),
        .I4(led_i_2__1_n_0),
        .I5(\phase_reg_n_0_[4] ),
        .O(\phase[4]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h12)) 
    \phase[5]_i_1__1 
       (.I0(\phase[5]_i_2__1_n_0 ),
        .I1(led_i_2__1_n_0),
        .I2(\phase_reg_n_0_[5] ),
        .O(\phase[5]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \phase[5]_i_2__1 
       (.I0(\phase_reg_n_0_[4] ),
        .I1(\phase_reg_n_0_[3] ),
        .I2(\phase_reg_n_0_[0] ),
        .I3(\phase_reg_n_0_[1] ),
        .I4(\phase_reg_n_0_[2] ),
        .O(\phase[5]_i_2__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h21)) 
    \phase[6]_i_1__1 
       (.I0(\phase[7]_i_4__1_n_0 ),
        .I1(led_i_2__1_n_0),
        .I2(\phase_reg_n_0_[6] ),
        .O(\phase[6]_i_1__1_n_0 ));
  LUT6 #(
    .INIT(64'h0000A808FFFFFFFF)) 
    \phase[7]_i_1__0 
       (.I0(\phase_reg[0]_0 ),
        .I1(s_axi_awaddr),
        .I2(aw_hold_valid),
        .I3(Q),
        .I4(active_reg_n_0),
        .I5(s_axi_aresetn),
        .O(\phase[7]_i_1__0_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \phase[7]_i_2__1 
       (.I0(active_reg_n_0),
        .I1(led_i_3__1_n_0),
        .O(phase));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h0B04)) 
    \phase[7]_i_3__1 
       (.I0(\phase[7]_i_4__1_n_0 ),
        .I1(\phase_reg_n_0_[6] ),
        .I2(led_i_2__1_n_0),
        .I3(\phase_reg_n_0_[7] ),
        .O(\phase[7]_i_3__1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \phase[7]_i_4__1 
       (.I0(\phase_reg_n_0_[2] ),
        .I1(\phase_reg_n_0_[1] ),
        .I2(\phase_reg_n_0_[0] ),
        .I3(\phase_reg_n_0_[3] ),
        .I4(\phase_reg_n_0_[4] ),
        .I5(\phase_reg_n_0_[5] ),
        .O(\phase[7]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_2__1 
       (.I0(phase_count_reg[0]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[0]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_3__1 
       (.I0(phase_count_reg[3]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[0]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_4__1 
       (.I0(phase_count_reg[2]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[0]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_5__1 
       (.I0(phase_count_reg[1]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[0]_i_5__1_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \phase_count[0]_i_6__1 
       (.I0(phase_count_reg[0]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[0]_i_6__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_2__1 
       (.I0(phase_count_reg[15]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[12]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_3__1 
       (.I0(phase_count_reg[14]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[12]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_4__1 
       (.I0(phase_count_reg[13]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[12]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_5__1 
       (.I0(phase_count_reg[12]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[12]_i_5__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_2__1 
       (.I0(phase_count_reg[19]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[16]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_3__1 
       (.I0(phase_count_reg[18]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[16]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_4__1 
       (.I0(phase_count_reg[17]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[16]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_5__1 
       (.I0(phase_count_reg[16]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[16]_i_5__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_2__1 
       (.I0(phase_count_reg[23]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[20]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_3__1 
       (.I0(phase_count_reg[22]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[20]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_4__1 
       (.I0(phase_count_reg[21]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[20]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_5__1 
       (.I0(phase_count_reg[20]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[20]_i_5__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[24]_i_2__1 
       (.I0(phase_count_reg[25]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[24]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[24]_i_3__1 
       (.I0(phase_count_reg[24]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[24]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_2__1 
       (.I0(phase_count_reg[7]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[4]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_3__1 
       (.I0(phase_count_reg[6]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[4]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_4__1 
       (.I0(phase_count_reg[5]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[4]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_5__1 
       (.I0(phase_count_reg[4]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[4]_i_5__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_2__1 
       (.I0(phase_count_reg[11]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[8]_i_2__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_3__1 
       (.I0(phase_count_reg[10]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[8]_i_3__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_4__1 
       (.I0(phase_count_reg[9]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[8]_i_4__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_5__1 
       (.I0(phase_count_reg[8]),
        .I1(led_i_3__1_n_0),
        .O(\phase_count[8]_i_5__1_n_0 ));
  FDRE \phase_count_reg[0] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__1_n_7 ),
        .Q(phase_count_reg[0]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[0]_i_1__1 
       (.CI(1'b0),
        .CO({\phase_count_reg[0]_i_1__1_n_0 ,\phase_count_reg[0]_i_1__1_n_1 ,\phase_count_reg[0]_i_1__1_n_2 ,\phase_count_reg[0]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\phase_count[0]_i_2__1_n_0 }),
        .O({\phase_count_reg[0]_i_1__1_n_4 ,\phase_count_reg[0]_i_1__1_n_5 ,\phase_count_reg[0]_i_1__1_n_6 ,\phase_count_reg[0]_i_1__1_n_7 }),
        .S({\phase_count[0]_i_3__1_n_0 ,\phase_count[0]_i_4__1_n_0 ,\phase_count[0]_i_5__1_n_0 ,\phase_count[0]_i_6__1_n_0 }));
  FDRE \phase_count_reg[10] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__1_n_5 ),
        .Q(phase_count_reg[10]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[11] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__1_n_4 ),
        .Q(phase_count_reg[11]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[12] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__1_n_7 ),
        .Q(phase_count_reg[12]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[12]_i_1__1 
       (.CI(\phase_count_reg[8]_i_1__1_n_0 ),
        .CO({\phase_count_reg[12]_i_1__1_n_0 ,\phase_count_reg[12]_i_1__1_n_1 ,\phase_count_reg[12]_i_1__1_n_2 ,\phase_count_reg[12]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[12]_i_1__1_n_4 ,\phase_count_reg[12]_i_1__1_n_5 ,\phase_count_reg[12]_i_1__1_n_6 ,\phase_count_reg[12]_i_1__1_n_7 }),
        .S({\phase_count[12]_i_2__1_n_0 ,\phase_count[12]_i_3__1_n_0 ,\phase_count[12]_i_4__1_n_0 ,\phase_count[12]_i_5__1_n_0 }));
  FDRE \phase_count_reg[13] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__1_n_6 ),
        .Q(phase_count_reg[13]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[14] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__1_n_5 ),
        .Q(phase_count_reg[14]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[15] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__1_n_4 ),
        .Q(phase_count_reg[15]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[16] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__1_n_7 ),
        .Q(phase_count_reg[16]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[16]_i_1__1 
       (.CI(\phase_count_reg[12]_i_1__1_n_0 ),
        .CO({\phase_count_reg[16]_i_1__1_n_0 ,\phase_count_reg[16]_i_1__1_n_1 ,\phase_count_reg[16]_i_1__1_n_2 ,\phase_count_reg[16]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[16]_i_1__1_n_4 ,\phase_count_reg[16]_i_1__1_n_5 ,\phase_count_reg[16]_i_1__1_n_6 ,\phase_count_reg[16]_i_1__1_n_7 }),
        .S({\phase_count[16]_i_2__1_n_0 ,\phase_count[16]_i_3__1_n_0 ,\phase_count[16]_i_4__1_n_0 ,\phase_count[16]_i_5__1_n_0 }));
  FDRE \phase_count_reg[17] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__1_n_6 ),
        .Q(phase_count_reg[17]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[18] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__1_n_5 ),
        .Q(phase_count_reg[18]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[19] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__1_n_4 ),
        .Q(phase_count_reg[19]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[1] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__1_n_6 ),
        .Q(phase_count_reg[1]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[20] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__1_n_7 ),
        .Q(phase_count_reg[20]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[20]_i_1__1 
       (.CI(\phase_count_reg[16]_i_1__1_n_0 ),
        .CO({\phase_count_reg[20]_i_1__1_n_0 ,\phase_count_reg[20]_i_1__1_n_1 ,\phase_count_reg[20]_i_1__1_n_2 ,\phase_count_reg[20]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[20]_i_1__1_n_4 ,\phase_count_reg[20]_i_1__1_n_5 ,\phase_count_reg[20]_i_1__1_n_6 ,\phase_count_reg[20]_i_1__1_n_7 }),
        .S({\phase_count[20]_i_2__1_n_0 ,\phase_count[20]_i_3__1_n_0 ,\phase_count[20]_i_4__1_n_0 ,\phase_count[20]_i_5__1_n_0 }));
  FDRE \phase_count_reg[21] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__1_n_6 ),
        .Q(phase_count_reg[21]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[22] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__1_n_5 ),
        .Q(phase_count_reg[22]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[23] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__1_n_4 ),
        .Q(phase_count_reg[23]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[24] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[24]_i_1__1_n_7 ),
        .Q(phase_count_reg[24]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[24]_i_1__1 
       (.CI(\phase_count_reg[20]_i_1__1_n_0 ),
        .CO({\NLW_phase_count_reg[24]_i_1__1_CO_UNCONNECTED [3:1],\phase_count_reg[24]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_phase_count_reg[24]_i_1__1_O_UNCONNECTED [3:2],\phase_count_reg[24]_i_1__1_n_6 ,\phase_count_reg[24]_i_1__1_n_7 }),
        .S({1'b0,1'b0,\phase_count[24]_i_2__1_n_0 ,\phase_count[24]_i_3__1_n_0 }));
  FDRE \phase_count_reg[25] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[24]_i_1__1_n_6 ),
        .Q(phase_count_reg[25]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[2] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__1_n_5 ),
        .Q(phase_count_reg[2]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[3] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__1_n_4 ),
        .Q(phase_count_reg[3]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[4] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__1_n_7 ),
        .Q(phase_count_reg[4]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[4]_i_1__1 
       (.CI(\phase_count_reg[0]_i_1__1_n_0 ),
        .CO({\phase_count_reg[4]_i_1__1_n_0 ,\phase_count_reg[4]_i_1__1_n_1 ,\phase_count_reg[4]_i_1__1_n_2 ,\phase_count_reg[4]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[4]_i_1__1_n_4 ,\phase_count_reg[4]_i_1__1_n_5 ,\phase_count_reg[4]_i_1__1_n_6 ,\phase_count_reg[4]_i_1__1_n_7 }),
        .S({\phase_count[4]_i_2__1_n_0 ,\phase_count[4]_i_3__1_n_0 ,\phase_count[4]_i_4__1_n_0 ,\phase_count[4]_i_5__1_n_0 }));
  FDRE \phase_count_reg[5] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__1_n_6 ),
        .Q(phase_count_reg[5]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[6] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__1_n_5 ),
        .Q(phase_count_reg[6]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[7] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__1_n_4 ),
        .Q(phase_count_reg[7]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_count_reg[8] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__1_n_7 ),
        .Q(phase_count_reg[8]),
        .R(\phase[7]_i_1__0_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[8]_i_1__1 
       (.CI(\phase_count_reg[4]_i_1__1_n_0 ),
        .CO({\phase_count_reg[8]_i_1__1_n_0 ,\phase_count_reg[8]_i_1__1_n_1 ,\phase_count_reg[8]_i_1__1_n_2 ,\phase_count_reg[8]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[8]_i_1__1_n_4 ,\phase_count_reg[8]_i_1__1_n_5 ,\phase_count_reg[8]_i_1__1_n_6 ,\phase_count_reg[8]_i_1__1_n_7 }),
        .S({\phase_count[8]_i_2__1_n_0 ,\phase_count[8]_i_3__1_n_0 ,\phase_count[8]_i_4__1_n_0 ,\phase_count[8]_i_5__1_n_0 }));
  FDRE \phase_count_reg[9] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__1_n_6 ),
        .Q(phase_count_reg[9]),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\phase[0]_i_1_n_0 ),
        .Q(\phase_reg_n_0_[0] ),
        .R(clear));
  FDRE \phase_reg[1] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[1]_i_1__1_n_0 ),
        .Q(\phase_reg_n_0_[1] ),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[2] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[2]_i_1__1_n_0 ),
        .Q(\phase_reg_n_0_[2] ),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[3] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[3]_i_1__1_n_0 ),
        .Q(\phase_reg_n_0_[3] ),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[4] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[4]_i_1__1_n_0 ),
        .Q(\phase_reg_n_0_[4] ),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[5] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[5]_i_1__1_n_0 ),
        .Q(\phase_reg_n_0_[5] ),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[6] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[6]_i_1__1_n_0 ),
        .Q(\phase_reg_n_0_[6] ),
        .R(\phase[7]_i_1__0_n_0 ));
  FDRE \phase_reg[7] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[7]_i_3__1_n_0 ),
        .Q(\phase_reg_n_0_[7] ),
        .R(\phase[7]_i_1__0_n_0 ));
endmodule

(* ORIG_REF_NAME = "radar_event_led" *) 
module radar_system_radar_axi_pulse_0_0_radar_event_led_0
   (result_led,
    s_axi_aclk,
    clear,
    s_axi_aresetn,
    Q,
    \phase_reg[3]_0 ,
    s_axi_wdata,
    \phase_reg[3]_1 ,
    led_i_3_0,
    led_i_3_1,
    led_i_3_2,
    aw_hold_valid,
    s_axi_awaddr,
    led_i_3_3);
  output result_led;
  input s_axi_aclk;
  input clear;
  input s_axi_aresetn;
  input [0:0]Q;
  input \phase_reg[3]_0 ;
  input [0:0]s_axi_wdata;
  input \phase_reg[3]_1 ;
  input led_i_3_0;
  input led_i_3_1;
  input [0:0]led_i_3_2;
  input aw_hold_valid;
  input [0:0]s_axi_awaddr;
  input led_i_3_3;

  wire [0:0]Q;
  wire active;
  wire active_i_1__0_n_0;
  wire active_reg_n_0;
  wire aw_hold_valid;
  wire clear;
  wire led_i_10__0_n_0;
  wire led_i_11__0_n_0;
  wire led_i_1__0_n_0;
  wire led_i_2__0_n_0;
  wire led_i_3_0;
  wire led_i_3_1;
  wire [0:0]led_i_3_2;
  wire led_i_3_3;
  wire led_i_4__0_n_0;
  wire led_i_5__1_n_0;
  wire led_i_6_n_0;
  wire led_i_7__0_n_0;
  wire led_i_8__0_n_0;
  wire led_i_9__0_n_0;
  wire phase;
  wire \phase[0]_i_1_n_0 ;
  wire \phase[1]_i_1__0_n_0 ;
  wire \phase[2]_i_1__0_n_0 ;
  wire \phase[3]_i_1__0_n_0 ;
  wire \phase[4]_i_1__0_n_0 ;
  wire \phase[5]_i_1__0_n_0 ;
  wire \phase[5]_i_2__0_n_0 ;
  wire \phase[6]_i_1__0_n_0 ;
  wire \phase[7]_i_1_n_0 ;
  wire \phase[7]_i_3__0_n_0 ;
  wire \phase[7]_i_4__0_n_0 ;
  wire \phase_count[0]_i_2__0_n_0 ;
  wire \phase_count[0]_i_3__0_n_0 ;
  wire \phase_count[0]_i_4__0_n_0 ;
  wire \phase_count[0]_i_5__0_n_0 ;
  wire \phase_count[0]_i_6__0_n_0 ;
  wire \phase_count[12]_i_2__0_n_0 ;
  wire \phase_count[12]_i_3__0_n_0 ;
  wire \phase_count[12]_i_4__0_n_0 ;
  wire \phase_count[12]_i_5__0_n_0 ;
  wire \phase_count[16]_i_2__0_n_0 ;
  wire \phase_count[16]_i_3__0_n_0 ;
  wire \phase_count[16]_i_4__0_n_0 ;
  wire \phase_count[16]_i_5__0_n_0 ;
  wire \phase_count[20]_i_2__0_n_0 ;
  wire \phase_count[20]_i_3__0_n_0 ;
  wire \phase_count[20]_i_4__0_n_0 ;
  wire \phase_count[20]_i_5__0_n_0 ;
  wire \phase_count[24]_i_2__0_n_0 ;
  wire \phase_count[24]_i_3__0_n_0 ;
  wire \phase_count[4]_i_2__0_n_0 ;
  wire \phase_count[4]_i_3__0_n_0 ;
  wire \phase_count[4]_i_4__0_n_0 ;
  wire \phase_count[4]_i_5__0_n_0 ;
  wire \phase_count[8]_i_2__0_n_0 ;
  wire \phase_count[8]_i_3__0_n_0 ;
  wire \phase_count[8]_i_4__0_n_0 ;
  wire \phase_count[8]_i_5__0_n_0 ;
  wire [25:0]phase_count_reg;
  wire \phase_count_reg[0]_i_1__0_n_0 ;
  wire \phase_count_reg[0]_i_1__0_n_1 ;
  wire \phase_count_reg[0]_i_1__0_n_2 ;
  wire \phase_count_reg[0]_i_1__0_n_3 ;
  wire \phase_count_reg[0]_i_1__0_n_4 ;
  wire \phase_count_reg[0]_i_1__0_n_5 ;
  wire \phase_count_reg[0]_i_1__0_n_6 ;
  wire \phase_count_reg[0]_i_1__0_n_7 ;
  wire \phase_count_reg[12]_i_1__0_n_0 ;
  wire \phase_count_reg[12]_i_1__0_n_1 ;
  wire \phase_count_reg[12]_i_1__0_n_2 ;
  wire \phase_count_reg[12]_i_1__0_n_3 ;
  wire \phase_count_reg[12]_i_1__0_n_4 ;
  wire \phase_count_reg[12]_i_1__0_n_5 ;
  wire \phase_count_reg[12]_i_1__0_n_6 ;
  wire \phase_count_reg[12]_i_1__0_n_7 ;
  wire \phase_count_reg[16]_i_1__0_n_0 ;
  wire \phase_count_reg[16]_i_1__0_n_1 ;
  wire \phase_count_reg[16]_i_1__0_n_2 ;
  wire \phase_count_reg[16]_i_1__0_n_3 ;
  wire \phase_count_reg[16]_i_1__0_n_4 ;
  wire \phase_count_reg[16]_i_1__0_n_5 ;
  wire \phase_count_reg[16]_i_1__0_n_6 ;
  wire \phase_count_reg[16]_i_1__0_n_7 ;
  wire \phase_count_reg[20]_i_1__0_n_0 ;
  wire \phase_count_reg[20]_i_1__0_n_1 ;
  wire \phase_count_reg[20]_i_1__0_n_2 ;
  wire \phase_count_reg[20]_i_1__0_n_3 ;
  wire \phase_count_reg[20]_i_1__0_n_4 ;
  wire \phase_count_reg[20]_i_1__0_n_5 ;
  wire \phase_count_reg[20]_i_1__0_n_6 ;
  wire \phase_count_reg[20]_i_1__0_n_7 ;
  wire \phase_count_reg[24]_i_1__0_n_3 ;
  wire \phase_count_reg[24]_i_1__0_n_6 ;
  wire \phase_count_reg[24]_i_1__0_n_7 ;
  wire \phase_count_reg[4]_i_1__0_n_0 ;
  wire \phase_count_reg[4]_i_1__0_n_1 ;
  wire \phase_count_reg[4]_i_1__0_n_2 ;
  wire \phase_count_reg[4]_i_1__0_n_3 ;
  wire \phase_count_reg[4]_i_1__0_n_4 ;
  wire \phase_count_reg[4]_i_1__0_n_5 ;
  wire \phase_count_reg[4]_i_1__0_n_6 ;
  wire \phase_count_reg[4]_i_1__0_n_7 ;
  wire \phase_count_reg[8]_i_1__0_n_0 ;
  wire \phase_count_reg[8]_i_1__0_n_1 ;
  wire \phase_count_reg[8]_i_1__0_n_2 ;
  wire \phase_count_reg[8]_i_1__0_n_3 ;
  wire \phase_count_reg[8]_i_1__0_n_4 ;
  wire \phase_count_reg[8]_i_1__0_n_5 ;
  wire \phase_count_reg[8]_i_1__0_n_6 ;
  wire \phase_count_reg[8]_i_1__0_n_7 ;
  wire \phase_reg[3]_0 ;
  wire \phase_reg[3]_1 ;
  wire \phase_reg_n_0_[0] ;
  wire \phase_reg_n_0_[1] ;
  wire \phase_reg_n_0_[2] ;
  wire \phase_reg_n_0_[3] ;
  wire \phase_reg_n_0_[4] ;
  wire \phase_reg_n_0_[5] ;
  wire \phase_reg_n_0_[6] ;
  wire \phase_reg_n_0_[7] ;
  wire result_led;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [0:0]s_axi_awaddr;
  wire [0:0]s_axi_wdata;
  wire [3:1]\NLW_phase_count_reg[24]_i_1__0_CO_UNCONNECTED ;
  wire [3:2]\NLW_phase_count_reg[24]_i_1__0_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFF70)) 
    active_i_1__0
       (.I0(led_i_4__0_n_0),
        .I1(led_i_2__0_n_0),
        .I2(active_reg_n_0),
        .I3(active),
        .O(active_i_1__0_n_0));
  FDRE active_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(active_i_1__0_n_0),
        .Q(active_reg_n_0),
        .R(clear));
  LUT4 #(
    .INIT(16'h0001)) 
    led_i_10__0
       (.I0(phase_count_reg[17]),
        .I1(phase_count_reg[16]),
        .I2(phase_count_reg[14]),
        .I3(phase_count_reg[13]),
        .O(led_i_10__0_n_0));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    led_i_11__0
       (.I0(phase_count_reg[18]),
        .I1(phase_count_reg[21]),
        .I2(phase_count_reg[23]),
        .I3(phase_count_reg[22]),
        .I4(phase_count_reg[25]),
        .I5(phase_count_reg[24]),
        .O(led_i_11__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hCFCCD0CC)) 
    led_i_1__0
       (.I0(led_i_2__0_n_0),
        .I1(active),
        .I2(led_i_4__0_n_0),
        .I3(active_reg_n_0),
        .I4(result_led),
        .O(led_i_1__0_n_0));
  LUT5 #(
    .INIT(32'h00010000)) 
    led_i_2__0
       (.I0(\phase_reg_n_0_[4] ),
        .I1(\phase_reg_n_0_[5] ),
        .I2(\phase_reg_n_0_[6] ),
        .I3(\phase_reg_n_0_[7] ),
        .I4(led_i_5__1_n_0),
        .O(led_i_2__0_n_0));
  LUT6 #(
    .INIT(64'h4044400000000000)) 
    led_i_3
       (.I0(active_reg_n_0),
        .I1(led_i_6_n_0),
        .I2(Q),
        .I3(\phase_reg[3]_0 ),
        .I4(s_axi_wdata),
        .I5(\phase_reg[3]_1 ),
        .O(active));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    led_i_4__0
       (.I0(led_i_7__0_n_0),
        .I1(phase_count_reg[0]),
        .I2(phase_count_reg[1]),
        .I3(phase_count_reg[2]),
        .I4(led_i_8__0_n_0),
        .I5(led_i_9__0_n_0),
        .O(led_i_4__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    led_i_5__1
       (.I0(\phase_reg_n_0_[0] ),
        .I1(\phase_reg_n_0_[1] ),
        .I2(\phase_reg_n_0_[3] ),
        .I3(\phase_reg_n_0_[2] ),
        .O(led_i_5__1_n_0));
  LUT6 #(
    .INIT(64'h0400044400000000)) 
    led_i_6
       (.I0(led_i_3_0),
        .I1(led_i_3_1),
        .I2(led_i_3_2),
        .I3(aw_hold_valid),
        .I4(s_axi_awaddr),
        .I5(led_i_3_3),
        .O(led_i_6_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    led_i_7__0
       (.I0(phase_count_reg[9]),
        .I1(phase_count_reg[10]),
        .I2(phase_count_reg[12]),
        .I3(phase_count_reg[15]),
        .I4(phase_count_reg[20]),
        .I5(phase_count_reg[19]),
        .O(led_i_7__0_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    led_i_8__0
       (.I0(phase_count_reg[6]),
        .I1(phase_count_reg[5]),
        .I2(phase_count_reg[4]),
        .I3(phase_count_reg[3]),
        .O(led_i_8__0_n_0));
  LUT5 #(
    .INIT(32'h00020000)) 
    led_i_9__0
       (.I0(led_i_10__0_n_0),
        .I1(phase_count_reg[11]),
        .I2(phase_count_reg[8]),
        .I3(phase_count_reg[7]),
        .I4(led_i_11__0_n_0),
        .O(led_i_9__0_n_0));
  FDRE led_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(led_i_1__0_n_0),
        .Q(result_led),
        .R(clear));
  LUT5 #(
    .INIT(32'hFF3FFF40)) 
    \phase[0]_i_1 
       (.I0(led_i_2__0_n_0),
        .I1(led_i_4__0_n_0),
        .I2(active_reg_n_0),
        .I3(active),
        .I4(\phase_reg_n_0_[0] ),
        .O(\phase[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \phase[1]_i_1__0 
       (.I0(led_i_2__0_n_0),
        .I1(\phase_reg_n_0_[0] ),
        .I2(\phase_reg_n_0_[1] ),
        .O(\phase[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h1540)) 
    \phase[2]_i_1__0 
       (.I0(led_i_2__0_n_0),
        .I1(\phase_reg_n_0_[0] ),
        .I2(\phase_reg_n_0_[1] ),
        .I3(\phase_reg_n_0_[2] ),
        .O(\phase[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h15554000)) 
    \phase[3]_i_1__0 
       (.I0(led_i_2__0_n_0),
        .I1(\phase_reg_n_0_[2] ),
        .I2(\phase_reg_n_0_[1] ),
        .I3(\phase_reg_n_0_[0] ),
        .I4(\phase_reg_n_0_[3] ),
        .O(\phase[3]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h00007FFF00008000)) 
    \phase[4]_i_1__0 
       (.I0(\phase_reg_n_0_[2] ),
        .I1(\phase_reg_n_0_[1] ),
        .I2(\phase_reg_n_0_[0] ),
        .I3(\phase_reg_n_0_[3] ),
        .I4(led_i_2__0_n_0),
        .I5(\phase_reg_n_0_[4] ),
        .O(\phase[4]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h12)) 
    \phase[5]_i_1__0 
       (.I0(\phase[5]_i_2__0_n_0 ),
        .I1(led_i_2__0_n_0),
        .I2(\phase_reg_n_0_[5] ),
        .O(\phase[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \phase[5]_i_2__0 
       (.I0(\phase_reg_n_0_[4] ),
        .I1(\phase_reg_n_0_[3] ),
        .I2(\phase_reg_n_0_[0] ),
        .I3(\phase_reg_n_0_[1] ),
        .I4(\phase_reg_n_0_[2] ),
        .O(\phase[5]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h21)) 
    \phase[6]_i_1__0 
       (.I0(\phase[7]_i_4__0_n_0 ),
        .I1(led_i_2__0_n_0),
        .I2(\phase_reg_n_0_[6] ),
        .O(\phase[6]_i_1__0_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \phase[7]_i_1 
       (.I0(active),
        .I1(s_axi_aresetn),
        .O(\phase[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \phase[7]_i_2__0 
       (.I0(active_reg_n_0),
        .I1(led_i_4__0_n_0),
        .O(phase));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0B04)) 
    \phase[7]_i_3__0 
       (.I0(\phase[7]_i_4__0_n_0 ),
        .I1(\phase_reg_n_0_[6] ),
        .I2(led_i_2__0_n_0),
        .I3(\phase_reg_n_0_[7] ),
        .O(\phase[7]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \phase[7]_i_4__0 
       (.I0(\phase_reg_n_0_[2] ),
        .I1(\phase_reg_n_0_[1] ),
        .I2(\phase_reg_n_0_[0] ),
        .I3(\phase_reg_n_0_[3] ),
        .I4(\phase_reg_n_0_[4] ),
        .I5(\phase_reg_n_0_[5] ),
        .O(\phase[7]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_2__0 
       (.I0(phase_count_reg[0]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[0]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_3__0 
       (.I0(phase_count_reg[3]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[0]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_4__0 
       (.I0(phase_count_reg[2]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[0]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_5__0 
       (.I0(phase_count_reg[1]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[0]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \phase_count[0]_i_6__0 
       (.I0(phase_count_reg[0]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[0]_i_6__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_2__0 
       (.I0(phase_count_reg[15]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[12]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_3__0 
       (.I0(phase_count_reg[14]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[12]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_4__0 
       (.I0(phase_count_reg[13]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[12]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_5__0 
       (.I0(phase_count_reg[12]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[12]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_2__0 
       (.I0(phase_count_reg[19]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[16]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_3__0 
       (.I0(phase_count_reg[18]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[16]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_4__0 
       (.I0(phase_count_reg[17]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[16]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_5__0 
       (.I0(phase_count_reg[16]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[16]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_2__0 
       (.I0(phase_count_reg[23]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[20]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_3__0 
       (.I0(phase_count_reg[22]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[20]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_4__0 
       (.I0(phase_count_reg[21]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[20]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_5__0 
       (.I0(phase_count_reg[20]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[20]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[24]_i_2__0 
       (.I0(phase_count_reg[25]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[24]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[24]_i_3__0 
       (.I0(phase_count_reg[24]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[24]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_2__0 
       (.I0(phase_count_reg[7]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[4]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_3__0 
       (.I0(phase_count_reg[6]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[4]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_4__0 
       (.I0(phase_count_reg[5]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[4]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_5__0 
       (.I0(phase_count_reg[4]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[4]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_2__0 
       (.I0(phase_count_reg[11]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[8]_i_2__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_3__0 
       (.I0(phase_count_reg[10]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[8]_i_3__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_4__0 
       (.I0(phase_count_reg[9]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[8]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_5__0 
       (.I0(phase_count_reg[8]),
        .I1(led_i_4__0_n_0),
        .O(\phase_count[8]_i_5__0_n_0 ));
  FDRE \phase_count_reg[0] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__0_n_7 ),
        .Q(phase_count_reg[0]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[0]_i_1__0 
       (.CI(1'b0),
        .CO({\phase_count_reg[0]_i_1__0_n_0 ,\phase_count_reg[0]_i_1__0_n_1 ,\phase_count_reg[0]_i_1__0_n_2 ,\phase_count_reg[0]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\phase_count[0]_i_2__0_n_0 }),
        .O({\phase_count_reg[0]_i_1__0_n_4 ,\phase_count_reg[0]_i_1__0_n_5 ,\phase_count_reg[0]_i_1__0_n_6 ,\phase_count_reg[0]_i_1__0_n_7 }),
        .S({\phase_count[0]_i_3__0_n_0 ,\phase_count[0]_i_4__0_n_0 ,\phase_count[0]_i_5__0_n_0 ,\phase_count[0]_i_6__0_n_0 }));
  FDRE \phase_count_reg[10] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__0_n_5 ),
        .Q(phase_count_reg[10]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[11] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__0_n_4 ),
        .Q(phase_count_reg[11]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[12] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__0_n_7 ),
        .Q(phase_count_reg[12]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[12]_i_1__0 
       (.CI(\phase_count_reg[8]_i_1__0_n_0 ),
        .CO({\phase_count_reg[12]_i_1__0_n_0 ,\phase_count_reg[12]_i_1__0_n_1 ,\phase_count_reg[12]_i_1__0_n_2 ,\phase_count_reg[12]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[12]_i_1__0_n_4 ,\phase_count_reg[12]_i_1__0_n_5 ,\phase_count_reg[12]_i_1__0_n_6 ,\phase_count_reg[12]_i_1__0_n_7 }),
        .S({\phase_count[12]_i_2__0_n_0 ,\phase_count[12]_i_3__0_n_0 ,\phase_count[12]_i_4__0_n_0 ,\phase_count[12]_i_5__0_n_0 }));
  FDRE \phase_count_reg[13] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__0_n_6 ),
        .Q(phase_count_reg[13]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[14] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__0_n_5 ),
        .Q(phase_count_reg[14]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[15] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1__0_n_4 ),
        .Q(phase_count_reg[15]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[16] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__0_n_7 ),
        .Q(phase_count_reg[16]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[16]_i_1__0 
       (.CI(\phase_count_reg[12]_i_1__0_n_0 ),
        .CO({\phase_count_reg[16]_i_1__0_n_0 ,\phase_count_reg[16]_i_1__0_n_1 ,\phase_count_reg[16]_i_1__0_n_2 ,\phase_count_reg[16]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[16]_i_1__0_n_4 ,\phase_count_reg[16]_i_1__0_n_5 ,\phase_count_reg[16]_i_1__0_n_6 ,\phase_count_reg[16]_i_1__0_n_7 }),
        .S({\phase_count[16]_i_2__0_n_0 ,\phase_count[16]_i_3__0_n_0 ,\phase_count[16]_i_4__0_n_0 ,\phase_count[16]_i_5__0_n_0 }));
  FDRE \phase_count_reg[17] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__0_n_6 ),
        .Q(phase_count_reg[17]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[18] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__0_n_5 ),
        .Q(phase_count_reg[18]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[19] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1__0_n_4 ),
        .Q(phase_count_reg[19]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[1] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__0_n_6 ),
        .Q(phase_count_reg[1]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[20] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__0_n_7 ),
        .Q(phase_count_reg[20]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[20]_i_1__0 
       (.CI(\phase_count_reg[16]_i_1__0_n_0 ),
        .CO({\phase_count_reg[20]_i_1__0_n_0 ,\phase_count_reg[20]_i_1__0_n_1 ,\phase_count_reg[20]_i_1__0_n_2 ,\phase_count_reg[20]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[20]_i_1__0_n_4 ,\phase_count_reg[20]_i_1__0_n_5 ,\phase_count_reg[20]_i_1__0_n_6 ,\phase_count_reg[20]_i_1__0_n_7 }),
        .S({\phase_count[20]_i_2__0_n_0 ,\phase_count[20]_i_3__0_n_0 ,\phase_count[20]_i_4__0_n_0 ,\phase_count[20]_i_5__0_n_0 }));
  FDRE \phase_count_reg[21] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__0_n_6 ),
        .Q(phase_count_reg[21]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[22] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__0_n_5 ),
        .Q(phase_count_reg[22]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[23] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1__0_n_4 ),
        .Q(phase_count_reg[23]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[24] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[24]_i_1__0_n_7 ),
        .Q(phase_count_reg[24]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[24]_i_1__0 
       (.CI(\phase_count_reg[20]_i_1__0_n_0 ),
        .CO({\NLW_phase_count_reg[24]_i_1__0_CO_UNCONNECTED [3:1],\phase_count_reg[24]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_phase_count_reg[24]_i_1__0_O_UNCONNECTED [3:2],\phase_count_reg[24]_i_1__0_n_6 ,\phase_count_reg[24]_i_1__0_n_7 }),
        .S({1'b0,1'b0,\phase_count[24]_i_2__0_n_0 ,\phase_count[24]_i_3__0_n_0 }));
  FDRE \phase_count_reg[25] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[24]_i_1__0_n_6 ),
        .Q(phase_count_reg[25]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[2] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__0_n_5 ),
        .Q(phase_count_reg[2]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[3] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1__0_n_4 ),
        .Q(phase_count_reg[3]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[4] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__0_n_7 ),
        .Q(phase_count_reg[4]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[4]_i_1__0 
       (.CI(\phase_count_reg[0]_i_1__0_n_0 ),
        .CO({\phase_count_reg[4]_i_1__0_n_0 ,\phase_count_reg[4]_i_1__0_n_1 ,\phase_count_reg[4]_i_1__0_n_2 ,\phase_count_reg[4]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[4]_i_1__0_n_4 ,\phase_count_reg[4]_i_1__0_n_5 ,\phase_count_reg[4]_i_1__0_n_6 ,\phase_count_reg[4]_i_1__0_n_7 }),
        .S({\phase_count[4]_i_2__0_n_0 ,\phase_count[4]_i_3__0_n_0 ,\phase_count[4]_i_4__0_n_0 ,\phase_count[4]_i_5__0_n_0 }));
  FDRE \phase_count_reg[5] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__0_n_6 ),
        .Q(phase_count_reg[5]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[6] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__0_n_5 ),
        .Q(phase_count_reg[6]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[7] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1__0_n_4 ),
        .Q(phase_count_reg[7]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_count_reg[8] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__0_n_7 ),
        .Q(phase_count_reg[8]),
        .R(\phase[7]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[8]_i_1__0 
       (.CI(\phase_count_reg[4]_i_1__0_n_0 ),
        .CO({\phase_count_reg[8]_i_1__0_n_0 ,\phase_count_reg[8]_i_1__0_n_1 ,\phase_count_reg[8]_i_1__0_n_2 ,\phase_count_reg[8]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[8]_i_1__0_n_4 ,\phase_count_reg[8]_i_1__0_n_5 ,\phase_count_reg[8]_i_1__0_n_6 ,\phase_count_reg[8]_i_1__0_n_7 }),
        .S({\phase_count[8]_i_2__0_n_0 ,\phase_count[8]_i_3__0_n_0 ,\phase_count[8]_i_4__0_n_0 ,\phase_count[8]_i_5__0_n_0 }));
  FDRE \phase_count_reg[9] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1__0_n_6 ),
        .Q(phase_count_reg[9]),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\phase[0]_i_1_n_0 ),
        .Q(\phase_reg_n_0_[0] ),
        .R(clear));
  FDRE \phase_reg[1] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[1]_i_1__0_n_0 ),
        .Q(\phase_reg_n_0_[1] ),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[2] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[2]_i_1__0_n_0 ),
        .Q(\phase_reg_n_0_[2] ),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[3] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[3]_i_1__0_n_0 ),
        .Q(\phase_reg_n_0_[3] ),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[4] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[4]_i_1__0_n_0 ),
        .Q(\phase_reg_n_0_[4] ),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[5] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[5]_i_1__0_n_0 ),
        .Q(\phase_reg_n_0_[5] ),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[6] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[6]_i_1__0_n_0 ),
        .Q(\phase_reg_n_0_[6] ),
        .R(\phase[7]_i_1_n_0 ));
  FDRE \phase_reg[7] 
       (.C(s_axi_aclk),
        .CE(phase),
        .D(\phase[7]_i_3__0_n_0 ),
        .Q(\phase_reg_n_0_[7] ),
        .R(\phase[7]_i_1_n_0 ));
endmodule

(* ORIG_REF_NAME = "radar_event_led" *) 
module radar_system_radar_axi_pulse_0_0_radar_event_led_1
   (rx_packet_led,
    \wdata_hold_reg[0] ,
    s_axi_wstrb_0_sp_1,
    s_axi_awaddr_4_sp_1,
    s_axi_awaddr_1_sp_1,
    p_6_in,
    s_axi_aclk,
    clear,
    s_axi_awaddr,
    aw_hold_valid,
    Q,
    s_axi_aresetn,
    \phase_reg[0]_0 ,
    \phase_reg[0]_1 ,
    s_axi_wdata,
    s_axi_wstrb,
    led_i_3,
    \pw_ticks_reg_reg[0] ,
    s_axi_wvalid,
    s_axi_awvalid,
    \phase_reg[0]_2 );
  output rx_packet_led;
  output \wdata_hold_reg[0] ;
  output s_axi_wstrb_0_sp_1;
  output s_axi_awaddr_4_sp_1;
  output s_axi_awaddr_1_sp_1;
  output p_6_in;
  input s_axi_aclk;
  input clear;
  input [5:0]s_axi_awaddr;
  input aw_hold_valid;
  input [5:0]Q;
  input s_axi_aresetn;
  input [0:0]\phase_reg[0]_0 ;
  input \phase_reg[0]_1 ;
  input [0:0]s_axi_wdata;
  input [0:0]s_axi_wstrb;
  input [0:0]led_i_3;
  input \pw_ticks_reg_reg[0] ;
  input s_axi_wvalid;
  input s_axi_awvalid;
  input \phase_reg[0]_2 ;

  wire [5:0]Q;
  wire active_i_1_n_0;
  wire active_reg_n_0;
  wire aw_hold_valid;
  wire clear;
  wire led_i_10_n_0;
  wire led_i_11_n_0;
  wire led_i_12_n_0;
  wire led_i_13_n_0;
  wire led_i_1_n_0;
  wire led_i_2_n_0;
  wire [0:0]led_i_3;
  wire led_i_5_n_0;
  wire led_i_6__1_n_0;
  wire led_i_8_n_0;
  wire led_i_9_n_0;
  wire [7:1]p_2_in;
  wire p_6_in;
  wire [7:0]phase;
  wire \phase[0]_i_1_n_0 ;
  wire \phase[5]_i_2_n_0 ;
  wire \phase[7]_i_1__1_n_0 ;
  wire \phase[7]_i_4_n_0 ;
  wire phase_0;
  wire \phase_count[0]_i_2_n_0 ;
  wire \phase_count[0]_i_3_n_0 ;
  wire \phase_count[0]_i_4_n_0 ;
  wire \phase_count[0]_i_5_n_0 ;
  wire \phase_count[0]_i_6_n_0 ;
  wire \phase_count[12]_i_2_n_0 ;
  wire \phase_count[12]_i_3_n_0 ;
  wire \phase_count[12]_i_4_n_0 ;
  wire \phase_count[12]_i_5_n_0 ;
  wire \phase_count[16]_i_2_n_0 ;
  wire \phase_count[16]_i_3_n_0 ;
  wire \phase_count[16]_i_4_n_0 ;
  wire \phase_count[16]_i_5_n_0 ;
  wire \phase_count[20]_i_2_n_0 ;
  wire \phase_count[20]_i_3_n_0 ;
  wire \phase_count[20]_i_4_n_0 ;
  wire \phase_count[20]_i_5_n_0 ;
  wire \phase_count[24]_i_2_n_0 ;
  wire \phase_count[24]_i_3_n_0 ;
  wire \phase_count[4]_i_2_n_0 ;
  wire \phase_count[4]_i_3_n_0 ;
  wire \phase_count[4]_i_4_n_0 ;
  wire \phase_count[4]_i_5_n_0 ;
  wire \phase_count[8]_i_2_n_0 ;
  wire \phase_count[8]_i_3_n_0 ;
  wire \phase_count[8]_i_4_n_0 ;
  wire \phase_count[8]_i_5_n_0 ;
  wire [25:0]phase_count_reg;
  wire \phase_count_reg[0]_i_1_n_0 ;
  wire \phase_count_reg[0]_i_1_n_1 ;
  wire \phase_count_reg[0]_i_1_n_2 ;
  wire \phase_count_reg[0]_i_1_n_3 ;
  wire \phase_count_reg[0]_i_1_n_4 ;
  wire \phase_count_reg[0]_i_1_n_5 ;
  wire \phase_count_reg[0]_i_1_n_6 ;
  wire \phase_count_reg[0]_i_1_n_7 ;
  wire \phase_count_reg[12]_i_1_n_0 ;
  wire \phase_count_reg[12]_i_1_n_1 ;
  wire \phase_count_reg[12]_i_1_n_2 ;
  wire \phase_count_reg[12]_i_1_n_3 ;
  wire \phase_count_reg[12]_i_1_n_4 ;
  wire \phase_count_reg[12]_i_1_n_5 ;
  wire \phase_count_reg[12]_i_1_n_6 ;
  wire \phase_count_reg[12]_i_1_n_7 ;
  wire \phase_count_reg[16]_i_1_n_0 ;
  wire \phase_count_reg[16]_i_1_n_1 ;
  wire \phase_count_reg[16]_i_1_n_2 ;
  wire \phase_count_reg[16]_i_1_n_3 ;
  wire \phase_count_reg[16]_i_1_n_4 ;
  wire \phase_count_reg[16]_i_1_n_5 ;
  wire \phase_count_reg[16]_i_1_n_6 ;
  wire \phase_count_reg[16]_i_1_n_7 ;
  wire \phase_count_reg[20]_i_1_n_0 ;
  wire \phase_count_reg[20]_i_1_n_1 ;
  wire \phase_count_reg[20]_i_1_n_2 ;
  wire \phase_count_reg[20]_i_1_n_3 ;
  wire \phase_count_reg[20]_i_1_n_4 ;
  wire \phase_count_reg[20]_i_1_n_5 ;
  wire \phase_count_reg[20]_i_1_n_6 ;
  wire \phase_count_reg[20]_i_1_n_7 ;
  wire \phase_count_reg[24]_i_1_n_3 ;
  wire \phase_count_reg[24]_i_1_n_6 ;
  wire \phase_count_reg[24]_i_1_n_7 ;
  wire \phase_count_reg[4]_i_1_n_0 ;
  wire \phase_count_reg[4]_i_1_n_1 ;
  wire \phase_count_reg[4]_i_1_n_2 ;
  wire \phase_count_reg[4]_i_1_n_3 ;
  wire \phase_count_reg[4]_i_1_n_4 ;
  wire \phase_count_reg[4]_i_1_n_5 ;
  wire \phase_count_reg[4]_i_1_n_6 ;
  wire \phase_count_reg[4]_i_1_n_7 ;
  wire \phase_count_reg[8]_i_1_n_0 ;
  wire \phase_count_reg[8]_i_1_n_1 ;
  wire \phase_count_reg[8]_i_1_n_2 ;
  wire \phase_count_reg[8]_i_1_n_3 ;
  wire \phase_count_reg[8]_i_1_n_4 ;
  wire \phase_count_reg[8]_i_1_n_5 ;
  wire \phase_count_reg[8]_i_1_n_6 ;
  wire \phase_count_reg[8]_i_1_n_7 ;
  wire [0:0]\phase_reg[0]_0 ;
  wire \phase_reg[0]_1 ;
  wire \phase_reg[0]_2 ;
  wire \pw_ticks_reg_reg[0] ;
  wire rx_packet_led;
  wire s_axi_aclk;
  wire s_axi_aresetn;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awaddr_1_sn_1;
  wire s_axi_awaddr_4_sn_1;
  wire s_axi_awvalid;
  wire [0:0]s_axi_wdata;
  wire [0:0]s_axi_wstrb;
  wire s_axi_wstrb_0_sn_1;
  wire s_axi_wvalid;
  wire \wdata_hold_reg[0] ;
  wire [3:1]\NLW_phase_count_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_phase_count_reg[24]_i_1_O_UNCONNECTED ;

  assign s_axi_awaddr_1_sp_1 = s_axi_awaddr_1_sn_1;
  assign s_axi_awaddr_4_sp_1 = s_axi_awaddr_4_sn_1;
  assign s_axi_wstrb_0_sp_1 = s_axi_wstrb_0_sn_1;
  LUT5 #(
    .INIT(32'h770077F0)) 
    active_i_1
       (.I0(led_i_5_n_0),
        .I1(led_i_2_n_0),
        .I2(\wdata_hold_reg[0] ),
        .I3(active_reg_n_0),
        .I4(\phase_reg[0]_2 ),
        .O(active_i_1_n_0));
  FDRE active_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(active_i_1_n_0),
        .Q(active_reg_n_0),
        .R(clear));
  LUT5 #(
    .INIT(32'h54545400)) 
    bresp_error_i_4
       (.I0(\pw_ticks_reg_reg[0] ),
        .I1(s_axi_wvalid),
        .I2(\phase_reg[0]_1 ),
        .I3(aw_hold_valid),
        .I4(s_axi_awvalid),
        .O(p_6_in));
  LUT5 #(
    .INIT(32'h000ACC0A)) 
    bresp_error_i_5
       (.I0(s_axi_awaddr[4]),
        .I1(Q[4]),
        .I2(s_axi_awaddr[5]),
        .I3(aw_hold_valid),
        .I4(Q[5]),
        .O(s_axi_awaddr_4_sn_1));
  LUT5 #(
    .INIT(32'hFFFACCFA)) 
    bresp_error_i_7
       (.I0(s_axi_awaddr[1]),
        .I1(Q[1]),
        .I2(s_axi_awaddr[0]),
        .I3(aw_hold_valid),
        .I4(Q[0]),
        .O(s_axi_awaddr_1_sn_1));
  LUT6 #(
    .INIT(64'h00FF0C0C55000C0C)) 
    led_i_1
       (.I0(led_i_2_n_0),
        .I1(\wdata_hold_reg[0] ),
        .I2(\phase_reg[0]_2 ),
        .I3(led_i_5_n_0),
        .I4(active_reg_n_0),
        .I5(rx_packet_led),
        .O(led_i_1_n_0));
  LUT4 #(
    .INIT(16'h8000)) 
    led_i_10
       (.I0(phase_count_reg[6]),
        .I1(phase_count_reg[5]),
        .I2(phase_count_reg[4]),
        .I3(phase_count_reg[3]),
        .O(led_i_10_n_0));
  LUT5 #(
    .INIT(32'h00020000)) 
    led_i_11
       (.I0(led_i_12_n_0),
        .I1(phase_count_reg[11]),
        .I2(phase_count_reg[8]),
        .I3(phase_count_reg[7]),
        .I4(led_i_13_n_0),
        .O(led_i_11_n_0));
  LUT4 #(
    .INIT(16'h0001)) 
    led_i_12
       (.I0(phase_count_reg[17]),
        .I1(phase_count_reg[16]),
        .I2(phase_count_reg[14]),
        .I3(phase_count_reg[13]),
        .O(led_i_12_n_0));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    led_i_13
       (.I0(phase_count_reg[18]),
        .I1(phase_count_reg[21]),
        .I2(phase_count_reg[23]),
        .I3(phase_count_reg[22]),
        .I4(phase_count_reg[25]),
        .I5(phase_count_reg[24]),
        .O(led_i_13_n_0));
  LUT5 #(
    .INIT(32'h00010000)) 
    led_i_2
       (.I0(phase[4]),
        .I1(phase[5]),
        .I2(phase[6]),
        .I3(phase[7]),
        .I4(led_i_6__1_n_0),
        .O(led_i_2_n_0));
  LUT5 #(
    .INIT(32'hB8000000)) 
    led_i_3__0
       (.I0(\phase_reg[0]_0 ),
        .I1(\phase_reg[0]_1 ),
        .I2(s_axi_wdata),
        .I3(s_axi_wstrb_0_sn_1),
        .I4(led_i_8_n_0),
        .O(\wdata_hold_reg[0] ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    led_i_5
       (.I0(led_i_9_n_0),
        .I1(phase_count_reg[0]),
        .I2(phase_count_reg[1]),
        .I3(phase_count_reg[2]),
        .I4(led_i_10_n_0),
        .I5(led_i_11_n_0),
        .O(led_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    led_i_6__1
       (.I0(phase[0]),
        .I1(phase[1]),
        .I2(phase[3]),
        .I3(phase[2]),
        .O(led_i_6__1_n_0));
  LUT4 #(
    .INIT(16'hA808)) 
    led_i_7
       (.I0(p_6_in),
        .I1(s_axi_wstrb),
        .I2(\phase_reg[0]_1 ),
        .I3(led_i_3),
        .O(s_axi_wstrb_0_sn_1));
  LUT5 #(
    .INIT(32'h0000B800)) 
    led_i_8
       (.I0(Q[3]),
        .I1(aw_hold_valid),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr_4_sn_1),
        .I4(s_axi_awaddr_1_sn_1),
        .O(led_i_8_n_0));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    led_i_9
       (.I0(phase_count_reg[9]),
        .I1(phase_count_reg[10]),
        .I2(phase_count_reg[12]),
        .I3(phase_count_reg[15]),
        .I4(phase_count_reg[20]),
        .I5(phase_count_reg[19]),
        .O(led_i_9_n_0));
  FDRE led_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(led_i_1_n_0),
        .Q(rx_packet_led),
        .R(clear));
  LUT6 #(
    .INIT(64'h33FF33FF440044F0)) 
    \phase[0]_i_1 
       (.I0(led_i_2_n_0),
        .I1(led_i_5_n_0),
        .I2(\wdata_hold_reg[0] ),
        .I3(active_reg_n_0),
        .I4(\phase_reg[0]_2 ),
        .I5(phase[0]),
        .O(\phase[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \phase[1]_i_1 
       (.I0(led_i_2_n_0),
        .I1(phase[0]),
        .I2(phase[1]),
        .O(p_2_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h1540)) 
    \phase[2]_i_1 
       (.I0(led_i_2_n_0),
        .I1(phase[0]),
        .I2(phase[1]),
        .I3(phase[2]),
        .O(p_2_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h15554000)) 
    \phase[3]_i_1 
       (.I0(led_i_2_n_0),
        .I1(phase[2]),
        .I2(phase[1]),
        .I3(phase[0]),
        .I4(phase[3]),
        .O(p_2_in[3]));
  LUT6 #(
    .INIT(64'h00007FFF00008000)) 
    \phase[4]_i_1 
       (.I0(phase[2]),
        .I1(phase[1]),
        .I2(phase[0]),
        .I3(phase[3]),
        .I4(led_i_2_n_0),
        .I5(phase[4]),
        .O(p_2_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h12)) 
    \phase[5]_i_1 
       (.I0(\phase[5]_i_2_n_0 ),
        .I1(led_i_2_n_0),
        .I2(phase[5]),
        .O(p_2_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \phase[5]_i_2 
       (.I0(phase[4]),
        .I1(phase[3]),
        .I2(phase[0]),
        .I3(phase[1]),
        .I4(phase[2]),
        .O(\phase[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h21)) 
    \phase[6]_i_1 
       (.I0(\phase[7]_i_4_n_0 ),
        .I1(led_i_2_n_0),
        .I2(phase[6]),
        .O(p_2_in[6]));
  LUT6 #(
    .INIT(64'h00022202FFFFFFFF)) 
    \phase[7]_i_1__1 
       (.I0(\wdata_hold_reg[0] ),
        .I1(active_reg_n_0),
        .I2(s_axi_awaddr[2]),
        .I3(aw_hold_valid),
        .I4(Q[2]),
        .I5(s_axi_aresetn),
        .O(\phase[7]_i_1__1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \phase[7]_i_2 
       (.I0(active_reg_n_0),
        .I1(led_i_5_n_0),
        .O(phase_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0B04)) 
    \phase[7]_i_3 
       (.I0(\phase[7]_i_4_n_0 ),
        .I1(phase[6]),
        .I2(led_i_2_n_0),
        .I3(phase[7]),
        .O(p_2_in[7]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \phase[7]_i_4 
       (.I0(phase[2]),
        .I1(phase[1]),
        .I2(phase[0]),
        .I3(phase[3]),
        .I4(phase[4]),
        .I5(phase[5]),
        .O(\phase[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_2 
       (.I0(phase_count_reg[0]),
        .I1(led_i_5_n_0),
        .O(\phase_count[0]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_3 
       (.I0(phase_count_reg[3]),
        .I1(led_i_5_n_0),
        .O(\phase_count[0]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_4 
       (.I0(phase_count_reg[2]),
        .I1(led_i_5_n_0),
        .O(\phase_count[0]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[0]_i_5 
       (.I0(phase_count_reg[1]),
        .I1(led_i_5_n_0),
        .O(\phase_count[0]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \phase_count[0]_i_6 
       (.I0(phase_count_reg[0]),
        .I1(led_i_5_n_0),
        .O(\phase_count[0]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_2 
       (.I0(phase_count_reg[15]),
        .I1(led_i_5_n_0),
        .O(\phase_count[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_3 
       (.I0(phase_count_reg[14]),
        .I1(led_i_5_n_0),
        .O(\phase_count[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_4 
       (.I0(phase_count_reg[13]),
        .I1(led_i_5_n_0),
        .O(\phase_count[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[12]_i_5 
       (.I0(phase_count_reg[12]),
        .I1(led_i_5_n_0),
        .O(\phase_count[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_2 
       (.I0(phase_count_reg[19]),
        .I1(led_i_5_n_0),
        .O(\phase_count[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_3 
       (.I0(phase_count_reg[18]),
        .I1(led_i_5_n_0),
        .O(\phase_count[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_4 
       (.I0(phase_count_reg[17]),
        .I1(led_i_5_n_0),
        .O(\phase_count[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[16]_i_5 
       (.I0(phase_count_reg[16]),
        .I1(led_i_5_n_0),
        .O(\phase_count[16]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_2 
       (.I0(phase_count_reg[23]),
        .I1(led_i_5_n_0),
        .O(\phase_count[20]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_3 
       (.I0(phase_count_reg[22]),
        .I1(led_i_5_n_0),
        .O(\phase_count[20]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_4 
       (.I0(phase_count_reg[21]),
        .I1(led_i_5_n_0),
        .O(\phase_count[20]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[20]_i_5 
       (.I0(phase_count_reg[20]),
        .I1(led_i_5_n_0),
        .O(\phase_count[20]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[24]_i_2 
       (.I0(phase_count_reg[25]),
        .I1(led_i_5_n_0),
        .O(\phase_count[24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[24]_i_3 
       (.I0(phase_count_reg[24]),
        .I1(led_i_5_n_0),
        .O(\phase_count[24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_2 
       (.I0(phase_count_reg[7]),
        .I1(led_i_5_n_0),
        .O(\phase_count[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_3 
       (.I0(phase_count_reg[6]),
        .I1(led_i_5_n_0),
        .O(\phase_count[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_4 
       (.I0(phase_count_reg[5]),
        .I1(led_i_5_n_0),
        .O(\phase_count[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[4]_i_5 
       (.I0(phase_count_reg[4]),
        .I1(led_i_5_n_0),
        .O(\phase_count[4]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_2 
       (.I0(phase_count_reg[11]),
        .I1(led_i_5_n_0),
        .O(\phase_count[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_3 
       (.I0(phase_count_reg[10]),
        .I1(led_i_5_n_0),
        .O(\phase_count[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_4 
       (.I0(phase_count_reg[9]),
        .I1(led_i_5_n_0),
        .O(\phase_count[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \phase_count[8]_i_5 
       (.I0(phase_count_reg[8]),
        .I1(led_i_5_n_0),
        .O(\phase_count[8]_i_5_n_0 ));
  FDRE \phase_count_reg[0] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1_n_7 ),
        .Q(phase_count_reg[0]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\phase_count_reg[0]_i_1_n_0 ,\phase_count_reg[0]_i_1_n_1 ,\phase_count_reg[0]_i_1_n_2 ,\phase_count_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\phase_count[0]_i_2_n_0 }),
        .O({\phase_count_reg[0]_i_1_n_4 ,\phase_count_reg[0]_i_1_n_5 ,\phase_count_reg[0]_i_1_n_6 ,\phase_count_reg[0]_i_1_n_7 }),
        .S({\phase_count[0]_i_3_n_0 ,\phase_count[0]_i_4_n_0 ,\phase_count[0]_i_5_n_0 ,\phase_count[0]_i_6_n_0 }));
  FDRE \phase_count_reg[10] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1_n_5 ),
        .Q(phase_count_reg[10]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[11] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1_n_4 ),
        .Q(phase_count_reg[11]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[12] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1_n_7 ),
        .Q(phase_count_reg[12]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[12]_i_1 
       (.CI(\phase_count_reg[8]_i_1_n_0 ),
        .CO({\phase_count_reg[12]_i_1_n_0 ,\phase_count_reg[12]_i_1_n_1 ,\phase_count_reg[12]_i_1_n_2 ,\phase_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[12]_i_1_n_4 ,\phase_count_reg[12]_i_1_n_5 ,\phase_count_reg[12]_i_1_n_6 ,\phase_count_reg[12]_i_1_n_7 }),
        .S({\phase_count[12]_i_2_n_0 ,\phase_count[12]_i_3_n_0 ,\phase_count[12]_i_4_n_0 ,\phase_count[12]_i_5_n_0 }));
  FDRE \phase_count_reg[13] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1_n_6 ),
        .Q(phase_count_reg[13]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[14] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1_n_5 ),
        .Q(phase_count_reg[14]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[15] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[12]_i_1_n_4 ),
        .Q(phase_count_reg[15]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[16] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1_n_7 ),
        .Q(phase_count_reg[16]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[16]_i_1 
       (.CI(\phase_count_reg[12]_i_1_n_0 ),
        .CO({\phase_count_reg[16]_i_1_n_0 ,\phase_count_reg[16]_i_1_n_1 ,\phase_count_reg[16]_i_1_n_2 ,\phase_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[16]_i_1_n_4 ,\phase_count_reg[16]_i_1_n_5 ,\phase_count_reg[16]_i_1_n_6 ,\phase_count_reg[16]_i_1_n_7 }),
        .S({\phase_count[16]_i_2_n_0 ,\phase_count[16]_i_3_n_0 ,\phase_count[16]_i_4_n_0 ,\phase_count[16]_i_5_n_0 }));
  FDRE \phase_count_reg[17] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1_n_6 ),
        .Q(phase_count_reg[17]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[18] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1_n_5 ),
        .Q(phase_count_reg[18]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[19] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[16]_i_1_n_4 ),
        .Q(phase_count_reg[19]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[1] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1_n_6 ),
        .Q(phase_count_reg[1]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[20] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1_n_7 ),
        .Q(phase_count_reg[20]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[20]_i_1 
       (.CI(\phase_count_reg[16]_i_1_n_0 ),
        .CO({\phase_count_reg[20]_i_1_n_0 ,\phase_count_reg[20]_i_1_n_1 ,\phase_count_reg[20]_i_1_n_2 ,\phase_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[20]_i_1_n_4 ,\phase_count_reg[20]_i_1_n_5 ,\phase_count_reg[20]_i_1_n_6 ,\phase_count_reg[20]_i_1_n_7 }),
        .S({\phase_count[20]_i_2_n_0 ,\phase_count[20]_i_3_n_0 ,\phase_count[20]_i_4_n_0 ,\phase_count[20]_i_5_n_0 }));
  FDRE \phase_count_reg[21] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1_n_6 ),
        .Q(phase_count_reg[21]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[22] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1_n_5 ),
        .Q(phase_count_reg[22]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[23] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[20]_i_1_n_4 ),
        .Q(phase_count_reg[23]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[24] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[24]_i_1_n_7 ),
        .Q(phase_count_reg[24]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[24]_i_1 
       (.CI(\phase_count_reg[20]_i_1_n_0 ),
        .CO({\NLW_phase_count_reg[24]_i_1_CO_UNCONNECTED [3:1],\phase_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_phase_count_reg[24]_i_1_O_UNCONNECTED [3:2],\phase_count_reg[24]_i_1_n_6 ,\phase_count_reg[24]_i_1_n_7 }),
        .S({1'b0,1'b0,\phase_count[24]_i_2_n_0 ,\phase_count[24]_i_3_n_0 }));
  FDRE \phase_count_reg[25] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[24]_i_1_n_6 ),
        .Q(phase_count_reg[25]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[2] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1_n_5 ),
        .Q(phase_count_reg[2]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[3] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[0]_i_1_n_4 ),
        .Q(phase_count_reg[3]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[4] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1_n_7 ),
        .Q(phase_count_reg[4]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[4]_i_1 
       (.CI(\phase_count_reg[0]_i_1_n_0 ),
        .CO({\phase_count_reg[4]_i_1_n_0 ,\phase_count_reg[4]_i_1_n_1 ,\phase_count_reg[4]_i_1_n_2 ,\phase_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[4]_i_1_n_4 ,\phase_count_reg[4]_i_1_n_5 ,\phase_count_reg[4]_i_1_n_6 ,\phase_count_reg[4]_i_1_n_7 }),
        .S({\phase_count[4]_i_2_n_0 ,\phase_count[4]_i_3_n_0 ,\phase_count[4]_i_4_n_0 ,\phase_count[4]_i_5_n_0 }));
  FDRE \phase_count_reg[5] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1_n_6 ),
        .Q(phase_count_reg[5]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[6] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1_n_5 ),
        .Q(phase_count_reg[6]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[7] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[4]_i_1_n_4 ),
        .Q(phase_count_reg[7]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_count_reg[8] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1_n_7 ),
        .Q(phase_count_reg[8]),
        .R(\phase[7]_i_1__1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_count_reg[8]_i_1 
       (.CI(\phase_count_reg[4]_i_1_n_0 ),
        .CO({\phase_count_reg[8]_i_1_n_0 ,\phase_count_reg[8]_i_1_n_1 ,\phase_count_reg[8]_i_1_n_2 ,\phase_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\phase_count_reg[8]_i_1_n_4 ,\phase_count_reg[8]_i_1_n_5 ,\phase_count_reg[8]_i_1_n_6 ,\phase_count_reg[8]_i_1_n_7 }),
        .S({\phase_count[8]_i_2_n_0 ,\phase_count[8]_i_3_n_0 ,\phase_count[8]_i_4_n_0 ,\phase_count[8]_i_5_n_0 }));
  FDRE \phase_count_reg[9] 
       (.C(s_axi_aclk),
        .CE(active_reg_n_0),
        .D(\phase_count_reg[8]_i_1_n_6 ),
        .Q(phase_count_reg[9]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[0] 
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(\phase[0]_i_1_n_0 ),
        .Q(phase[0]),
        .R(clear));
  FDRE \phase_reg[1] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[1]),
        .Q(phase[1]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[2] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[2]),
        .Q(phase[2]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[3] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[3]),
        .Q(phase[3]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[4] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[4]),
        .Q(phase[4]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[5] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[5]),
        .Q(phase[5]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[6] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[6]),
        .Q(phase[6]),
        .R(\phase[7]_i_1__1_n_0 ));
  FDRE \phase_reg[7] 
       (.C(s_axi_aclk),
        .CE(phase_0),
        .D(p_2_in[7]),
        .Q(phase[7]),
        .R(\phase[7]_i_1__1_n_0 ));
endmodule

(* ORIG_REF_NAME = "radar_pulse_timing" *) 
module radar_system_radar_axi_pulse_0_0_radar_pulse_timing
   (tx_gate_reg_0,
    pulse_start,
    clear,
    D,
    s_axi_araddr_0_sp_1,
    s_axi_araddr_3_sp_1,
    s_axi_aclk,
    s_axi_aresetn,
    busy_reg_0,
    busy_reg_1,
    Q,
    \active_pri_ticks_reg[31]_0 ,
    s_axi_araddr,
    pulse_count_reg_reg);
  output tx_gate_reg_0;
  output pulse_start;
  output clear;
  output [2:0]D;
  output s_axi_araddr_0_sp_1;
  output s_axi_araddr_3_sp_1;
  input s_axi_aclk;
  input s_axi_aresetn;
  input busy_reg_0;
  input busy_reg_1;
  input [31:0]Q;
  input [31:0]\active_pri_ticks_reg[31]_0 ;
  input [5:0]s_axi_araddr;
  input [2:0]pulse_count_reg_reg;

  wire [2:0]D;
  wire [31:0]Q;
  wire [31:0]active_pri_ticks;
  wire \active_pri_ticks[31]_i_2_n_0 ;
  wire [31:0]\active_pri_ticks_reg[31]_0 ;
  wire [31:0]active_pw_ticks;
  wire active_pw_ticks_0;
  wire busy_i_1_n_0;
  wire busy_reg_0;
  wire busy_reg_1;
  wire clear;
  wire config_error_i_1_n_0;
  wire config_valid0;
  wire config_valid0_carry__0_i_1_n_0;
  wire config_valid0_carry__0_i_2_n_0;
  wire config_valid0_carry__0_i_3_n_0;
  wire config_valid0_carry__0_i_4_n_0;
  wire config_valid0_carry__0_i_5_n_0;
  wire config_valid0_carry__0_i_6_n_0;
  wire config_valid0_carry__0_i_7_n_0;
  wire config_valid0_carry__0_i_8_n_0;
  wire config_valid0_carry__0_n_0;
  wire config_valid0_carry__0_n_1;
  wire config_valid0_carry__0_n_2;
  wire config_valid0_carry__0_n_3;
  wire config_valid0_carry__1_i_1_n_0;
  wire config_valid0_carry__1_i_2_n_0;
  wire config_valid0_carry__1_i_3_n_0;
  wire config_valid0_carry__1_i_4_n_0;
  wire config_valid0_carry__1_i_5_n_0;
  wire config_valid0_carry__1_i_6_n_0;
  wire config_valid0_carry__1_i_7_n_0;
  wire config_valid0_carry__1_i_8_n_0;
  wire config_valid0_carry__1_n_0;
  wire config_valid0_carry__1_n_1;
  wire config_valid0_carry__1_n_2;
  wire config_valid0_carry__1_n_3;
  wire config_valid0_carry__2_i_1_n_0;
  wire config_valid0_carry__2_i_2_n_0;
  wire config_valid0_carry__2_i_3_n_0;
  wire config_valid0_carry__2_i_4_n_0;
  wire config_valid0_carry__2_i_5_n_0;
  wire config_valid0_carry__2_i_6_n_0;
  wire config_valid0_carry__2_i_7_n_0;
  wire config_valid0_carry__2_i_8_n_0;
  wire config_valid0_carry__2_n_1;
  wire config_valid0_carry__2_n_2;
  wire config_valid0_carry__2_n_3;
  wire config_valid0_carry_i_1_n_0;
  wire config_valid0_carry_i_2_n_0;
  wire config_valid0_carry_i_3_n_0;
  wire config_valid0_carry_i_4_n_0;
  wire config_valid0_carry_i_5_n_0;
  wire config_valid0_carry_i_6_n_0;
  wire config_valid0_carry_i_7_n_0;
  wire config_valid0_carry_i_8_n_0;
  wire config_valid0_carry_n_0;
  wire config_valid0_carry_n_1;
  wire config_valid0_carry_n_2;
  wire config_valid0_carry_n_3;
  wire core_busy;
  wire [1:1]data2;
  wire period_count0;
  wire period_count0_carry__0_i_1_n_0;
  wire period_count0_carry__0_i_2_n_0;
  wire period_count0_carry__0_i_3_n_0;
  wire period_count0_carry__0_i_4_n_0;
  wire period_count0_carry__0_n_0;
  wire period_count0_carry__0_n_1;
  wire period_count0_carry__0_n_2;
  wire period_count0_carry__0_n_3;
  wire period_count0_carry__1_i_1_n_0;
  wire period_count0_carry__1_i_2_n_0;
  wire period_count0_carry__1_i_3_n_0;
  wire period_count0_carry__1_n_2;
  wire period_count0_carry__1_n_3;
  wire period_count0_carry_i_1_n_0;
  wire period_count0_carry_i_2_n_0;
  wire period_count0_carry_i_3_n_0;
  wire period_count0_carry_i_4_n_0;
  wire period_count0_carry_n_0;
  wire period_count0_carry_n_1;
  wire period_count0_carry_n_2;
  wire period_count0_carry_n_3;
  wire [31:1]period_count1;
  wire period_count1_carry__0_i_1_n_0;
  wire period_count1_carry__0_i_2_n_0;
  wire period_count1_carry__0_i_3_n_0;
  wire period_count1_carry__0_i_4_n_0;
  wire period_count1_carry__0_n_0;
  wire period_count1_carry__0_n_1;
  wire period_count1_carry__0_n_2;
  wire period_count1_carry__0_n_3;
  wire period_count1_carry__1_i_1_n_0;
  wire period_count1_carry__1_i_2_n_0;
  wire period_count1_carry__1_i_3_n_0;
  wire period_count1_carry__1_i_4_n_0;
  wire period_count1_carry__1_n_0;
  wire period_count1_carry__1_n_1;
  wire period_count1_carry__1_n_2;
  wire period_count1_carry__1_n_3;
  wire period_count1_carry__2_i_1_n_0;
  wire period_count1_carry__2_i_2_n_0;
  wire period_count1_carry__2_i_3_n_0;
  wire period_count1_carry__2_i_4_n_0;
  wire period_count1_carry__2_n_0;
  wire period_count1_carry__2_n_1;
  wire period_count1_carry__2_n_2;
  wire period_count1_carry__2_n_3;
  wire period_count1_carry__3_i_1_n_0;
  wire period_count1_carry__3_i_2_n_0;
  wire period_count1_carry__3_i_3_n_0;
  wire period_count1_carry__3_i_4_n_0;
  wire period_count1_carry__3_n_0;
  wire period_count1_carry__3_n_1;
  wire period_count1_carry__3_n_2;
  wire period_count1_carry__3_n_3;
  wire period_count1_carry__4_i_1_n_0;
  wire period_count1_carry__4_i_2_n_0;
  wire period_count1_carry__4_i_3_n_0;
  wire period_count1_carry__4_i_4_n_0;
  wire period_count1_carry__4_n_0;
  wire period_count1_carry__4_n_1;
  wire period_count1_carry__4_n_2;
  wire period_count1_carry__4_n_3;
  wire period_count1_carry__5_i_1_n_0;
  wire period_count1_carry__5_i_2_n_0;
  wire period_count1_carry__5_i_3_n_0;
  wire period_count1_carry__5_i_4_n_0;
  wire period_count1_carry__5_n_0;
  wire period_count1_carry__5_n_1;
  wire period_count1_carry__5_n_2;
  wire period_count1_carry__5_n_3;
  wire period_count1_carry__6_i_1_n_0;
  wire period_count1_carry__6_i_2_n_0;
  wire period_count1_carry__6_i_3_n_0;
  wire period_count1_carry__6_n_2;
  wire period_count1_carry__6_n_3;
  wire period_count1_carry_i_1_n_0;
  wire period_count1_carry_i_2_n_0;
  wire period_count1_carry_i_3_n_0;
  wire period_count1_carry_i_4_n_0;
  wire period_count1_carry_n_0;
  wire period_count1_carry_n_1;
  wire period_count1_carry_n_2;
  wire period_count1_carry_n_3;
  wire \period_count[0]_i_1_n_0 ;
  wire \period_count[0]_i_3_n_0 ;
  wire [31:0]period_count_reg;
  wire \period_count_reg[0]_i_2_n_0 ;
  wire \period_count_reg[0]_i_2_n_1 ;
  wire \period_count_reg[0]_i_2_n_2 ;
  wire \period_count_reg[0]_i_2_n_3 ;
  wire \period_count_reg[0]_i_2_n_4 ;
  wire \period_count_reg[0]_i_2_n_5 ;
  wire \period_count_reg[0]_i_2_n_6 ;
  wire \period_count_reg[0]_i_2_n_7 ;
  wire \period_count_reg[12]_i_1_n_0 ;
  wire \period_count_reg[12]_i_1_n_1 ;
  wire \period_count_reg[12]_i_1_n_2 ;
  wire \period_count_reg[12]_i_1_n_3 ;
  wire \period_count_reg[12]_i_1_n_4 ;
  wire \period_count_reg[12]_i_1_n_5 ;
  wire \period_count_reg[12]_i_1_n_6 ;
  wire \period_count_reg[12]_i_1_n_7 ;
  wire \period_count_reg[16]_i_1_n_0 ;
  wire \period_count_reg[16]_i_1_n_1 ;
  wire \period_count_reg[16]_i_1_n_2 ;
  wire \period_count_reg[16]_i_1_n_3 ;
  wire \period_count_reg[16]_i_1_n_4 ;
  wire \period_count_reg[16]_i_1_n_5 ;
  wire \period_count_reg[16]_i_1_n_6 ;
  wire \period_count_reg[16]_i_1_n_7 ;
  wire \period_count_reg[20]_i_1_n_0 ;
  wire \period_count_reg[20]_i_1_n_1 ;
  wire \period_count_reg[20]_i_1_n_2 ;
  wire \period_count_reg[20]_i_1_n_3 ;
  wire \period_count_reg[20]_i_1_n_4 ;
  wire \period_count_reg[20]_i_1_n_5 ;
  wire \period_count_reg[20]_i_1_n_6 ;
  wire \period_count_reg[20]_i_1_n_7 ;
  wire \period_count_reg[24]_i_1_n_0 ;
  wire \period_count_reg[24]_i_1_n_1 ;
  wire \period_count_reg[24]_i_1_n_2 ;
  wire \period_count_reg[24]_i_1_n_3 ;
  wire \period_count_reg[24]_i_1_n_4 ;
  wire \period_count_reg[24]_i_1_n_5 ;
  wire \period_count_reg[24]_i_1_n_6 ;
  wire \period_count_reg[24]_i_1_n_7 ;
  wire \period_count_reg[28]_i_1_n_1 ;
  wire \period_count_reg[28]_i_1_n_2 ;
  wire \period_count_reg[28]_i_1_n_3 ;
  wire \period_count_reg[28]_i_1_n_4 ;
  wire \period_count_reg[28]_i_1_n_5 ;
  wire \period_count_reg[28]_i_1_n_6 ;
  wire \period_count_reg[28]_i_1_n_7 ;
  wire \period_count_reg[4]_i_1_n_0 ;
  wire \period_count_reg[4]_i_1_n_1 ;
  wire \period_count_reg[4]_i_1_n_2 ;
  wire \period_count_reg[4]_i_1_n_3 ;
  wire \period_count_reg[4]_i_1_n_4 ;
  wire \period_count_reg[4]_i_1_n_5 ;
  wire \period_count_reg[4]_i_1_n_6 ;
  wire \period_count_reg[4]_i_1_n_7 ;
  wire \period_count_reg[8]_i_1_n_0 ;
  wire \period_count_reg[8]_i_1_n_1 ;
  wire \period_count_reg[8]_i_1_n_2 ;
  wire \period_count_reg[8]_i_1_n_3 ;
  wire \period_count_reg[8]_i_1_n_4 ;
  wire \period_count_reg[8]_i_1_n_5 ;
  wire \period_count_reg[8]_i_1_n_6 ;
  wire \period_count_reg[8]_i_1_n_7 ;
  wire pulse_count;
  wire pulse_count0_carry__0_i_1_n_0;
  wire pulse_count0_carry__0_i_2_n_0;
  wire pulse_count0_carry__0_i_3_n_0;
  wire pulse_count0_carry__0_i_4_n_0;
  wire pulse_count0_carry__0_i_5_n_0;
  wire pulse_count0_carry__0_i_6_n_0;
  wire pulse_count0_carry__0_i_7_n_0;
  wire pulse_count0_carry__0_i_8_n_0;
  wire pulse_count0_carry__0_n_0;
  wire pulse_count0_carry__0_n_1;
  wire pulse_count0_carry__0_n_2;
  wire pulse_count0_carry__0_n_3;
  wire pulse_count0_carry__1_i_1_n_0;
  wire pulse_count0_carry__1_i_2_n_0;
  wire pulse_count0_carry__1_i_3_n_0;
  wire pulse_count0_carry__1_i_4_n_0;
  wire pulse_count0_carry__1_i_5_n_0;
  wire pulse_count0_carry__1_i_6_n_0;
  wire pulse_count0_carry__1_i_7_n_0;
  wire pulse_count0_carry__1_i_8_n_0;
  wire pulse_count0_carry__1_n_0;
  wire pulse_count0_carry__1_n_1;
  wire pulse_count0_carry__1_n_2;
  wire pulse_count0_carry__1_n_3;
  wire pulse_count0_carry__2_i_1_n_0;
  wire pulse_count0_carry__2_i_2_n_0;
  wire pulse_count0_carry__2_i_3_n_0;
  wire pulse_count0_carry__2_i_4_n_0;
  wire pulse_count0_carry__2_i_5_n_0;
  wire pulse_count0_carry__2_i_6_n_0;
  wire pulse_count0_carry__2_i_7_n_0;
  wire pulse_count0_carry__2_i_8_n_0;
  wire pulse_count0_carry__2_n_0;
  wire pulse_count0_carry__2_n_1;
  wire pulse_count0_carry__2_n_2;
  wire pulse_count0_carry__2_n_3;
  wire pulse_count0_carry_i_1_n_0;
  wire pulse_count0_carry_i_2_n_0;
  wire pulse_count0_carry_i_3_n_0;
  wire pulse_count0_carry_i_4_n_0;
  wire pulse_count0_carry_i_5_n_0;
  wire pulse_count0_carry_i_6_n_0;
  wire pulse_count0_carry_i_7_n_0;
  wire pulse_count0_carry_i_8_n_0;
  wire pulse_count0_carry_n_0;
  wire pulse_count0_carry_n_1;
  wire pulse_count0_carry_n_2;
  wire pulse_count0_carry_n_3;
  wire [31:1]pulse_count1;
  wire pulse_count1_carry__0_i_1_n_0;
  wire pulse_count1_carry__0_i_2_n_0;
  wire pulse_count1_carry__0_i_3_n_0;
  wire pulse_count1_carry__0_i_4_n_0;
  wire pulse_count1_carry__0_n_0;
  wire pulse_count1_carry__0_n_1;
  wire pulse_count1_carry__0_n_2;
  wire pulse_count1_carry__0_n_3;
  wire pulse_count1_carry__1_i_1_n_0;
  wire pulse_count1_carry__1_i_2_n_0;
  wire pulse_count1_carry__1_i_3_n_0;
  wire pulse_count1_carry__1_i_4_n_0;
  wire pulse_count1_carry__1_n_0;
  wire pulse_count1_carry__1_n_1;
  wire pulse_count1_carry__1_n_2;
  wire pulse_count1_carry__1_n_3;
  wire pulse_count1_carry__2_i_1_n_0;
  wire pulse_count1_carry__2_i_2_n_0;
  wire pulse_count1_carry__2_i_3_n_0;
  wire pulse_count1_carry__2_i_4_n_0;
  wire pulse_count1_carry__2_n_0;
  wire pulse_count1_carry__2_n_1;
  wire pulse_count1_carry__2_n_2;
  wire pulse_count1_carry__2_n_3;
  wire pulse_count1_carry__3_i_1_n_0;
  wire pulse_count1_carry__3_i_2_n_0;
  wire pulse_count1_carry__3_i_3_n_0;
  wire pulse_count1_carry__3_i_4_n_0;
  wire pulse_count1_carry__3_n_0;
  wire pulse_count1_carry__3_n_1;
  wire pulse_count1_carry__3_n_2;
  wire pulse_count1_carry__3_n_3;
  wire pulse_count1_carry__4_i_1_n_0;
  wire pulse_count1_carry__4_i_2_n_0;
  wire pulse_count1_carry__4_i_3_n_0;
  wire pulse_count1_carry__4_i_4_n_0;
  wire pulse_count1_carry__4_n_0;
  wire pulse_count1_carry__4_n_1;
  wire pulse_count1_carry__4_n_2;
  wire pulse_count1_carry__4_n_3;
  wire pulse_count1_carry__5_i_1_n_0;
  wire pulse_count1_carry__5_i_2_n_0;
  wire pulse_count1_carry__5_i_3_n_0;
  wire pulse_count1_carry__5_i_4_n_0;
  wire pulse_count1_carry__5_n_0;
  wire pulse_count1_carry__5_n_1;
  wire pulse_count1_carry__5_n_2;
  wire pulse_count1_carry__5_n_3;
  wire pulse_count1_carry__6_i_1_n_0;
  wire pulse_count1_carry__6_i_2_n_0;
  wire pulse_count1_carry__6_i_3_n_0;
  wire pulse_count1_carry__6_n_2;
  wire pulse_count1_carry__6_n_3;
  wire pulse_count1_carry_i_1_n_0;
  wire pulse_count1_carry_i_2_n_0;
  wire pulse_count1_carry_i_3_n_0;
  wire pulse_count1_carry_i_4_n_0;
  wire pulse_count1_carry_n_0;
  wire pulse_count1_carry_n_1;
  wire pulse_count1_carry_n_2;
  wire pulse_count1_carry_n_3;
  wire \pulse_count[0]_i_1_n_0 ;
  wire \pulse_count[0]_i_4_n_0 ;
  wire [31:0]pulse_count_reg;
  wire \pulse_count_reg[0]_i_3_n_0 ;
  wire \pulse_count_reg[0]_i_3_n_1 ;
  wire \pulse_count_reg[0]_i_3_n_2 ;
  wire \pulse_count_reg[0]_i_3_n_3 ;
  wire \pulse_count_reg[0]_i_3_n_4 ;
  wire \pulse_count_reg[0]_i_3_n_5 ;
  wire \pulse_count_reg[0]_i_3_n_6 ;
  wire \pulse_count_reg[0]_i_3_n_7 ;
  wire \pulse_count_reg[12]_i_1_n_0 ;
  wire \pulse_count_reg[12]_i_1_n_1 ;
  wire \pulse_count_reg[12]_i_1_n_2 ;
  wire \pulse_count_reg[12]_i_1_n_3 ;
  wire \pulse_count_reg[12]_i_1_n_4 ;
  wire \pulse_count_reg[12]_i_1_n_5 ;
  wire \pulse_count_reg[12]_i_1_n_6 ;
  wire \pulse_count_reg[12]_i_1_n_7 ;
  wire \pulse_count_reg[16]_i_1_n_0 ;
  wire \pulse_count_reg[16]_i_1_n_1 ;
  wire \pulse_count_reg[16]_i_1_n_2 ;
  wire \pulse_count_reg[16]_i_1_n_3 ;
  wire \pulse_count_reg[16]_i_1_n_4 ;
  wire \pulse_count_reg[16]_i_1_n_5 ;
  wire \pulse_count_reg[16]_i_1_n_6 ;
  wire \pulse_count_reg[16]_i_1_n_7 ;
  wire \pulse_count_reg[20]_i_1_n_0 ;
  wire \pulse_count_reg[20]_i_1_n_1 ;
  wire \pulse_count_reg[20]_i_1_n_2 ;
  wire \pulse_count_reg[20]_i_1_n_3 ;
  wire \pulse_count_reg[20]_i_1_n_4 ;
  wire \pulse_count_reg[20]_i_1_n_5 ;
  wire \pulse_count_reg[20]_i_1_n_6 ;
  wire \pulse_count_reg[20]_i_1_n_7 ;
  wire \pulse_count_reg[24]_i_1_n_0 ;
  wire \pulse_count_reg[24]_i_1_n_1 ;
  wire \pulse_count_reg[24]_i_1_n_2 ;
  wire \pulse_count_reg[24]_i_1_n_3 ;
  wire \pulse_count_reg[24]_i_1_n_4 ;
  wire \pulse_count_reg[24]_i_1_n_5 ;
  wire \pulse_count_reg[24]_i_1_n_6 ;
  wire \pulse_count_reg[24]_i_1_n_7 ;
  wire \pulse_count_reg[28]_i_1_n_1 ;
  wire \pulse_count_reg[28]_i_1_n_2 ;
  wire \pulse_count_reg[28]_i_1_n_3 ;
  wire \pulse_count_reg[28]_i_1_n_4 ;
  wire \pulse_count_reg[28]_i_1_n_5 ;
  wire \pulse_count_reg[28]_i_1_n_6 ;
  wire \pulse_count_reg[28]_i_1_n_7 ;
  wire \pulse_count_reg[4]_i_1_n_0 ;
  wire \pulse_count_reg[4]_i_1_n_1 ;
  wire \pulse_count_reg[4]_i_1_n_2 ;
  wire \pulse_count_reg[4]_i_1_n_3 ;
  wire \pulse_count_reg[4]_i_1_n_4 ;
  wire \pulse_count_reg[4]_i_1_n_5 ;
  wire \pulse_count_reg[4]_i_1_n_6 ;
  wire \pulse_count_reg[4]_i_1_n_7 ;
  wire \pulse_count_reg[8]_i_1_n_0 ;
  wire \pulse_count_reg[8]_i_1_n_1 ;
  wire \pulse_count_reg[8]_i_1_n_2 ;
  wire \pulse_count_reg[8]_i_1_n_3 ;
  wire \pulse_count_reg[8]_i_1_n_4 ;
  wire \pulse_count_reg[8]_i_1_n_5 ;
  wire \pulse_count_reg[8]_i_1_n_6 ;
  wire \pulse_count_reg[8]_i_1_n_7 ;
  wire [2:0]pulse_count_reg_reg;
  wire pulse_start;
  wire pulse_start_i_1_n_0;
  wire s_axi_aclk;
  wire [5:0]s_axi_araddr;
  wire s_axi_araddr_0_sn_1;
  wire s_axi_araddr_3_sn_1;
  wire s_axi_aresetn;
  wire \s_axi_rdata[0]_i_2_n_0 ;
  wire \s_axi_rdata[1]_i_2_n_0 ;
  wire \s_axi_rdata[2]_i_2_n_0 ;
  wire \s_axi_rdata[2]_i_3_n_0 ;
  wire tx_gate_i_10_n_0;
  wire tx_gate_i_11_n_0;
  wire tx_gate_i_12_n_0;
  wire tx_gate_i_13_n_0;
  wire tx_gate_i_1_n_0;
  wire tx_gate_i_2_n_0;
  wire tx_gate_i_3_n_0;
  wire tx_gate_i_4_n_0;
  wire tx_gate_i_5_n_0;
  wire tx_gate_i_6_n_0;
  wire tx_gate_i_7_n_0;
  wire tx_gate_i_8_n_0;
  wire tx_gate_i_9_n_0;
  wire tx_gate_reg_0;
  wire [3:0]NLW_config_valid0_carry_O_UNCONNECTED;
  wire [3:0]NLW_config_valid0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_config_valid0_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_config_valid0_carry__2_O_UNCONNECTED;
  wire [3:0]NLW_period_count0_carry_O_UNCONNECTED;
  wire [3:0]NLW_period_count0_carry__0_O_UNCONNECTED;
  wire [3:3]NLW_period_count0_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_period_count0_carry__1_O_UNCONNECTED;
  wire [3:2]NLW_period_count1_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_period_count1_carry__6_O_UNCONNECTED;
  wire [3:3]\NLW_period_count_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:0]NLW_pulse_count0_carry_O_UNCONNECTED;
  wire [3:0]NLW_pulse_count0_carry__0_O_UNCONNECTED;
  wire [3:0]NLW_pulse_count0_carry__1_O_UNCONNECTED;
  wire [3:0]NLW_pulse_count0_carry__2_O_UNCONNECTED;
  wire [3:2]NLW_pulse_count1_carry__6_CO_UNCONNECTED;
  wire [3:3]NLW_pulse_count1_carry__6_O_UNCONNECTED;
  wire [3:3]\NLW_pulse_count_reg[28]_i_1_CO_UNCONNECTED ;

  assign s_axi_araddr_0_sp_1 = s_axi_araddr_0_sn_1;
  assign s_axi_araddr_3_sp_1 = s_axi_araddr_3_sn_1;
  LUT2 #(
    .INIT(4'h1)) 
    \active_pri_ticks[31]_i_1 
       (.I0(busy_reg_0),
        .I1(\active_pri_ticks[31]_i_2_n_0 ),
        .O(active_pw_ticks_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF01FFFFFF)) 
    \active_pri_ticks[31]_i_2 
       (.I0(tx_gate_i_8_n_0),
        .I1(tx_gate_i_7_n_0),
        .I2(tx_gate_i_6_n_0),
        .I3(config_valid0),
        .I4(busy_reg_1),
        .I5(core_busy),
        .O(\active_pri_ticks[31]_i_2_n_0 ));
  FDRE \active_pri_ticks_reg[0] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [0]),
        .Q(active_pri_ticks[0]),
        .R(clear));
  FDRE \active_pri_ticks_reg[10] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [10]),
        .Q(active_pri_ticks[10]),
        .R(clear));
  FDRE \active_pri_ticks_reg[11] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [11]),
        .Q(active_pri_ticks[11]),
        .R(clear));
  FDRE \active_pri_ticks_reg[12] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [12]),
        .Q(active_pri_ticks[12]),
        .R(clear));
  FDRE \active_pri_ticks_reg[13] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [13]),
        .Q(active_pri_ticks[13]),
        .R(clear));
  FDRE \active_pri_ticks_reg[14] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [14]),
        .Q(active_pri_ticks[14]),
        .R(clear));
  FDRE \active_pri_ticks_reg[15] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [15]),
        .Q(active_pri_ticks[15]),
        .R(clear));
  FDRE \active_pri_ticks_reg[16] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [16]),
        .Q(active_pri_ticks[16]),
        .R(clear));
  FDRE \active_pri_ticks_reg[17] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [17]),
        .Q(active_pri_ticks[17]),
        .R(clear));
  FDRE \active_pri_ticks_reg[18] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [18]),
        .Q(active_pri_ticks[18]),
        .R(clear));
  FDRE \active_pri_ticks_reg[19] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [19]),
        .Q(active_pri_ticks[19]),
        .R(clear));
  FDRE \active_pri_ticks_reg[1] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [1]),
        .Q(active_pri_ticks[1]),
        .R(clear));
  FDRE \active_pri_ticks_reg[20] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [20]),
        .Q(active_pri_ticks[20]),
        .R(clear));
  FDRE \active_pri_ticks_reg[21] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [21]),
        .Q(active_pri_ticks[21]),
        .R(clear));
  FDRE \active_pri_ticks_reg[22] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [22]),
        .Q(active_pri_ticks[22]),
        .R(clear));
  FDRE \active_pri_ticks_reg[23] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [23]),
        .Q(active_pri_ticks[23]),
        .R(clear));
  FDRE \active_pri_ticks_reg[24] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [24]),
        .Q(active_pri_ticks[24]),
        .R(clear));
  FDRE \active_pri_ticks_reg[25] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [25]),
        .Q(active_pri_ticks[25]),
        .R(clear));
  FDRE \active_pri_ticks_reg[26] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [26]),
        .Q(active_pri_ticks[26]),
        .R(clear));
  FDRE \active_pri_ticks_reg[27] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [27]),
        .Q(active_pri_ticks[27]),
        .R(clear));
  FDRE \active_pri_ticks_reg[28] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [28]),
        .Q(active_pri_ticks[28]),
        .R(clear));
  FDRE \active_pri_ticks_reg[29] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [29]),
        .Q(active_pri_ticks[29]),
        .R(clear));
  FDRE \active_pri_ticks_reg[2] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [2]),
        .Q(active_pri_ticks[2]),
        .R(clear));
  FDRE \active_pri_ticks_reg[30] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [30]),
        .Q(active_pri_ticks[30]),
        .R(clear));
  FDRE \active_pri_ticks_reg[31] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [31]),
        .Q(active_pri_ticks[31]),
        .R(clear));
  FDRE \active_pri_ticks_reg[3] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [3]),
        .Q(active_pri_ticks[3]),
        .R(clear));
  FDRE \active_pri_ticks_reg[4] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [4]),
        .Q(active_pri_ticks[4]),
        .R(clear));
  FDRE \active_pri_ticks_reg[5] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [5]),
        .Q(active_pri_ticks[5]),
        .R(clear));
  FDRE \active_pri_ticks_reg[6] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [6]),
        .Q(active_pri_ticks[6]),
        .R(clear));
  FDRE \active_pri_ticks_reg[7] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [7]),
        .Q(active_pri_ticks[7]),
        .R(clear));
  FDRE \active_pri_ticks_reg[8] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [8]),
        .Q(active_pri_ticks[8]),
        .R(clear));
  FDRE \active_pri_ticks_reg[9] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(\active_pri_ticks_reg[31]_0 [9]),
        .Q(active_pri_ticks[9]),
        .R(clear));
  FDRE \active_pw_ticks_reg[0] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[0]),
        .Q(active_pw_ticks[0]),
        .R(clear));
  FDRE \active_pw_ticks_reg[10] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[10]),
        .Q(active_pw_ticks[10]),
        .R(clear));
  FDRE \active_pw_ticks_reg[11] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[11]),
        .Q(active_pw_ticks[11]),
        .R(clear));
  FDRE \active_pw_ticks_reg[12] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[12]),
        .Q(active_pw_ticks[12]),
        .R(clear));
  FDRE \active_pw_ticks_reg[13] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[13]),
        .Q(active_pw_ticks[13]),
        .R(clear));
  FDRE \active_pw_ticks_reg[14] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[14]),
        .Q(active_pw_ticks[14]),
        .R(clear));
  FDRE \active_pw_ticks_reg[15] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[15]),
        .Q(active_pw_ticks[15]),
        .R(clear));
  FDRE \active_pw_ticks_reg[16] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[16]),
        .Q(active_pw_ticks[16]),
        .R(clear));
  FDRE \active_pw_ticks_reg[17] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[17]),
        .Q(active_pw_ticks[17]),
        .R(clear));
  FDRE \active_pw_ticks_reg[18] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[18]),
        .Q(active_pw_ticks[18]),
        .R(clear));
  FDRE \active_pw_ticks_reg[19] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[19]),
        .Q(active_pw_ticks[19]),
        .R(clear));
  FDRE \active_pw_ticks_reg[1] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[1]),
        .Q(active_pw_ticks[1]),
        .R(clear));
  FDRE \active_pw_ticks_reg[20] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[20]),
        .Q(active_pw_ticks[20]),
        .R(clear));
  FDRE \active_pw_ticks_reg[21] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[21]),
        .Q(active_pw_ticks[21]),
        .R(clear));
  FDRE \active_pw_ticks_reg[22] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[22]),
        .Q(active_pw_ticks[22]),
        .R(clear));
  FDRE \active_pw_ticks_reg[23] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[23]),
        .Q(active_pw_ticks[23]),
        .R(clear));
  FDRE \active_pw_ticks_reg[24] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[24]),
        .Q(active_pw_ticks[24]),
        .R(clear));
  FDRE \active_pw_ticks_reg[25] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[25]),
        .Q(active_pw_ticks[25]),
        .R(clear));
  FDRE \active_pw_ticks_reg[26] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[26]),
        .Q(active_pw_ticks[26]),
        .R(clear));
  FDRE \active_pw_ticks_reg[27] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[27]),
        .Q(active_pw_ticks[27]),
        .R(clear));
  FDRE \active_pw_ticks_reg[28] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[28]),
        .Q(active_pw_ticks[28]),
        .R(clear));
  FDRE \active_pw_ticks_reg[29] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[29]),
        .Q(active_pw_ticks[29]),
        .R(clear));
  FDRE \active_pw_ticks_reg[2] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[2]),
        .Q(active_pw_ticks[2]),
        .R(clear));
  FDRE \active_pw_ticks_reg[30] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[30]),
        .Q(active_pw_ticks[30]),
        .R(clear));
  FDRE \active_pw_ticks_reg[31] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[31]),
        .Q(active_pw_ticks[31]),
        .R(clear));
  FDRE \active_pw_ticks_reg[3] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[3]),
        .Q(active_pw_ticks[3]),
        .R(clear));
  FDRE \active_pw_ticks_reg[4] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[4]),
        .Q(active_pw_ticks[4]),
        .R(clear));
  FDRE \active_pw_ticks_reg[5] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[5]),
        .Q(active_pw_ticks[5]),
        .R(clear));
  FDRE \active_pw_ticks_reg[6] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[6]),
        .Q(active_pw_ticks[6]),
        .R(clear));
  FDRE \active_pw_ticks_reg[7] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[7]),
        .Q(active_pw_ticks[7]),
        .R(clear));
  FDRE \active_pw_ticks_reg[8] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[8]),
        .Q(active_pw_ticks[8]),
        .R(clear));
  FDRE \active_pw_ticks_reg[9] 
       (.C(s_axi_aclk),
        .CE(active_pw_ticks_0),
        .D(Q[9]),
        .Q(active_pw_ticks[9]),
        .R(clear));
  LUT1 #(
    .INIT(2'h1)) 
    bresp_error_i_1
       (.I0(s_axi_aresetn),
        .O(clear));
  LUT5 #(
    .INIT(32'h0000F400)) 
    busy_i_1
       (.I0(tx_gate_i_3_n_0),
        .I1(busy_reg_1),
        .I2(core_busy),
        .I3(s_axi_aresetn),
        .I4(busy_reg_0),
        .O(busy_i_1_n_0));
  FDRE busy_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(busy_i_1_n_0),
        .Q(core_busy),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hF000F400F0000000)) 
    config_error_i_1
       (.I0(core_busy),
        .I1(busy_reg_1),
        .I2(data2),
        .I3(s_axi_aresetn),
        .I4(busy_reg_0),
        .I5(\active_pri_ticks[31]_i_2_n_0 ),
        .O(config_error_i_1_n_0));
  FDRE config_error_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(config_error_i_1_n_0),
        .Q(data2),
        .R(1'b0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 config_valid0_carry
       (.CI(1'b0),
        .CO({config_valid0_carry_n_0,config_valid0_carry_n_1,config_valid0_carry_n_2,config_valid0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({config_valid0_carry_i_1_n_0,config_valid0_carry_i_2_n_0,config_valid0_carry_i_3_n_0,config_valid0_carry_i_4_n_0}),
        .O(NLW_config_valid0_carry_O_UNCONNECTED[3:0]),
        .S({config_valid0_carry_i_5_n_0,config_valid0_carry_i_6_n_0,config_valid0_carry_i_7_n_0,config_valid0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 config_valid0_carry__0
       (.CI(config_valid0_carry_n_0),
        .CO({config_valid0_carry__0_n_0,config_valid0_carry__0_n_1,config_valid0_carry__0_n_2,config_valid0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({config_valid0_carry__0_i_1_n_0,config_valid0_carry__0_i_2_n_0,config_valid0_carry__0_i_3_n_0,config_valid0_carry__0_i_4_n_0}),
        .O(NLW_config_valid0_carry__0_O_UNCONNECTED[3:0]),
        .S({config_valid0_carry__0_i_5_n_0,config_valid0_carry__0_i_6_n_0,config_valid0_carry__0_i_7_n_0,config_valid0_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__0_i_1
       (.I0(\active_pri_ticks_reg[31]_0 [15]),
        .I1(Q[15]),
        .I2(\active_pri_ticks_reg[31]_0 [14]),
        .I3(Q[14]),
        .O(config_valid0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__0_i_2
       (.I0(\active_pri_ticks_reg[31]_0 [13]),
        .I1(Q[13]),
        .I2(\active_pri_ticks_reg[31]_0 [12]),
        .I3(Q[12]),
        .O(config_valid0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__0_i_3
       (.I0(\active_pri_ticks_reg[31]_0 [11]),
        .I1(Q[11]),
        .I2(\active_pri_ticks_reg[31]_0 [10]),
        .I3(Q[10]),
        .O(config_valid0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__0_i_4
       (.I0(\active_pri_ticks_reg[31]_0 [9]),
        .I1(Q[9]),
        .I2(\active_pri_ticks_reg[31]_0 [8]),
        .I3(Q[8]),
        .O(config_valid0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__0_i_5
       (.I0(\active_pri_ticks_reg[31]_0 [14]),
        .I1(Q[14]),
        .I2(Q[15]),
        .I3(\active_pri_ticks_reg[31]_0 [15]),
        .O(config_valid0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__0_i_6
       (.I0(\active_pri_ticks_reg[31]_0 [12]),
        .I1(Q[12]),
        .I2(Q[13]),
        .I3(\active_pri_ticks_reg[31]_0 [13]),
        .O(config_valid0_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__0_i_7
       (.I0(\active_pri_ticks_reg[31]_0 [10]),
        .I1(Q[10]),
        .I2(Q[11]),
        .I3(\active_pri_ticks_reg[31]_0 [11]),
        .O(config_valid0_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__0_i_8
       (.I0(\active_pri_ticks_reg[31]_0 [8]),
        .I1(Q[8]),
        .I2(Q[9]),
        .I3(\active_pri_ticks_reg[31]_0 [9]),
        .O(config_valid0_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 config_valid0_carry__1
       (.CI(config_valid0_carry__0_n_0),
        .CO({config_valid0_carry__1_n_0,config_valid0_carry__1_n_1,config_valid0_carry__1_n_2,config_valid0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({config_valid0_carry__1_i_1_n_0,config_valid0_carry__1_i_2_n_0,config_valid0_carry__1_i_3_n_0,config_valid0_carry__1_i_4_n_0}),
        .O(NLW_config_valid0_carry__1_O_UNCONNECTED[3:0]),
        .S({config_valid0_carry__1_i_5_n_0,config_valid0_carry__1_i_6_n_0,config_valid0_carry__1_i_7_n_0,config_valid0_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__1_i_1
       (.I0(\active_pri_ticks_reg[31]_0 [23]),
        .I1(Q[23]),
        .I2(\active_pri_ticks_reg[31]_0 [22]),
        .I3(Q[22]),
        .O(config_valid0_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__1_i_2
       (.I0(\active_pri_ticks_reg[31]_0 [21]),
        .I1(Q[21]),
        .I2(\active_pri_ticks_reg[31]_0 [20]),
        .I3(Q[20]),
        .O(config_valid0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__1_i_3
       (.I0(\active_pri_ticks_reg[31]_0 [19]),
        .I1(Q[19]),
        .I2(\active_pri_ticks_reg[31]_0 [18]),
        .I3(Q[18]),
        .O(config_valid0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__1_i_4
       (.I0(\active_pri_ticks_reg[31]_0 [17]),
        .I1(Q[17]),
        .I2(\active_pri_ticks_reg[31]_0 [16]),
        .I3(Q[16]),
        .O(config_valid0_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__1_i_5
       (.I0(\active_pri_ticks_reg[31]_0 [22]),
        .I1(Q[22]),
        .I2(Q[23]),
        .I3(\active_pri_ticks_reg[31]_0 [23]),
        .O(config_valid0_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__1_i_6
       (.I0(\active_pri_ticks_reg[31]_0 [20]),
        .I1(Q[20]),
        .I2(Q[21]),
        .I3(\active_pri_ticks_reg[31]_0 [21]),
        .O(config_valid0_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__1_i_7
       (.I0(\active_pri_ticks_reg[31]_0 [18]),
        .I1(Q[18]),
        .I2(Q[19]),
        .I3(\active_pri_ticks_reg[31]_0 [19]),
        .O(config_valid0_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__1_i_8
       (.I0(\active_pri_ticks_reg[31]_0 [16]),
        .I1(Q[16]),
        .I2(Q[17]),
        .I3(\active_pri_ticks_reg[31]_0 [17]),
        .O(config_valid0_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 config_valid0_carry__2
       (.CI(config_valid0_carry__1_n_0),
        .CO({config_valid0,config_valid0_carry__2_n_1,config_valid0_carry__2_n_2,config_valid0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({config_valid0_carry__2_i_1_n_0,config_valid0_carry__2_i_2_n_0,config_valid0_carry__2_i_3_n_0,config_valid0_carry__2_i_4_n_0}),
        .O(NLW_config_valid0_carry__2_O_UNCONNECTED[3:0]),
        .S({config_valid0_carry__2_i_5_n_0,config_valid0_carry__2_i_6_n_0,config_valid0_carry__2_i_7_n_0,config_valid0_carry__2_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__2_i_1
       (.I0(\active_pri_ticks_reg[31]_0 [31]),
        .I1(Q[31]),
        .I2(\active_pri_ticks_reg[31]_0 [30]),
        .I3(Q[30]),
        .O(config_valid0_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__2_i_2
       (.I0(\active_pri_ticks_reg[31]_0 [29]),
        .I1(Q[29]),
        .I2(\active_pri_ticks_reg[31]_0 [28]),
        .I3(Q[28]),
        .O(config_valid0_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__2_i_3
       (.I0(\active_pri_ticks_reg[31]_0 [27]),
        .I1(Q[27]),
        .I2(\active_pri_ticks_reg[31]_0 [26]),
        .I3(Q[26]),
        .O(config_valid0_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry__2_i_4
       (.I0(\active_pri_ticks_reg[31]_0 [25]),
        .I1(Q[25]),
        .I2(\active_pri_ticks_reg[31]_0 [24]),
        .I3(Q[24]),
        .O(config_valid0_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__2_i_5
       (.I0(\active_pri_ticks_reg[31]_0 [31]),
        .I1(Q[31]),
        .I2(Q[30]),
        .I3(\active_pri_ticks_reg[31]_0 [30]),
        .O(config_valid0_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__2_i_6
       (.I0(\active_pri_ticks_reg[31]_0 [28]),
        .I1(Q[28]),
        .I2(Q[29]),
        .I3(\active_pri_ticks_reg[31]_0 [29]),
        .O(config_valid0_carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__2_i_7
       (.I0(\active_pri_ticks_reg[31]_0 [26]),
        .I1(Q[26]),
        .I2(Q[27]),
        .I3(\active_pri_ticks_reg[31]_0 [27]),
        .O(config_valid0_carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry__2_i_8
       (.I0(\active_pri_ticks_reg[31]_0 [24]),
        .I1(Q[24]),
        .I2(Q[25]),
        .I3(\active_pri_ticks_reg[31]_0 [25]),
        .O(config_valid0_carry__2_i_8_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry_i_1
       (.I0(\active_pri_ticks_reg[31]_0 [7]),
        .I1(Q[7]),
        .I2(\active_pri_ticks_reg[31]_0 [6]),
        .I3(Q[6]),
        .O(config_valid0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry_i_2
       (.I0(\active_pri_ticks_reg[31]_0 [5]),
        .I1(Q[5]),
        .I2(\active_pri_ticks_reg[31]_0 [4]),
        .I3(Q[4]),
        .O(config_valid0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry_i_3
       (.I0(\active_pri_ticks_reg[31]_0 [3]),
        .I1(Q[3]),
        .I2(\active_pri_ticks_reg[31]_0 [2]),
        .I3(Q[2]),
        .O(config_valid0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    config_valid0_carry_i_4
       (.I0(\active_pri_ticks_reg[31]_0 [1]),
        .I1(Q[1]),
        .I2(\active_pri_ticks_reg[31]_0 [0]),
        .I3(Q[0]),
        .O(config_valid0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry_i_5
       (.I0(\active_pri_ticks_reg[31]_0 [6]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(\active_pri_ticks_reg[31]_0 [7]),
        .O(config_valid0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry_i_6
       (.I0(\active_pri_ticks_reg[31]_0 [4]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(\active_pri_ticks_reg[31]_0 [5]),
        .O(config_valid0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry_i_7
       (.I0(\active_pri_ticks_reg[31]_0 [2]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(\active_pri_ticks_reg[31]_0 [3]),
        .O(config_valid0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    config_valid0_carry_i_8
       (.I0(\active_pri_ticks_reg[31]_0 [0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(\active_pri_ticks_reg[31]_0 [1]),
        .O(config_valid0_carry_i_8_n_0));
  CARRY4 period_count0_carry
       (.CI(1'b0),
        .CO({period_count0_carry_n_0,period_count0_carry_n_1,period_count0_carry_n_2,period_count0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_period_count0_carry_O_UNCONNECTED[3:0]),
        .S({period_count0_carry_i_1_n_0,period_count0_carry_i_2_n_0,period_count0_carry_i_3_n_0,period_count0_carry_i_4_n_0}));
  CARRY4 period_count0_carry__0
       (.CI(period_count0_carry_n_0),
        .CO({period_count0_carry__0_n_0,period_count0_carry__0_n_1,period_count0_carry__0_n_2,period_count0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_period_count0_carry__0_O_UNCONNECTED[3:0]),
        .S({period_count0_carry__0_i_1_n_0,period_count0_carry__0_i_2_n_0,period_count0_carry__0_i_3_n_0,period_count0_carry__0_i_4_n_0}));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry__0_i_1
       (.I0(period_count_reg[21]),
        .I1(period_count1[21]),
        .I2(period_count_reg[22]),
        .I3(period_count1[22]),
        .I4(period_count1[23]),
        .I5(period_count_reg[23]),
        .O(period_count0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry__0_i_2
       (.I0(period_count_reg[18]),
        .I1(period_count1[18]),
        .I2(period_count_reg[19]),
        .I3(period_count1[19]),
        .I4(period_count1[20]),
        .I5(period_count_reg[20]),
        .O(period_count0_carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry__0_i_3
       (.I0(period_count_reg[15]),
        .I1(period_count1[15]),
        .I2(period_count_reg[16]),
        .I3(period_count1[16]),
        .I4(period_count1[17]),
        .I5(period_count_reg[17]),
        .O(period_count0_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry__0_i_4
       (.I0(period_count_reg[12]),
        .I1(period_count1[12]),
        .I2(period_count_reg[13]),
        .I3(period_count1[13]),
        .I4(period_count1[14]),
        .I5(period_count_reg[14]),
        .O(period_count0_carry__0_i_4_n_0));
  CARRY4 period_count0_carry__1
       (.CI(period_count0_carry__0_n_0),
        .CO({NLW_period_count0_carry__1_CO_UNCONNECTED[3],period_count0,period_count0_carry__1_n_2,period_count0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_period_count0_carry__1_O_UNCONNECTED[3:0]),
        .S({1'b0,period_count0_carry__1_i_1_n_0,period_count0_carry__1_i_2_n_0,period_count0_carry__1_i_3_n_0}));
  LUT4 #(
    .INIT(16'h9009)) 
    period_count0_carry__1_i_1
       (.I0(period_count_reg[30]),
        .I1(period_count1[30]),
        .I2(period_count1[31]),
        .I3(period_count_reg[31]),
        .O(period_count0_carry__1_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry__1_i_2
       (.I0(period_count_reg[27]),
        .I1(period_count1[27]),
        .I2(period_count_reg[28]),
        .I3(period_count1[28]),
        .I4(period_count1[29]),
        .I5(period_count_reg[29]),
        .O(period_count0_carry__1_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry__1_i_3
       (.I0(period_count_reg[24]),
        .I1(period_count1[24]),
        .I2(period_count_reg[25]),
        .I3(period_count1[25]),
        .I4(period_count1[26]),
        .I5(period_count_reg[26]),
        .O(period_count0_carry__1_i_3_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry_i_1
       (.I0(period_count_reg[9]),
        .I1(period_count1[9]),
        .I2(period_count_reg[10]),
        .I3(period_count1[10]),
        .I4(period_count1[11]),
        .I5(period_count_reg[11]),
        .O(period_count0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry_i_2
       (.I0(period_count_reg[6]),
        .I1(period_count1[6]),
        .I2(period_count_reg[7]),
        .I3(period_count1[7]),
        .I4(period_count1[8]),
        .I5(period_count_reg[8]),
        .O(period_count0_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    period_count0_carry_i_3
       (.I0(period_count_reg[3]),
        .I1(period_count1[3]),
        .I2(period_count_reg[4]),
        .I3(period_count1[4]),
        .I4(period_count1[5]),
        .I5(period_count_reg[5]),
        .O(period_count0_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h6006000000006006)) 
    period_count0_carry_i_4
       (.I0(active_pri_ticks[0]),
        .I1(period_count_reg[0]),
        .I2(period_count_reg[1]),
        .I3(period_count1[1]),
        .I4(period_count1[2]),
        .I5(period_count_reg[2]),
        .O(period_count0_carry_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry
       (.CI(1'b0),
        .CO({period_count1_carry_n_0,period_count1_carry_n_1,period_count1_carry_n_2,period_count1_carry_n_3}),
        .CYINIT(active_pri_ticks[0]),
        .DI(active_pri_ticks[4:1]),
        .O(period_count1[4:1]),
        .S({period_count1_carry_i_1_n_0,period_count1_carry_i_2_n_0,period_count1_carry_i_3_n_0,period_count1_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__0
       (.CI(period_count1_carry_n_0),
        .CO({period_count1_carry__0_n_0,period_count1_carry__0_n_1,period_count1_carry__0_n_2,period_count1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(active_pri_ticks[8:5]),
        .O(period_count1[8:5]),
        .S({period_count1_carry__0_i_1_n_0,period_count1_carry__0_i_2_n_0,period_count1_carry__0_i_3_n_0,period_count1_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__0_i_1
       (.I0(active_pri_ticks[8]),
        .O(period_count1_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__0_i_2
       (.I0(active_pri_ticks[7]),
        .O(period_count1_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__0_i_3
       (.I0(active_pri_ticks[6]),
        .O(period_count1_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__0_i_4
       (.I0(active_pri_ticks[5]),
        .O(period_count1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__1
       (.CI(period_count1_carry__0_n_0),
        .CO({period_count1_carry__1_n_0,period_count1_carry__1_n_1,period_count1_carry__1_n_2,period_count1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(active_pri_ticks[12:9]),
        .O(period_count1[12:9]),
        .S({period_count1_carry__1_i_1_n_0,period_count1_carry__1_i_2_n_0,period_count1_carry__1_i_3_n_0,period_count1_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__1_i_1
       (.I0(active_pri_ticks[12]),
        .O(period_count1_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__1_i_2
       (.I0(active_pri_ticks[11]),
        .O(period_count1_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__1_i_3
       (.I0(active_pri_ticks[10]),
        .O(period_count1_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__1_i_4
       (.I0(active_pri_ticks[9]),
        .O(period_count1_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__2
       (.CI(period_count1_carry__1_n_0),
        .CO({period_count1_carry__2_n_0,period_count1_carry__2_n_1,period_count1_carry__2_n_2,period_count1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(active_pri_ticks[16:13]),
        .O(period_count1[16:13]),
        .S({period_count1_carry__2_i_1_n_0,period_count1_carry__2_i_2_n_0,period_count1_carry__2_i_3_n_0,period_count1_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__2_i_1
       (.I0(active_pri_ticks[16]),
        .O(period_count1_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__2_i_2
       (.I0(active_pri_ticks[15]),
        .O(period_count1_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__2_i_3
       (.I0(active_pri_ticks[14]),
        .O(period_count1_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__2_i_4
       (.I0(active_pri_ticks[13]),
        .O(period_count1_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__3
       (.CI(period_count1_carry__2_n_0),
        .CO({period_count1_carry__3_n_0,period_count1_carry__3_n_1,period_count1_carry__3_n_2,period_count1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(active_pri_ticks[20:17]),
        .O(period_count1[20:17]),
        .S({period_count1_carry__3_i_1_n_0,period_count1_carry__3_i_2_n_0,period_count1_carry__3_i_3_n_0,period_count1_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__3_i_1
       (.I0(active_pri_ticks[20]),
        .O(period_count1_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__3_i_2
       (.I0(active_pri_ticks[19]),
        .O(period_count1_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__3_i_3
       (.I0(active_pri_ticks[18]),
        .O(period_count1_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__3_i_4
       (.I0(active_pri_ticks[17]),
        .O(period_count1_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__4
       (.CI(period_count1_carry__3_n_0),
        .CO({period_count1_carry__4_n_0,period_count1_carry__4_n_1,period_count1_carry__4_n_2,period_count1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(active_pri_ticks[24:21]),
        .O(period_count1[24:21]),
        .S({period_count1_carry__4_i_1_n_0,period_count1_carry__4_i_2_n_0,period_count1_carry__4_i_3_n_0,period_count1_carry__4_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__4_i_1
       (.I0(active_pri_ticks[24]),
        .O(period_count1_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__4_i_2
       (.I0(active_pri_ticks[23]),
        .O(period_count1_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__4_i_3
       (.I0(active_pri_ticks[22]),
        .O(period_count1_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__4_i_4
       (.I0(active_pri_ticks[21]),
        .O(period_count1_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__5
       (.CI(period_count1_carry__4_n_0),
        .CO({period_count1_carry__5_n_0,period_count1_carry__5_n_1,period_count1_carry__5_n_2,period_count1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(active_pri_ticks[28:25]),
        .O(period_count1[28:25]),
        .S({period_count1_carry__5_i_1_n_0,period_count1_carry__5_i_2_n_0,period_count1_carry__5_i_3_n_0,period_count1_carry__5_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__5_i_1
       (.I0(active_pri_ticks[28]),
        .O(period_count1_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__5_i_2
       (.I0(active_pri_ticks[27]),
        .O(period_count1_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__5_i_3
       (.I0(active_pri_ticks[26]),
        .O(period_count1_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__5_i_4
       (.I0(active_pri_ticks[25]),
        .O(period_count1_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 period_count1_carry__6
       (.CI(period_count1_carry__5_n_0),
        .CO({NLW_period_count1_carry__6_CO_UNCONNECTED[3:2],period_count1_carry__6_n_2,period_count1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,active_pri_ticks[30:29]}),
        .O({NLW_period_count1_carry__6_O_UNCONNECTED[3],period_count1[31:29]}),
        .S({1'b0,period_count1_carry__6_i_1_n_0,period_count1_carry__6_i_2_n_0,period_count1_carry__6_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__6_i_1
       (.I0(active_pri_ticks[31]),
        .O(period_count1_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__6_i_2
       (.I0(active_pri_ticks[30]),
        .O(period_count1_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry__6_i_3
       (.I0(active_pri_ticks[29]),
        .O(period_count1_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry_i_1
       (.I0(active_pri_ticks[4]),
        .O(period_count1_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry_i_2
       (.I0(active_pri_ticks[3]),
        .O(period_count1_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry_i_3
       (.I0(active_pri_ticks[2]),
        .O(period_count1_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    period_count1_carry_i_4
       (.I0(active_pri_ticks[1]),
        .O(period_count1_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'hFFFFD5FF)) 
    \period_count[0]_i_1 
       (.I0(\active_pri_ticks[31]_i_2_n_0 ),
        .I1(period_count0),
        .I2(core_busy),
        .I3(s_axi_aresetn),
        .I4(busy_reg_0),
        .O(\period_count[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \period_count[0]_i_3 
       (.I0(period_count_reg[0]),
        .O(\period_count[0]_i_3_n_0 ));
  FDRE \period_count_reg[0] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[0]_i_2_n_7 ),
        .Q(period_count_reg[0]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\period_count_reg[0]_i_2_n_0 ,\period_count_reg[0]_i_2_n_1 ,\period_count_reg[0]_i_2_n_2 ,\period_count_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\period_count_reg[0]_i_2_n_4 ,\period_count_reg[0]_i_2_n_5 ,\period_count_reg[0]_i_2_n_6 ,\period_count_reg[0]_i_2_n_7 }),
        .S({period_count_reg[3:1],\period_count[0]_i_3_n_0 }));
  FDRE \period_count_reg[10] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[8]_i_1_n_5 ),
        .Q(period_count_reg[10]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[11] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[8]_i_1_n_4 ),
        .Q(period_count_reg[11]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[12] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[12]_i_1_n_7 ),
        .Q(period_count_reg[12]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[12]_i_1 
       (.CI(\period_count_reg[8]_i_1_n_0 ),
        .CO({\period_count_reg[12]_i_1_n_0 ,\period_count_reg[12]_i_1_n_1 ,\period_count_reg[12]_i_1_n_2 ,\period_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[12]_i_1_n_4 ,\period_count_reg[12]_i_1_n_5 ,\period_count_reg[12]_i_1_n_6 ,\period_count_reg[12]_i_1_n_7 }),
        .S(period_count_reg[15:12]));
  FDRE \period_count_reg[13] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[12]_i_1_n_6 ),
        .Q(period_count_reg[13]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[14] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[12]_i_1_n_5 ),
        .Q(period_count_reg[14]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[15] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[12]_i_1_n_4 ),
        .Q(period_count_reg[15]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[16] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[16]_i_1_n_7 ),
        .Q(period_count_reg[16]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[16]_i_1 
       (.CI(\period_count_reg[12]_i_1_n_0 ),
        .CO({\period_count_reg[16]_i_1_n_0 ,\period_count_reg[16]_i_1_n_1 ,\period_count_reg[16]_i_1_n_2 ,\period_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[16]_i_1_n_4 ,\period_count_reg[16]_i_1_n_5 ,\period_count_reg[16]_i_1_n_6 ,\period_count_reg[16]_i_1_n_7 }),
        .S(period_count_reg[19:16]));
  FDRE \period_count_reg[17] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[16]_i_1_n_6 ),
        .Q(period_count_reg[17]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[18] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[16]_i_1_n_5 ),
        .Q(period_count_reg[18]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[19] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[16]_i_1_n_4 ),
        .Q(period_count_reg[19]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[1] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[0]_i_2_n_6 ),
        .Q(period_count_reg[1]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[20] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[20]_i_1_n_7 ),
        .Q(period_count_reg[20]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[20]_i_1 
       (.CI(\period_count_reg[16]_i_1_n_0 ),
        .CO({\period_count_reg[20]_i_1_n_0 ,\period_count_reg[20]_i_1_n_1 ,\period_count_reg[20]_i_1_n_2 ,\period_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[20]_i_1_n_4 ,\period_count_reg[20]_i_1_n_5 ,\period_count_reg[20]_i_1_n_6 ,\period_count_reg[20]_i_1_n_7 }),
        .S(period_count_reg[23:20]));
  FDRE \period_count_reg[21] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[20]_i_1_n_6 ),
        .Q(period_count_reg[21]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[22] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[20]_i_1_n_5 ),
        .Q(period_count_reg[22]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[23] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[20]_i_1_n_4 ),
        .Q(period_count_reg[23]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[24] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[24]_i_1_n_7 ),
        .Q(period_count_reg[24]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[24]_i_1 
       (.CI(\period_count_reg[20]_i_1_n_0 ),
        .CO({\period_count_reg[24]_i_1_n_0 ,\period_count_reg[24]_i_1_n_1 ,\period_count_reg[24]_i_1_n_2 ,\period_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[24]_i_1_n_4 ,\period_count_reg[24]_i_1_n_5 ,\period_count_reg[24]_i_1_n_6 ,\period_count_reg[24]_i_1_n_7 }),
        .S(period_count_reg[27:24]));
  FDRE \period_count_reg[25] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[24]_i_1_n_6 ),
        .Q(period_count_reg[25]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[26] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[24]_i_1_n_5 ),
        .Q(period_count_reg[26]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[27] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[24]_i_1_n_4 ),
        .Q(period_count_reg[27]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[28] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[28]_i_1_n_7 ),
        .Q(period_count_reg[28]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[28]_i_1 
       (.CI(\period_count_reg[24]_i_1_n_0 ),
        .CO({\NLW_period_count_reg[28]_i_1_CO_UNCONNECTED [3],\period_count_reg[28]_i_1_n_1 ,\period_count_reg[28]_i_1_n_2 ,\period_count_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[28]_i_1_n_4 ,\period_count_reg[28]_i_1_n_5 ,\period_count_reg[28]_i_1_n_6 ,\period_count_reg[28]_i_1_n_7 }),
        .S(period_count_reg[31:28]));
  FDRE \period_count_reg[29] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[28]_i_1_n_6 ),
        .Q(period_count_reg[29]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[2] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[0]_i_2_n_5 ),
        .Q(period_count_reg[2]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[30] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[28]_i_1_n_5 ),
        .Q(period_count_reg[30]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[31] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[28]_i_1_n_4 ),
        .Q(period_count_reg[31]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[3] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[0]_i_2_n_4 ),
        .Q(period_count_reg[3]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[4] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[4]_i_1_n_7 ),
        .Q(period_count_reg[4]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[4]_i_1 
       (.CI(\period_count_reg[0]_i_2_n_0 ),
        .CO({\period_count_reg[4]_i_1_n_0 ,\period_count_reg[4]_i_1_n_1 ,\period_count_reg[4]_i_1_n_2 ,\period_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[4]_i_1_n_4 ,\period_count_reg[4]_i_1_n_5 ,\period_count_reg[4]_i_1_n_6 ,\period_count_reg[4]_i_1_n_7 }),
        .S(period_count_reg[7:4]));
  FDRE \period_count_reg[5] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[4]_i_1_n_6 ),
        .Q(period_count_reg[5]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[6] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[4]_i_1_n_5 ),
        .Q(period_count_reg[6]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[7] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[4]_i_1_n_4 ),
        .Q(period_count_reg[7]),
        .R(\period_count[0]_i_1_n_0 ));
  FDRE \period_count_reg[8] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[8]_i_1_n_7 ),
        .Q(period_count_reg[8]),
        .R(\period_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \period_count_reg[8]_i_1 
       (.CI(\period_count_reg[4]_i_1_n_0 ),
        .CO({\period_count_reg[8]_i_1_n_0 ,\period_count_reg[8]_i_1_n_1 ,\period_count_reg[8]_i_1_n_2 ,\period_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\period_count_reg[8]_i_1_n_4 ,\period_count_reg[8]_i_1_n_5 ,\period_count_reg[8]_i_1_n_6 ,\period_count_reg[8]_i_1_n_7 }),
        .S(period_count_reg[11:8]));
  FDRE \period_count_reg[9] 
       (.C(s_axi_aclk),
        .CE(core_busy),
        .D(\period_count_reg[8]_i_1_n_6 ),
        .Q(period_count_reg[9]),
        .R(\period_count[0]_i_1_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 pulse_count0_carry
       (.CI(1'b0),
        .CO({pulse_count0_carry_n_0,pulse_count0_carry_n_1,pulse_count0_carry_n_2,pulse_count0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({pulse_count0_carry_i_1_n_0,pulse_count0_carry_i_2_n_0,pulse_count0_carry_i_3_n_0,pulse_count0_carry_i_4_n_0}),
        .O(NLW_pulse_count0_carry_O_UNCONNECTED[3:0]),
        .S({pulse_count0_carry_i_5_n_0,pulse_count0_carry_i_6_n_0,pulse_count0_carry_i_7_n_0,pulse_count0_carry_i_8_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 pulse_count0_carry__0
       (.CI(pulse_count0_carry_n_0),
        .CO({pulse_count0_carry__0_n_0,pulse_count0_carry__0_n_1,pulse_count0_carry__0_n_2,pulse_count0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({pulse_count0_carry__0_i_1_n_0,pulse_count0_carry__0_i_2_n_0,pulse_count0_carry__0_i_3_n_0,pulse_count0_carry__0_i_4_n_0}),
        .O(NLW_pulse_count0_carry__0_O_UNCONNECTED[3:0]),
        .S({pulse_count0_carry__0_i_5_n_0,pulse_count0_carry__0_i_6_n_0,pulse_count0_carry__0_i_7_n_0,pulse_count0_carry__0_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__0_i_1
       (.I0(pulse_count_reg[15]),
        .I1(pulse_count1[15]),
        .I2(pulse_count_reg[14]),
        .I3(pulse_count1[14]),
        .O(pulse_count0_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__0_i_2
       (.I0(pulse_count_reg[13]),
        .I1(pulse_count1[13]),
        .I2(pulse_count_reg[12]),
        .I3(pulse_count1[12]),
        .O(pulse_count0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__0_i_3
       (.I0(pulse_count_reg[11]),
        .I1(pulse_count1[11]),
        .I2(pulse_count_reg[10]),
        .I3(pulse_count1[10]),
        .O(pulse_count0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__0_i_4
       (.I0(pulse_count_reg[9]),
        .I1(pulse_count1[9]),
        .I2(pulse_count_reg[8]),
        .I3(pulse_count1[8]),
        .O(pulse_count0_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__0_i_5
       (.I0(pulse_count1[15]),
        .I1(pulse_count_reg[15]),
        .I2(pulse_count1[14]),
        .I3(pulse_count_reg[14]),
        .O(pulse_count0_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__0_i_6
       (.I0(pulse_count1[13]),
        .I1(pulse_count_reg[13]),
        .I2(pulse_count1[12]),
        .I3(pulse_count_reg[12]),
        .O(pulse_count0_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__0_i_7
       (.I0(pulse_count1[11]),
        .I1(pulse_count_reg[11]),
        .I2(pulse_count1[10]),
        .I3(pulse_count_reg[10]),
        .O(pulse_count0_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__0_i_8
       (.I0(pulse_count1[9]),
        .I1(pulse_count_reg[9]),
        .I2(pulse_count1[8]),
        .I3(pulse_count_reg[8]),
        .O(pulse_count0_carry__0_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 pulse_count0_carry__1
       (.CI(pulse_count0_carry__0_n_0),
        .CO({pulse_count0_carry__1_n_0,pulse_count0_carry__1_n_1,pulse_count0_carry__1_n_2,pulse_count0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({pulse_count0_carry__1_i_1_n_0,pulse_count0_carry__1_i_2_n_0,pulse_count0_carry__1_i_3_n_0,pulse_count0_carry__1_i_4_n_0}),
        .O(NLW_pulse_count0_carry__1_O_UNCONNECTED[3:0]),
        .S({pulse_count0_carry__1_i_5_n_0,pulse_count0_carry__1_i_6_n_0,pulse_count0_carry__1_i_7_n_0,pulse_count0_carry__1_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__1_i_1
       (.I0(pulse_count_reg[23]),
        .I1(pulse_count1[23]),
        .I2(pulse_count_reg[22]),
        .I3(pulse_count1[22]),
        .O(pulse_count0_carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__1_i_2
       (.I0(pulse_count_reg[21]),
        .I1(pulse_count1[21]),
        .I2(pulse_count_reg[20]),
        .I3(pulse_count1[20]),
        .O(pulse_count0_carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__1_i_3
       (.I0(pulse_count_reg[19]),
        .I1(pulse_count1[19]),
        .I2(pulse_count_reg[18]),
        .I3(pulse_count1[18]),
        .O(pulse_count0_carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__1_i_4
       (.I0(pulse_count_reg[17]),
        .I1(pulse_count1[17]),
        .I2(pulse_count_reg[16]),
        .I3(pulse_count1[16]),
        .O(pulse_count0_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__1_i_5
       (.I0(pulse_count1[23]),
        .I1(pulse_count_reg[23]),
        .I2(pulse_count1[22]),
        .I3(pulse_count_reg[22]),
        .O(pulse_count0_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__1_i_6
       (.I0(pulse_count1[21]),
        .I1(pulse_count_reg[21]),
        .I2(pulse_count1[20]),
        .I3(pulse_count_reg[20]),
        .O(pulse_count0_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__1_i_7
       (.I0(pulse_count1[19]),
        .I1(pulse_count_reg[19]),
        .I2(pulse_count1[18]),
        .I3(pulse_count_reg[18]),
        .O(pulse_count0_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__1_i_8
       (.I0(pulse_count1[17]),
        .I1(pulse_count_reg[17]),
        .I2(pulse_count1[16]),
        .I3(pulse_count_reg[16]),
        .O(pulse_count0_carry__1_i_8_n_0));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 pulse_count0_carry__2
       (.CI(pulse_count0_carry__1_n_0),
        .CO({pulse_count0_carry__2_n_0,pulse_count0_carry__2_n_1,pulse_count0_carry__2_n_2,pulse_count0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({pulse_count0_carry__2_i_1_n_0,pulse_count0_carry__2_i_2_n_0,pulse_count0_carry__2_i_3_n_0,pulse_count0_carry__2_i_4_n_0}),
        .O(NLW_pulse_count0_carry__2_O_UNCONNECTED[3:0]),
        .S({pulse_count0_carry__2_i_5_n_0,pulse_count0_carry__2_i_6_n_0,pulse_count0_carry__2_i_7_n_0,pulse_count0_carry__2_i_8_n_0}));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__2_i_1
       (.I0(pulse_count_reg[31]),
        .I1(pulse_count1[31]),
        .I2(pulse_count_reg[30]),
        .I3(pulse_count1[30]),
        .O(pulse_count0_carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__2_i_2
       (.I0(pulse_count_reg[29]),
        .I1(pulse_count1[29]),
        .I2(pulse_count_reg[28]),
        .I3(pulse_count1[28]),
        .O(pulse_count0_carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__2_i_3
       (.I0(pulse_count_reg[27]),
        .I1(pulse_count1[27]),
        .I2(pulse_count_reg[26]),
        .I3(pulse_count1[26]),
        .O(pulse_count0_carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry__2_i_4
       (.I0(pulse_count_reg[25]),
        .I1(pulse_count1[25]),
        .I2(pulse_count_reg[24]),
        .I3(pulse_count1[24]),
        .O(pulse_count0_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__2_i_5
       (.I0(pulse_count1[31]),
        .I1(pulse_count_reg[31]),
        .I2(pulse_count1[30]),
        .I3(pulse_count_reg[30]),
        .O(pulse_count0_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__2_i_6
       (.I0(pulse_count1[29]),
        .I1(pulse_count_reg[29]),
        .I2(pulse_count1[28]),
        .I3(pulse_count_reg[28]),
        .O(pulse_count0_carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__2_i_7
       (.I0(pulse_count1[27]),
        .I1(pulse_count_reg[27]),
        .I2(pulse_count1[26]),
        .I3(pulse_count_reg[26]),
        .O(pulse_count0_carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry__2_i_8
       (.I0(pulse_count1[25]),
        .I1(pulse_count_reg[25]),
        .I2(pulse_count1[24]),
        .I3(pulse_count_reg[24]),
        .O(pulse_count0_carry__2_i_8_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry_i_1
       (.I0(pulse_count_reg[7]),
        .I1(pulse_count1[7]),
        .I2(pulse_count_reg[6]),
        .I3(pulse_count1[6]),
        .O(pulse_count0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry_i_2
       (.I0(pulse_count_reg[5]),
        .I1(pulse_count1[5]),
        .I2(pulse_count_reg[4]),
        .I3(pulse_count1[4]),
        .O(pulse_count0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h22B2)) 
    pulse_count0_carry_i_3
       (.I0(pulse_count_reg[3]),
        .I1(pulse_count1[3]),
        .I2(pulse_count_reg[2]),
        .I3(pulse_count1[2]),
        .O(pulse_count0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hB222)) 
    pulse_count0_carry_i_4
       (.I0(pulse_count_reg[1]),
        .I1(pulse_count1[1]),
        .I2(pulse_count_reg[0]),
        .I3(active_pw_ticks[0]),
        .O(pulse_count0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry_i_5
       (.I0(pulse_count1[7]),
        .I1(pulse_count_reg[7]),
        .I2(pulse_count1[6]),
        .I3(pulse_count_reg[6]),
        .O(pulse_count0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry_i_6
       (.I0(pulse_count1[5]),
        .I1(pulse_count_reg[5]),
        .I2(pulse_count1[4]),
        .I3(pulse_count_reg[4]),
        .O(pulse_count0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    pulse_count0_carry_i_7
       (.I0(pulse_count1[3]),
        .I1(pulse_count_reg[3]),
        .I2(pulse_count1[2]),
        .I3(pulse_count_reg[2]),
        .O(pulse_count0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h6006)) 
    pulse_count0_carry_i_8
       (.I0(active_pw_ticks[0]),
        .I1(pulse_count_reg[0]),
        .I2(pulse_count1[1]),
        .I3(pulse_count_reg[1]),
        .O(pulse_count0_carry_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry
       (.CI(1'b0),
        .CO({pulse_count1_carry_n_0,pulse_count1_carry_n_1,pulse_count1_carry_n_2,pulse_count1_carry_n_3}),
        .CYINIT(active_pw_ticks[0]),
        .DI(active_pw_ticks[4:1]),
        .O(pulse_count1[4:1]),
        .S({pulse_count1_carry_i_1_n_0,pulse_count1_carry_i_2_n_0,pulse_count1_carry_i_3_n_0,pulse_count1_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__0
       (.CI(pulse_count1_carry_n_0),
        .CO({pulse_count1_carry__0_n_0,pulse_count1_carry__0_n_1,pulse_count1_carry__0_n_2,pulse_count1_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(active_pw_ticks[8:5]),
        .O(pulse_count1[8:5]),
        .S({pulse_count1_carry__0_i_1_n_0,pulse_count1_carry__0_i_2_n_0,pulse_count1_carry__0_i_3_n_0,pulse_count1_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__0_i_1
       (.I0(active_pw_ticks[8]),
        .O(pulse_count1_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__0_i_2
       (.I0(active_pw_ticks[7]),
        .O(pulse_count1_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__0_i_3
       (.I0(active_pw_ticks[6]),
        .O(pulse_count1_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__0_i_4
       (.I0(active_pw_ticks[5]),
        .O(pulse_count1_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__1
       (.CI(pulse_count1_carry__0_n_0),
        .CO({pulse_count1_carry__1_n_0,pulse_count1_carry__1_n_1,pulse_count1_carry__1_n_2,pulse_count1_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(active_pw_ticks[12:9]),
        .O(pulse_count1[12:9]),
        .S({pulse_count1_carry__1_i_1_n_0,pulse_count1_carry__1_i_2_n_0,pulse_count1_carry__1_i_3_n_0,pulse_count1_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__1_i_1
       (.I0(active_pw_ticks[12]),
        .O(pulse_count1_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__1_i_2
       (.I0(active_pw_ticks[11]),
        .O(pulse_count1_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__1_i_3
       (.I0(active_pw_ticks[10]),
        .O(pulse_count1_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__1_i_4
       (.I0(active_pw_ticks[9]),
        .O(pulse_count1_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__2
       (.CI(pulse_count1_carry__1_n_0),
        .CO({pulse_count1_carry__2_n_0,pulse_count1_carry__2_n_1,pulse_count1_carry__2_n_2,pulse_count1_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(active_pw_ticks[16:13]),
        .O(pulse_count1[16:13]),
        .S({pulse_count1_carry__2_i_1_n_0,pulse_count1_carry__2_i_2_n_0,pulse_count1_carry__2_i_3_n_0,pulse_count1_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__2_i_1
       (.I0(active_pw_ticks[16]),
        .O(pulse_count1_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__2_i_2
       (.I0(active_pw_ticks[15]),
        .O(pulse_count1_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__2_i_3
       (.I0(active_pw_ticks[14]),
        .O(pulse_count1_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__2_i_4
       (.I0(active_pw_ticks[13]),
        .O(pulse_count1_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__3
       (.CI(pulse_count1_carry__2_n_0),
        .CO({pulse_count1_carry__3_n_0,pulse_count1_carry__3_n_1,pulse_count1_carry__3_n_2,pulse_count1_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI(active_pw_ticks[20:17]),
        .O(pulse_count1[20:17]),
        .S({pulse_count1_carry__3_i_1_n_0,pulse_count1_carry__3_i_2_n_0,pulse_count1_carry__3_i_3_n_0,pulse_count1_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__3_i_1
       (.I0(active_pw_ticks[20]),
        .O(pulse_count1_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__3_i_2
       (.I0(active_pw_ticks[19]),
        .O(pulse_count1_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__3_i_3
       (.I0(active_pw_ticks[18]),
        .O(pulse_count1_carry__3_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__3_i_4
       (.I0(active_pw_ticks[17]),
        .O(pulse_count1_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__4
       (.CI(pulse_count1_carry__3_n_0),
        .CO({pulse_count1_carry__4_n_0,pulse_count1_carry__4_n_1,pulse_count1_carry__4_n_2,pulse_count1_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI(active_pw_ticks[24:21]),
        .O(pulse_count1[24:21]),
        .S({pulse_count1_carry__4_i_1_n_0,pulse_count1_carry__4_i_2_n_0,pulse_count1_carry__4_i_3_n_0,pulse_count1_carry__4_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__4_i_1
       (.I0(active_pw_ticks[24]),
        .O(pulse_count1_carry__4_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__4_i_2
       (.I0(active_pw_ticks[23]),
        .O(pulse_count1_carry__4_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__4_i_3
       (.I0(active_pw_ticks[22]),
        .O(pulse_count1_carry__4_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__4_i_4
       (.I0(active_pw_ticks[21]),
        .O(pulse_count1_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__5
       (.CI(pulse_count1_carry__4_n_0),
        .CO({pulse_count1_carry__5_n_0,pulse_count1_carry__5_n_1,pulse_count1_carry__5_n_2,pulse_count1_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI(active_pw_ticks[28:25]),
        .O(pulse_count1[28:25]),
        .S({pulse_count1_carry__5_i_1_n_0,pulse_count1_carry__5_i_2_n_0,pulse_count1_carry__5_i_3_n_0,pulse_count1_carry__5_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__5_i_1
       (.I0(active_pw_ticks[28]),
        .O(pulse_count1_carry__5_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__5_i_2
       (.I0(active_pw_ticks[27]),
        .O(pulse_count1_carry__5_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__5_i_3
       (.I0(active_pw_ticks[26]),
        .O(pulse_count1_carry__5_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__5_i_4
       (.I0(active_pw_ticks[25]),
        .O(pulse_count1_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 pulse_count1_carry__6
       (.CI(pulse_count1_carry__5_n_0),
        .CO({NLW_pulse_count1_carry__6_CO_UNCONNECTED[3:2],pulse_count1_carry__6_n_2,pulse_count1_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,active_pw_ticks[30:29]}),
        .O({NLW_pulse_count1_carry__6_O_UNCONNECTED[3],pulse_count1[31:29]}),
        .S({1'b0,pulse_count1_carry__6_i_1_n_0,pulse_count1_carry__6_i_2_n_0,pulse_count1_carry__6_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__6_i_1
       (.I0(active_pw_ticks[31]),
        .O(pulse_count1_carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__6_i_2
       (.I0(active_pw_ticks[30]),
        .O(pulse_count1_carry__6_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry__6_i_3
       (.I0(active_pw_ticks[29]),
        .O(pulse_count1_carry__6_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry_i_1
       (.I0(active_pw_ticks[4]),
        .O(pulse_count1_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry_i_2
       (.I0(active_pw_ticks[3]),
        .O(pulse_count1_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry_i_3
       (.I0(active_pw_ticks[2]),
        .O(pulse_count1_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    pulse_count1_carry_i_4
       (.I0(active_pw_ticks[1]),
        .O(pulse_count1_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'hFDF5FDF5FFF5F5F5)) 
    \pulse_count[0]_i_1 
       (.I0(\active_pri_ticks[31]_i_2_n_0 ),
        .I1(pulse_count0_carry__2_n_0),
        .I2(tx_gate_i_5_n_0),
        .I3(core_busy),
        .I4(period_count0),
        .I5(tx_gate_reg_0),
        .O(\pulse_count[0]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \pulse_count[0]_i_2 
       (.I0(core_busy),
        .I1(tx_gate_reg_0),
        .O(pulse_count));
  LUT1 #(
    .INIT(2'h1)) 
    \pulse_count[0]_i_4 
       (.I0(pulse_count_reg[0]),
        .O(\pulse_count[0]_i_4_n_0 ));
  FDRE \pulse_count_reg[0] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[0]_i_3_n_7 ),
        .Q(pulse_count_reg[0]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\pulse_count_reg[0]_i_3_n_0 ,\pulse_count_reg[0]_i_3_n_1 ,\pulse_count_reg[0]_i_3_n_2 ,\pulse_count_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\pulse_count_reg[0]_i_3_n_4 ,\pulse_count_reg[0]_i_3_n_5 ,\pulse_count_reg[0]_i_3_n_6 ,\pulse_count_reg[0]_i_3_n_7 }),
        .S({pulse_count_reg[3:1],\pulse_count[0]_i_4_n_0 }));
  FDRE \pulse_count_reg[10] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[8]_i_1_n_5 ),
        .Q(pulse_count_reg[10]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[11] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[8]_i_1_n_4 ),
        .Q(pulse_count_reg[11]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[12] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[12]_i_1_n_7 ),
        .Q(pulse_count_reg[12]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[12]_i_1 
       (.CI(\pulse_count_reg[8]_i_1_n_0 ),
        .CO({\pulse_count_reg[12]_i_1_n_0 ,\pulse_count_reg[12]_i_1_n_1 ,\pulse_count_reg[12]_i_1_n_2 ,\pulse_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[12]_i_1_n_4 ,\pulse_count_reg[12]_i_1_n_5 ,\pulse_count_reg[12]_i_1_n_6 ,\pulse_count_reg[12]_i_1_n_7 }),
        .S(pulse_count_reg[15:12]));
  FDRE \pulse_count_reg[13] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[12]_i_1_n_6 ),
        .Q(pulse_count_reg[13]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[14] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[12]_i_1_n_5 ),
        .Q(pulse_count_reg[14]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[15] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[12]_i_1_n_4 ),
        .Q(pulse_count_reg[15]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[16] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[16]_i_1_n_7 ),
        .Q(pulse_count_reg[16]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[16]_i_1 
       (.CI(\pulse_count_reg[12]_i_1_n_0 ),
        .CO({\pulse_count_reg[16]_i_1_n_0 ,\pulse_count_reg[16]_i_1_n_1 ,\pulse_count_reg[16]_i_1_n_2 ,\pulse_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[16]_i_1_n_4 ,\pulse_count_reg[16]_i_1_n_5 ,\pulse_count_reg[16]_i_1_n_6 ,\pulse_count_reg[16]_i_1_n_7 }),
        .S(pulse_count_reg[19:16]));
  FDRE \pulse_count_reg[17] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[16]_i_1_n_6 ),
        .Q(pulse_count_reg[17]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[18] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[16]_i_1_n_5 ),
        .Q(pulse_count_reg[18]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[19] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[16]_i_1_n_4 ),
        .Q(pulse_count_reg[19]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[1] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[0]_i_3_n_6 ),
        .Q(pulse_count_reg[1]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[20] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[20]_i_1_n_7 ),
        .Q(pulse_count_reg[20]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[20]_i_1 
       (.CI(\pulse_count_reg[16]_i_1_n_0 ),
        .CO({\pulse_count_reg[20]_i_1_n_0 ,\pulse_count_reg[20]_i_1_n_1 ,\pulse_count_reg[20]_i_1_n_2 ,\pulse_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[20]_i_1_n_4 ,\pulse_count_reg[20]_i_1_n_5 ,\pulse_count_reg[20]_i_1_n_6 ,\pulse_count_reg[20]_i_1_n_7 }),
        .S(pulse_count_reg[23:20]));
  FDRE \pulse_count_reg[21] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[20]_i_1_n_6 ),
        .Q(pulse_count_reg[21]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[22] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[20]_i_1_n_5 ),
        .Q(pulse_count_reg[22]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[23] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[20]_i_1_n_4 ),
        .Q(pulse_count_reg[23]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[24] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[24]_i_1_n_7 ),
        .Q(pulse_count_reg[24]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[24]_i_1 
       (.CI(\pulse_count_reg[20]_i_1_n_0 ),
        .CO({\pulse_count_reg[24]_i_1_n_0 ,\pulse_count_reg[24]_i_1_n_1 ,\pulse_count_reg[24]_i_1_n_2 ,\pulse_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[24]_i_1_n_4 ,\pulse_count_reg[24]_i_1_n_5 ,\pulse_count_reg[24]_i_1_n_6 ,\pulse_count_reg[24]_i_1_n_7 }),
        .S(pulse_count_reg[27:24]));
  FDRE \pulse_count_reg[25] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[24]_i_1_n_6 ),
        .Q(pulse_count_reg[25]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[26] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[24]_i_1_n_5 ),
        .Q(pulse_count_reg[26]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[27] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[24]_i_1_n_4 ),
        .Q(pulse_count_reg[27]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[28] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[28]_i_1_n_7 ),
        .Q(pulse_count_reg[28]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[28]_i_1 
       (.CI(\pulse_count_reg[24]_i_1_n_0 ),
        .CO({\NLW_pulse_count_reg[28]_i_1_CO_UNCONNECTED [3],\pulse_count_reg[28]_i_1_n_1 ,\pulse_count_reg[28]_i_1_n_2 ,\pulse_count_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[28]_i_1_n_4 ,\pulse_count_reg[28]_i_1_n_5 ,\pulse_count_reg[28]_i_1_n_6 ,\pulse_count_reg[28]_i_1_n_7 }),
        .S(pulse_count_reg[31:28]));
  FDRE \pulse_count_reg[29] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[28]_i_1_n_6 ),
        .Q(pulse_count_reg[29]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[2] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[0]_i_3_n_5 ),
        .Q(pulse_count_reg[2]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[30] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[28]_i_1_n_5 ),
        .Q(pulse_count_reg[30]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[31] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[28]_i_1_n_4 ),
        .Q(pulse_count_reg[31]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[3] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[0]_i_3_n_4 ),
        .Q(pulse_count_reg[3]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[4] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[4]_i_1_n_7 ),
        .Q(pulse_count_reg[4]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[4]_i_1 
       (.CI(\pulse_count_reg[0]_i_3_n_0 ),
        .CO({\pulse_count_reg[4]_i_1_n_0 ,\pulse_count_reg[4]_i_1_n_1 ,\pulse_count_reg[4]_i_1_n_2 ,\pulse_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[4]_i_1_n_4 ,\pulse_count_reg[4]_i_1_n_5 ,\pulse_count_reg[4]_i_1_n_6 ,\pulse_count_reg[4]_i_1_n_7 }),
        .S(pulse_count_reg[7:4]));
  FDRE \pulse_count_reg[5] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[4]_i_1_n_6 ),
        .Q(pulse_count_reg[5]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[6] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[4]_i_1_n_5 ),
        .Q(pulse_count_reg[6]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[7] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[4]_i_1_n_4 ),
        .Q(pulse_count_reg[7]),
        .R(\pulse_count[0]_i_1_n_0 ));
  FDRE \pulse_count_reg[8] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[8]_i_1_n_7 ),
        .Q(pulse_count_reg[8]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \pulse_count_reg[8]_i_1 
       (.CI(\pulse_count_reg[4]_i_1_n_0 ),
        .CO({\pulse_count_reg[8]_i_1_n_0 ,\pulse_count_reg[8]_i_1_n_1 ,\pulse_count_reg[8]_i_1_n_2 ,\pulse_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\pulse_count_reg[8]_i_1_n_4 ,\pulse_count_reg[8]_i_1_n_5 ,\pulse_count_reg[8]_i_1_n_6 ,\pulse_count_reg[8]_i_1_n_7 }),
        .S(pulse_count_reg[11:8]));
  FDRE \pulse_count_reg[9] 
       (.C(s_axi_aclk),
        .CE(pulse_count),
        .D(\pulse_count_reg[8]_i_1_n_6 ),
        .Q(pulse_count_reg[9]),
        .R(\pulse_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0000D500)) 
    pulse_start_i_1
       (.I0(\active_pri_ticks[31]_i_2_n_0 ),
        .I1(period_count0),
        .I2(core_busy),
        .I3(s_axi_aresetn),
        .I4(busy_reg_0),
        .O(pulse_start_i_1_n_0));
  FDRE pulse_start_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(pulse_start_i_1_n_0),
        .Q(pulse_start),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hFFFFC840)) 
    \s_axi_rdata[0]_i_1 
       (.I0(s_axi_araddr[3]),
        .I1(\s_axi_rdata[2]_i_2_n_0 ),
        .I2(Q[0]),
        .I3(core_busy),
        .I4(\s_axi_rdata[0]_i_2_n_0 ),
        .O(D[0]));
  LUT4 #(
    .INIT(16'hF888)) 
    \s_axi_rdata[0]_i_2 
       (.I0(\active_pri_ticks_reg[31]_0 [0]),
        .I1(s_axi_araddr_0_sn_1),
        .I2(pulse_count_reg_reg[0]),
        .I3(s_axi_araddr_3_sn_1),
        .O(\s_axi_rdata[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFC840)) 
    \s_axi_rdata[1]_i_1 
       (.I0(s_axi_araddr[3]),
        .I1(\s_axi_rdata[2]_i_2_n_0 ),
        .I2(Q[1]),
        .I3(data2),
        .I4(\s_axi_rdata[1]_i_2_n_0 ),
        .O(D[1]));
  LUT4 #(
    .INIT(16'hF888)) 
    \s_axi_rdata[1]_i_2 
       (.I0(\active_pri_ticks_reg[31]_0 [1]),
        .I1(s_axi_araddr_0_sn_1),
        .I2(pulse_count_reg_reg[1]),
        .I3(s_axi_araddr_3_sn_1),
        .O(\s_axi_rdata[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFC840)) 
    \s_axi_rdata[2]_i_1 
       (.I0(s_axi_araddr[3]),
        .I1(\s_axi_rdata[2]_i_2_n_0 ),
        .I2(Q[2]),
        .I3(tx_gate_reg_0),
        .I4(\s_axi_rdata[2]_i_3_n_0 ),
        .O(D[2]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \s_axi_rdata[2]_i_2 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[5]),
        .I3(s_axi_araddr[4]),
        .I4(s_axi_araddr[2]),
        .O(\s_axi_rdata[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hF888)) 
    \s_axi_rdata[2]_i_3 
       (.I0(\active_pri_ticks_reg[31]_0 [2]),
        .I1(s_axi_araddr_0_sn_1),
        .I2(pulse_count_reg_reg[2]),
        .I3(s_axi_araddr_3_sn_1),
        .O(\s_axi_rdata[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \s_axi_rdata[31]_i_3 
       (.I0(s_axi_araddr[3]),
        .I1(s_axi_araddr[2]),
        .I2(s_axi_araddr[4]),
        .I3(s_axi_araddr[5]),
        .I4(s_axi_araddr[1]),
        .I5(s_axi_araddr[0]),
        .O(s_axi_araddr_3_sn_1));
  LUT6 #(
    .INIT(64'h0000000100000000)) 
    \s_axi_rdata[31]_i_4 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[5]),
        .I3(s_axi_araddr[4]),
        .I4(s_axi_araddr[2]),
        .I5(s_axi_araddr[3]),
        .O(s_axi_araddr_0_sn_1));
  LUT6 #(
    .INIT(64'h00000000EEEE222E)) 
    tx_gate_i_1
       (.I0(tx_gate_reg_0),
        .I1(tx_gate_i_2_n_0),
        .I2(tx_gate_i_3_n_0),
        .I3(core_busy),
        .I4(tx_gate_i_4_n_0),
        .I5(tx_gate_i_5_n_0),
        .O(tx_gate_i_1_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    tx_gate_i_10
       (.I0(Q[28]),
        .I1(Q[29]),
        .I2(Q[31]),
        .I3(Q[30]),
        .O(tx_gate_i_10_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    tx_gate_i_11
       (.I0(Q[16]),
        .I1(Q[17]),
        .I2(Q[18]),
        .I3(Q[19]),
        .O(tx_gate_i_11_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    tx_gate_i_12
       (.I0(Q[20]),
        .I1(Q[21]),
        .I2(Q[22]),
        .I3(Q[23]),
        .O(tx_gate_i_12_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    tx_gate_i_13
       (.I0(Q[13]),
        .I1(Q[12]),
        .I2(Q[11]),
        .I3(Q[10]),
        .I4(Q[0]),
        .I5(Q[1]),
        .O(tx_gate_i_13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFCCCAAAA)) 
    tx_gate_i_2
       (.I0(busy_reg_1),
        .I1(period_count0),
        .I2(pulse_count0_carry__2_n_0),
        .I3(tx_gate_reg_0),
        .I4(core_busy),
        .O(tx_gate_i_2_n_0));
  LUT4 #(
    .INIT(16'h5557)) 
    tx_gate_i_3
       (.I0(config_valid0),
        .I1(tx_gate_i_6_n_0),
        .I2(tx_gate_i_7_n_0),
        .I3(tx_gate_i_8_n_0),
        .O(tx_gate_i_3_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7000)) 
    tx_gate_i_4
       (.I0(tx_gate_reg_0),
        .I1(pulse_count0_carry__2_n_0),
        .I2(core_busy),
        .I3(period_count0),
        .O(tx_gate_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'hB)) 
    tx_gate_i_5
       (.I0(busy_reg_0),
        .I1(s_axi_aresetn),
        .O(tx_gate_i_5_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    tx_gate_i_6
       (.I0(Q[6]),
        .I1(Q[7]),
        .I2(Q[8]),
        .I3(Q[9]),
        .O(tx_gate_i_6_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    tx_gate_i_7
       (.I0(Q[14]),
        .I1(Q[15]),
        .I2(tx_gate_i_9_n_0),
        .I3(tx_gate_i_10_n_0),
        .I4(tx_gate_i_11_n_0),
        .I5(tx_gate_i_12_n_0),
        .O(tx_gate_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    tx_gate_i_8
       (.I0(tx_gate_i_13_n_0),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(Q[3]),
        .I4(Q[2]),
        .O(tx_gate_i_8_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    tx_gate_i_9
       (.I0(Q[24]),
        .I1(Q[25]),
        .I2(Q[26]),
        .I3(Q[27]),
        .O(tx_gate_i_9_n_0));
  FDRE tx_gate_reg
       (.C(s_axi_aclk),
        .CE(1'b1),
        .D(tx_gate_i_1_n_0),
        .Q(tx_gate_reg_0),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
