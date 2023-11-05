// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Oct 26 11:33:38 2023
// Host        : LAPTOP-6510M7RD running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ pcMem_sim_netlist.v
// Design      : pcMem
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010iclg400-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "pcMem,blk_mem_gen_v8_4_4,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_4,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clka,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;

  wire [9:0]addra;
  wire clka;
  wire [31:0]douta;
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
  wire [31:0]NLW_U0_doutb_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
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
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "1" *) 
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.490899 mW" *) 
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
  (* C_INIT_FILE = "pcMem.mem" *) 
  (* C_INIT_FILE_NAME = "pcMem.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_4 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[31:0]),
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
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(1'b0),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 27136)
`pragma protect data_block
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
Rn8eMg==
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
