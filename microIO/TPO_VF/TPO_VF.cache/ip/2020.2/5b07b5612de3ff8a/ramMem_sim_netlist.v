// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Oct 26 06:55:45 2023
// Host        : LAPTOP-6510M7RD running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ ramMem_sim_netlist.v
// Design      : ramMem
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010iclg400-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "ramMem,blk_mem_gen_v8_4_4,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_4,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_4 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 18672)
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
