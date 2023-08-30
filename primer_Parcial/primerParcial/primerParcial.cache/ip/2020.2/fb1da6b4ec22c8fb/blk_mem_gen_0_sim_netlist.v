// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Aug 30 11:23:03 2023
// Host        : LAPTOP-6510M7RD running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_4,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_4,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_4 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 20192)
`pragma protect data_block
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
bPnhi+VaE7SVz5gzH18=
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
