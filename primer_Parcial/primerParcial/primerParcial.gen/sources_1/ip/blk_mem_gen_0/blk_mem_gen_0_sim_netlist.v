// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Aug 30 11:23:03 2023
// Host        : LAPTOP-6510M7RD running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Vivado_Proyectos/primerParcial/primerParcial.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_4,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_4,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [1:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [7:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [7:0]douta;

  wire [1:0]addra;
  wire clka;
  wire [7:0]dina;
  wire [7:0]douta;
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
  wire [7:0]NLW_U0_doutb_UNCONNECTED;
  wire [1:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [7:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "2" *) 
  (* C_ADDRB_WIDTH = "2" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "F" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.54005 mW" *) 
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
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "4" *) 
  (* C_READ_DEPTH_B = "4" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "8" *) 
  (* C_READ_WIDTH_B = "8" *) 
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
  (* C_WRITE_DEPTH_A = "4" *) 
  (* C_WRITE_DEPTH_B = "4" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "8" *) 
  (* C_WRITE_WIDTH_B = "8" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_4 U0
       (.addra(addra),
        .addrb({1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[7:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[1:0]),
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
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[1:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[7:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20176)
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
