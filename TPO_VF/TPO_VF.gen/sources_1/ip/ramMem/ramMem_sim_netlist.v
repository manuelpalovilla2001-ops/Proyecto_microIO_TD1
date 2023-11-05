// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Oct 26 06:55:45 2023
// Host        : LAPTOP-6510M7RD running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Vivado_Proyectos/TPO_VF/TPO_VF.gen/sources_1/ip/ramMem/ramMem_sim_netlist.v
// Design      : ramMem
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010iclg400-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ramMem,blk_mem_gen_v8_4_4,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_4,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module ramMem
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [15:0]douta;

  wire [9:0]addra;
  wire clka;
  wire [15:0]dina;
  wire [15:0]douta;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [15:0]NLW_U0_doutb_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [15:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     1.442147 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "ramMem.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "16" *) 
  (* C_READ_WIDTH_B = "16" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "1" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "16" *) 
  (* C_WRITE_WIDTH_B = "16" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  ramMem_blk_mem_gen_v8_4_4 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[15:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[15:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.2"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
QGLtnqZzRetDH6gCWT4Js6wuLlZfrNx/VJp3sfR2NF+cxypO5AxN0oDKLJJtmdrtE/ueNDg+Qf7Z
TqBNRojORA==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
B6Ger3hRvfjHkaJ+W8639Kl3TzC9TogLuklOXEiMNdc4Im+DjEUzxb3DKlzu0VW3zxZqjJ3+wsW/
LnRmPCESi5Y9eRJaLFXg79EMfoj4X+nTdHAP6yCfltBADKegZ12gpnB/8ey5yn2KA74LUtPC7jna
iyjqSfsWLGnz6UdXzwk=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BX+DxgMPRyZbYojCUR9Sk8Lq+3ZigBz4yMFHQkmurfdfDzyTPJCE827eGiPyTenK1QPVhEtf9g06
0BFXq/0COPuU1BWJwdkz1c4dE6/exDwhvEh+hPx3vRY6z8fDEf6aGVIXrHDvrmddehe7yMSIpo+k
aXHR06EEdfHCFY4TggYwhcJVXjkE+ApsVuyfmEfPmYjo8hCWyQyBsUWIOY03q1+MvUjjsmTwgs9g
fh5MY9ToaLfoJxPKdCpsqrBX4LJ+VDGFlAqIcqHTE2jCmPiToZAFXB7fzf1wDjFCBlJyFVDBGi0i
m+CouLSb7X1mvVhdDZgNrZDJMV688Bu3o54vew==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DaIU/Ddc8USbZ2mURzujJDWDH1JbHl5tFVOOQ2aVaUPIA71yyE38OXVLEtF8rNmujYH30nEeQ+FV
LVJ16aaHw+iiuaqorTM3K5KLohVlN+WlcEtSXHuPNHjw8ddqtzpaX7pH1zqZH+YmfCL5oaNLqDH4
rkBnUl0/Gm/hzSwKjYhXGQFYQ+gGP99OjXakzrAqZzp/Iq4gt+Z5902/JV9thd/isHQImJ0QyK8M
EKM579iPAfXGes2mbiNYHcvDmSPYmW1zlhOE++N1EKeea7j/msnKeyhlC+hGE4Xfn4TVvqgQexCT
rp/wS/MosY6WH1aKFQlFH2hEppA7KXUaQlvG+w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
XmWoAt4X8hrCJ5yTyug4ajJW5UhfkLNibzjihWzZ4Cr9hQSvWZoTc8rjGsLPbz6Le+/9iI5KxecS
eR0wiAO+G2IkwhZgVBeZdKoFnlnTVAyLjk9wMAFXNyJZM6b1NDbfXlPcUsC6JePvPlwwdWknkSsC
r3KvgkWAS+O3xvRmaNw=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hw3Y+rShKrXiUViyNU1/O2qv6TgheLHBnFMj1i9MUGrHYqh9pLfLYUgWR7S2vj4jv4S+Ks0BpP4p
dKEqVAFmTCfQNEUHaVcFPkOHgig6L4mhLY6HUUKJoRgiQepgLi/W3V+ZZPQSQFkB3CU4MsJzhXvR
yLcpDriZy8cnAHD87Zi5DrNGBzj3kigJeM0du6lCQbxtF5aEdoaNP+YTnIFtcqYhoYnswQlYt0sV
HKgFA8VzqzL5WYnpH7+1IKmFkJBHkyqHCa9wPK0qCKnxkuDj70YzPVqQ+cocdKU+/gNdpCOdZlci
F2HTxrgfrXndJru3TiDqu4UavqAe0MNuFp3t0w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XPVggoWL6aXz+MpODTOZhEUQDa0vfEnUDaYeEHXm2vGyqKJujN2c/FFAFBeBYdJATLsIsQ+BqoPc
pBbcFYXDBfOtFIW2dH6Y1OoD65KyJ/hAq8coa21kFgq4hFat5vzZ2iIfkCpTUr4vDZO7Xne8cZO9
WsHffoTCt5rS59wWm2b8I5R8Eh2TUbQg3RCyrcnD66cvcEnlXe1CNMQ4/loVJpA4IBinBf820Wjc
vw2fZbGI0jXC+ACSHOviH63Xwmn+aRV5Ppkup7IYoon/ieKapRQeASu3TTY37xSBXiInSdtMTzJ6
+4GfO4eSHVriCk/sWbuTBzfRzoSShrnHjzz5LA==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2020_08", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
L78XuiswVcgO2gtebzL7SA9BC/jJGAM0v6S9pzmyqL+QYzRneiYeGyDmsW33jEVVSTuNjTXkBLY7
yTOKQruatwe4V0OLi6174saSAmPgerSV1GyLP7KhmusLV/N61avC9TPam+tekhKeE0tds4EnJ3et
4JdLh+SE4Z4pcuqCjB5MFneIYKKWDx7siU6oesAQtoSJOesfMchX63MhOjOHFP/ch+1gHv3T45hg
IGF7V7TrdREVE4f9631tlVJ1o2Dypsmo/76Itz5WCGlTMjAnWXN8IXxKN+PZ3dyt1wjrZm2P/td+
xiGszFnSLrRvw/HferwtSmRx8q0fiHZ88roGTw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kDX5kq2QEe25429T6vQqBCFvV1McKTJRYfK99ymVNK2GGvGLXSzgwJHwB2fj9rM0wme3zYYY0vQR
x+9F4L7KLlOVY6qY3LB59uDzyXBI3mMZaS905HXHJkdZHWtQWpfHhl27LqL+8FSluaD6F+KFfYOV
CwIOVuCIp/XjxFXpNBik7YiPt4kHOlDA97IXNLnYUn/g1csGqeNWce4UTne50ggWvLYGbTFGmTjT
N67TpUiGRVRCSv8Tax72GWFIMFZk3Tlp68ZUSQEybZMWX1U9XdMdtxfvNGhf8mi5jQJ2SupSzKu4
T/+53IN9T8aLePAiGBKKG1ZBj4y1ZyYA7XYvjw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 18576)
`pragma protect data_block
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
`pragma protect end_protected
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
