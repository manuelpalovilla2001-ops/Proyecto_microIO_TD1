// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Oct 26 11:33:39 2023
// Host        : LAPTOP-6510M7RD running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/Vivado_Proyectos/TPO_VF/TPO_VF.gen/sources_1/ip/pcMem/pcMem_sim_netlist.v
// Design      : pcMem
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010iclg400-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "pcMem,blk_mem_gen_v8_4_4,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_4,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module pcMem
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
  pcMem_blk_mem_gen_v8_4_4 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 27024)
`pragma protect data_block
yNZOrSpDwegg931oWPCPt20k6BvRwOhXal9PGxrq5FnchXAtnSN5kAyZO72g7bLK+qX/9Jy6Tecp
0jvzI6b5TPERXjxv4W2H2GtOmDTdE0PoHvvc+31u4OmLIVMQQNOSPSssduwDrTGQiLR9TG9+iMyF
DjDqSdpfC8qJLMV2O4ICaCzcAnkwoiOO4Y4HOyNKQrMK74W8QgyVrWxh9TdvSlT0TkUFD6fJbEPh
74DCg9yqtTbjzD7yr5SbdtY9zEHw82sAeHvCycuvPt8KmZ1gn507uGwtc7BwKvJTNe5zCa0JA/Hi
q+Bj8ewpqyJ+3JqqL4DENitZemG4ifKGDaGJLhZ0vmq52tQL/z8UQGYv3eCbcgKOoKaPZAp8YYPY
BHI/teOtpfhB+6+to4LDjlFCbmxhBbgT0N4EmP6HeWLUUP2SPEyyeSlQslOT/iE6ZGBsnIjM7Mgm
RE4OJwV6ZuiGqnlRAmy54vWFc6GGd5yEmjl9Bh1BR+8c11MYaFJn/C7JYvFvb1w23i3t2EMClrd0
Q3Zc+dkzNvPz/xH4txiBx+ujDLA2X/9sN1q5tLsWN5FJ/Mqc5g/5zpTezTboC2lf6Fn07MeNKakG
0o/+h1NQchwED4zC8FgSGGMf9ifMc6qKtfoKa5K2tfvEiGvqoQP1rT4WeQUNtABvZYortKZaTYAo
Zy3czUUAbbOEDLQrwhPiY08wj2NjbfcZ58yMJYE4LYqYLa7nsZ5FFGJODdYohIRi8rUr/88LUOCt
uRN8JBhVzs9EMo7KdRpsNkzP6ji4puXONxgDV55yvs4HkxvXcI4NmF3bMu3s2IqitnE09Dahpyu3
BlJFVh6Z4fc721aA2sLkvxVM3ng1HWfDBesCNpCcU+XNyEFz4GWJpMfDGW37TDb0o/kBEIW59tpu
drAR+aJuBhnrr3+Sg50VWgDggjDADUdNtxPyK11wdCUu+SmzZxmgXYCBu9GqtmqT/jZVe+CGbW3j
Z0Ziv0oczjNyhvelohimKLudB2xZAWKNPiMrW3LaEMNLpX4wkyLyRyBEhzdadUDovPh/yOJhvOOn
o75AONhINIOjhgRdpyWVvJGTyl4SKjm5ny/FLwj79ju+UyJSnis/R+bHoeecctpjkr909hMg94Tm
juzihk6fUrztszhSASGsZ75g36rBL0sbDU926lKXuEqOJDcAAXhNvM3ufq1nIo16zA3jXsZeeVVL
GB+aLTPT+f87odFYlO/9U5bAS9+hPP+LpA68Occ50q4Gjm/pWM+L8t5Lcgp0bgEWBP1ebeFGppSW
QIasaQC44q5h9qyZprceU1m3qIrL/i5SgAprPiyAMjsSURh5YtugCXa4/zDeW0fH3o3ugh4YcMVv
1RnIPuHVGEA4a0KkMfLmwE9b+AWxBqQWhczjUjrMhQ3SiQAc/4DQKtjOzMFEgNs2X7jd5RuP43rm
3SZOcdiTEnb71biHvXuEpSocRhyaCm/Bi2oapP0eixejjH6FViviUxH+jALPqReDlJbHE8RRcaSs
/pC56gewYb/au3wHLTZkF+FAMRFlPQ3qQWR+DAD135KLYkhaFhqoeu+y/rkFXchLwnRaY5hjXBxv
BmCoXshOSmI/Q7qGtZzU6xOSxz2+NBKgck0HvPkleIbL8IPi+UmEX1vwgXBfrbMqD6dv6NA92i3f
rZFK8PkJOYu6mLQwplNnwF6LI6V/Pf7/y/7eCpK76Besre7CCUUqJiZaKT3Ncbwl94I/MSUbd8yN
JWEXKJ24Gc2t5W8DWYmTlJ12CbwG4tR5Btb1jba2/9+IbU/ofzUmBKhacDqgmwboDqXrGfl2pgAu
VYhL9Oe5eIHh+JUbk/TM8bcs/3Av9vUAPvXkn6QS1tXYqUJwoVIxtcFnppEm7x8V3Tg7co07HzJD
4leIPDDl91vT6HQ/reHYlkI4Iad5wNsa+jBa1uDRTK+IoofEz9Aetz39oa/AEOIz8vUVayuHuHeA
G2I1eeRslKI7Q4JUsd2zjBQrnragyKhUrcCPdC+6UAwUvz75VvQPyKbKXpW22k9qKs9qUYhbz+ud
9M1T2YNTblL4IVVZaoma4WETSqP+6WRiywm3gJobnvDLO72eA2dbw++2dGHKaXIMrrKS+dHdxrWf
AZ2jabKbhzwHVSUgAIpbDtV9J20TQNt4Yx++Pr+kQcDsAKlR2KuYEVRMWvXCA0XNWJFRGORZgpev
BDvDQU5fXFMHd1Bp1gAXzM4jJFUK/C8hw3F+FSLLpMTxwHI4syswoFHtUHlCJ4ltVKn0opOjzpA5
jxC6l34ZQ0MNkCUkPppm0d2WxSQ1tfOC6F9KmfMAGYDSKnoXLgCp8F/UwbzRDiaUQm/k7C7I2FOa
mDYcEGZ+vbWse/mFxIc201QM0CVv1TW2GoWtd5gFxT0iunntoy4IQYnU60Wvu/q7srXxaU7/vetK
qbfpMgRPZWNbwyGU2NLjZKjscnE8LyzsOVxElX1e6cfhQuh2Q0cRLCn8AscjKugiezFV7G6Z66nX
4qB4dk4z3QjJedXNGJS3EKxUPE5JVmwEJZzfaG7G91wQjWSURSIINg0u8baZpyIiMMGlhVkwIK9Z
sRJMsB0DqWzd16AbKV9GHxB0+NOCbNmVE2NY4dIqZn3VmetfrrDsbx0MHoENvbWh4mPqLNzNwD7F
VHMEMnQrM7EG03Ph5mq2tPJ8uVcOW9PVBRhLDGYSYf24PWcLMs67lOtm8I6BsohELC45s7Y+iyPD
YDKzcQc/JnniiK+mcKWC6YWXeZlcyEjj2gVh2MdZttsl7eEmsDSAsP9mDc+rw5jzSAri9ye49HgL
E0BK4nbkn75HUVw0K9/zl1Jre2ArWLegschfAMDM5/uwX187q/x+Flyo+vf7FBao0B4KJZ0ovZVH
GSd5ef9uUuQBsD28G0FNYlu6QRb6KqEwBmOx8ojikf4yBsD5uwyKl3E6gDJuMmfSpfje+Clqt1lU
SYoiis60HOXFHwkhsFmC+aaTmwQSDngYCUgifFcp1NQ8p1PRTKkZmc6RWVKslNmYAqatkWWhwu1f
Ugru16/agHCJhw+uRuJ8Es9NvihpDCG4WBGXcwq534T35pzAycLFUYB3MybQPQw9WuGsb8zixTo4
m2qFNtMxOxKASvrBHJbfubi2ctvGTo5HIbUcJNje1ftXSF02p2W5u/Oy84eQRfpfYICUzWmuC9kP
1qW2IiOzyiin43MwnX+JDN9hpzheWLwwFA1V7cDtUooGa5fc396/Ot+ISuHKRonrO4TuUBf+bxSs
qCqRNpmYtSCccXYWvT2dsB2CqWA0vuhTM/O+7J/0zK4aHhCRfAIXjwxvLDnZ2yvdFsClr6oAYpTn
P9Un6+VzHsS2WvAo7Yz14bAL4qn32p4UI0JReiwunkEMLNED+0C15O6ax1LCrn1I08VoTO5rzfyB
D7AADyQ3BQfkG+KUOLr+FGz5+jLXRF3Jb7j+zxj7HIzusGKkl9beGgAXo5uAagoFnh8p+6Dc4W2l
uIxxzoeBcZ5APLzld7AA64bYY/bOWGoA/Y5jx4MsjVib71HnQO8LqPIiljjq+ymGMg6BADrYAEE4
E/aTIeeDwkvBkB2o62NgrCjC5wYx1MqTwYjKcIRNNsJv/pUrAeo3j3/+J58Hw0dTKo1i1Lmcyt0y
K1hfqaL6GSDoCk4xaS09MOtHTvD2F1ii4oFz/JYOnteAkIdSs3PUWH4/DzYTMiw1McAjSJJ0p5Ci
u7Ec1vNMuofv03KhWCbeScxWkh+N3trEEnakD9eX/2BNzZGvYeTf1HnbFL5xx9/UaIZs+gczEcaM
BG5/uk+ga/EhtnX0H22+dzYohCiqKm7b1kuC4XRi7/g+X0qO5Ug+BGJYNvq5x+D8Q36WQ2h+A/CN
29DLAQdG+3rqb3Rw14n80vLTwO1FDRiKyiIH7NpOHzz6NqKxoU9SDIt6wLyFEKzyFRXKQQeywPXC
PauaMFgNvab8e42AIKJXE2/E8Q9CqXNTRLvYxqwNprlK9LoO59gck8I6r7nMlidSF01Ts33u2BeU
xUZbibUqEphB2mzj62KMq7XhFl3xbAzAUpW1CJ/eB0ONnQWijZTMh4hYQi3nI1aqFyl7LM4IHxTm
NwTriDaZefOOhnGDwxCS5PGcvqKg1S0thK22k6VFgvm38uH5jQyP4q1cAp4rgRDZ90x7qCPvDido
rrHJUCD6Nqp6Q5cH37afoskIw33si45UOWHEKzBcsWYN66/5g6inUwq3T93EjqDuDDornth38jQC
oBeVm9+D0/sXJFjKnRYUwj8rYt6aRp31gKpnwOAezESl5yO6ciiOYXqrzhHM+uw6rRayvyJN6hLW
GVRX5rlx5lBxfgqADRFoWSourFRi/UD6IgKUVpcRs+YNtBpslkZYiIF+emAbLKxChS22RjjrziUh
CHaiORg5ZM4+1LEpKOxFwHH4l2jDqLfflpiK12Dfl3x9vj/y+ns0y8R0SNh8GJUVTUfCZJ248Mek
RzlpMv1WV41DpfG1aqhgAaWZAwYKFhihtxz7dcWSJeSeYIqoH7lrRHrJ9wBc6swqushKGJF9iL5o
GWCh5e/euSa1w4nEmzk+k9UqHSVEtTS7vOoWVxt5YFwoN1CIZQvEMDyrUTtJn2u170bzjqS/DNBZ
0X4Lv4T1eLLSJn9zoBHaflACEsnO6WaaH4niuE2m/Kg9VXpKYtANaRecYBUr/OCXNmOA8+ZJMply
t7IzdAnpSovq7a9U3IdpNBx0gCqgEcFS1j+/08omZ2IeRx7INMaejalAsIWn+Bu4AECXiD6dTs7J
93rqp/1GzcAyBSyuwZL4Lu1oFzkyURfk1dKDozcj67Vcytd6TA8dH4lrTBay/8mJ5x1+KJQWwm+X
zgpF19k8SFuhgN5bt3GHMwU5XLODZ7CQzwYiRAEj0gUm4F1Eh3/MnLLLldKQwcXpY/nohZdSE+1z
cZ7VOG8aQii2u2rjP8hBlOhlIpzbEKo0GT8pxadliKV7MMIcLtDdUjHXAekjCCHURGMRnAFt6voF
+rlBl2Rj0W3qG5RGKrrg0ipWXFZIosOOq60/RfArVf+4rXzjZr7CI9NYuyXG7ChgTN+keovpCqYS
hy76JzMiD2CWQfZOS3RCrgXsWIPYQnsxfXVxHgT12fm4spGEXpEKMV7ydAwOdtlvSt/ncRH1+BPa
+XZ1sUFCIOzl6FXRp1uZMAGI8PwV80U+vJ3S097tHf+FNYcSb9A9Kc/ZcI/vRzN3HQpg7oR4X7Jv
Iob6pKBZiKDWs9JfUK7kcUucGTWEKk/z/3dUq/EUhgeV+01ID74iHIiANVdqH2W4l5eZpYLdBS1o
tfH4zTQpXeHrZxkVkOd3Ndppfd3bk5+m+vnIi4kJE5tzOmmW60uJHeMDbN92evakPRoGpFQpyoaK
P98q9GD230Q8/KM46j2nnX5rmI/EXzzgV7DFhnKSPBMBdi7ZZDku8ge06TqjpdrnIEKnFI1Avy+E
DX6Pt2ejwFLbOPu2VCznLJNOGwDLn4/Whw7S8a3E7PvJkKBuHK5ftmCm9R0xL6p6jrgvtLUQJyla
NomDreaWYeK6xJ7Rayv2UEnu2KzUdsyPjT3AKwfEIkIyyg6om1nBZqkzBELwoNvf9Hl4+HzhVI08
IM0+EOaQxHdCBiWkCzLflSFrDXvJ/fyN0sqmSuSznoW9r+E9fvqOE/L/1emHNxHZKsZZMB+ZZoEw
u7S0LFcBcqil15uNFiSAdgTYpTtkfLxIL2urGLlLpRkpMVQnzhyvtr8krgKTQ1K+vrvhDYjgCg1G
yEsxhR4UBN+pIawY3xvixbbASiCA8BdpHUwO8HHQgMo3sFhkZsOKFBewofbtpInLYWe6z0rkFfWT
pSO+vBVIgH4ZulNlXEFdnILTpYEpv3BSI3ayyEf68qKjpqOudC6UwNdK6bUABy5309OBeLujW6dD
tP8534aqGqweWbX+Mc2WJ8dlG4ijEVTnpy6so5TavYIKyErceg022dU8KpeJUKPxZYH40Xginhmg
oG2aejzVgg71nQJdJx8/2modLstXvFckzQmsLRL/IyCaadsUNhbmV7Q4Wk7rY0rA/Dr/QqASyFjd
p+cHRrNGXud+6VWiQooVXVewvG2AyIN6JuLSW0c4JEipNC3m2Hrz3e0SRo7EYMp348SZDT2meNm1
fXzI9Vy/fc/IFgDjz/732cXMHGpurtJ5jLi+8pyEVGufttT41KhnH+ie49B4UCeoIevMqYkgiuDf
8UMZW8Dr+wC3YnYLuQf0zjO4GfQRRpk9MTO8/PE09f4aRdwxLcUfpfqBLqxpUjWj/oPylMZ7xE3U
B5g+fTUDEI+qCFE87T6+uJQwBRcsG+Wy+0biNAFpgIhjLCy1L6JaesO684zCaz+wBgdEr22S+ct5
yfaGhslNPsOxDrkqBbztvlOLb8GaNNvWyZY/eTTZZb3Yzx8yd/1d6S1ivmTeiwEd5iNx6h6vgnn4
dKfWTpKroR6XPYi4idcbgmMPFM52evEGAMK70lvkn+arNYqZSPY650n6u+7sP7MgF4+akuuigFxz
9udX2/2fIPRaboM+xv4fp6ZDB7B5XoINIjg0I9eP/cLn2pkM/Hdx4BrcnB7R6h1X3Tub3D/voj0E
zq6PMZCPBM+By0KfZBsp9C6dndsTGppuGGdmNOXRkBMFV8EcfKD5WcvmM3DsGxyavAse5uF8pwvw
HgE4qx5ztP9Bpi/fN9H5q/yz+PsE5pCNmJHo/NItcS6v2w1Q5X6B6F3xvg33Nfd9l5HWPtakNu4F
ZdHzPEty9wMtG2UjLA4tI9mk2GvpaXZXJNQwHjcDEtP7TGMIi8CEapYNyDIW15ujv5PyreK0Htqm
i8TaueVzFrAZUVXszYBof5vE58u5gmVh63NF83RYOxsg/j0DEL49WuwTRkfpygWwb2DN95mx5h6H
5K0mFkIe9ptDVdRkcFSrxTTVsidDu74F5EAXs42o4f6IEp7mwPRZgF6J21M2XaizjLnVwUqq4bao
ybNMnG8+uPxxeScHhGI4cv7noTzc7JHn40jJQ7L6LId41zCFj6ZRagjUvlxlaZ/O65pdpIy9d4a6
VrFtp1x7IbZ5OH2pqvX9rzKia18AyZqtxuQIFTktpv9aG5MCZLs+H9UQlT1clSGqKzzp1UOtq29H
h6nPUcEDmcoWs1iCdTINb4j6Klh4Vv0jK/3JEzKQZMkrS+dXCse1vm2jJPXAfCXQG1Bq/Yo+Un6I
GxiKRqIkdjlmzq1otM9PZPlFslBM7CJCLVYpDxMH6ifv30w7CJn/PAYU/eSaOJdDxKaBETJz9Ij7
nrAYlf1F9t/pGeYu3Q9hMgfkGyrZ8GnvnwIH8ELcX0XnWnZ2uVo4KPSDrCRbtP01dbk9OMONyD0r
P+i75gn/YeYvs6cEQNazpNMJFhiGivzjp5l4aV3YqASgmsyjDGF4ydH4HO1Q6cMZcOA2BHETrd1+
pAooNEt9c1aqVTa9yKY+vANDDXt3DUqE1LL0a+WPgD/CGjfPjbiJzLkm1UXzQPAD3IDtdZX/KSb+
7lgzx6rCKyxIl1RbWwzfNulF97zsQo2bYPJTBLWNvdaiabtD8ak1/Si14gLswDUqINfTtNpEGFc2
Op4ZlJ0ZoaUCjcFOg4bnjTTjHCyC005Aq23zOcvDAlhDmQ12jgfeUZgYCOkUBbg0W0/qMbQdeUQe
Ta0vOru5YtxAxd8YilxxZldHRqXLNqTrfvalqJl8oamJ7u15vsdN5Jrv9X4Ui/UJrLvf3pcNq93J
bPQ9tIwi4BJ2TrF0N244XmYhFEyv7RfXZsOrhYaqFi9Hi9gw/6qCadTb/aiwK5lPZWVVnPwGWaFC
+brsbFTLGf3GnUxlFEQzSCjLjKNOckI1q42qwW33cvdHNbXgUM1/gKRamImQ3mSYV5ZlbCkQMo9a
IZCKhI7gpAtBgABhYay5pLY5/VBtl9NaF4DBmudOqZ67xQ0VaATtqtNTN+2CKUdj/JynO+oIpfu8
3vUoWzWhw2Kmgg99czQE+bve+S1lEabJRzzKy2kLiBHbs2jbxbwtc5vRfMiB8/3Z1hA9UVrXHw09
TisIhwA3si6WFpN24ApPV2tqGSMEPzTuUXhpmo9DVfLyUbG00uV/yVBp8cvzxxaX/8seMIcHBJ49
TSpIUS2ZGlNEnUyDUb9lXWknUipaITgLM5OTN2chP3CE+f+ZasqLm8d7EDAVSMIAMEbQCd4xzalb
UeR4uJ6bCb6xAh3rn7EfZm7HJDR0rJnbi0AVe3ET5/CQcw0VBMNQJwJPe5lceh0t16kNXxM/uTj2
cfbi6qzj3Z+yyzrKaNljBoEMnScfXIXjIAUq1tAPRLyX0oK6ocagV2opvihpDaH8NNGcgJ8s6R5/
zQXwPP6GnJ8SImOktCg7vqufFmFLN1XZncC0NDOCzo0rq4+5eSULXZvqjX5MUCWE5alDBeqZ5WvL
Gx2UxDBuvtYP2VRyBjukO9+vPCbmHJ/wKY4VxlidVwesrhAPz+0B9+DkUGWY4HAHbqhqa+XLSroE
lkfX6qgATJw9v4nYnBfSu/O6FPxs5HiMHh9w/g91waXKTWGXeQSZ+7O2jn1Hev4rswv7g5kYlZoD
5VGOnP1CsNIEUQmBZesK1ZhB6MwNxLyvDgKkPO+HxGQs+qckMYqwsHHzJvpBEcGOWJuckW2ozPOr
F7ztOzUygvOfbd4tOOZns1rQr/7jnRzJMi+yHkQt5BXq35rAPRZQ45mi0i/cUvkNvnYJgglcxXvC
qLzku3nXEeTYlVbNOH6lFsLSh2GzW0tH5jt81GZShJQk0QuDPPHxX7GLJf36ei0PZ1NSlIpefhZO
c5F0L74CG78sXdxHWNlEuhGOAvfkWoVPBl3Ctlsef9wnllElF7qhHqgApyIfzziP2hI0xPSgQCtj
+NAcssg413jk9kBfbQUJkS4XEah1NfccvSiqdxgWDUCC6j6kVi/d2QcI5EZKyGEhWs2tMm1PfB5p
bwSo4diMnehRKMiqQvuSdbVgpK40GUznixokRDieD8y480gBgj+Sx8Wf8swJ8UojhyeFaQDBtL/R
4O2YSlro3/2WJjq91Qk9ogDteDWbHYWeidWgvt7GyROsIPORwKDq0MMGT0QZIiSUFeFu+uQBJTyv
OzeipZYJTnYpoXiILkKku80jCDtFdeFwUiYvqStYLcDw73LevSep0IMxKS3jZFERiGtfRTwt4tmA
/POTrD8SPeoqleWsT+IbW1VdiIahaWVFyfhJ4MkHjGN1KV9IwHneAVz+O03c6K5IZxNGiU71AbS6
EnN95fa/WZ2q4x4TMhfkuYjq8JgiGRnqtaPxTszjAlkjvbNiPHAiU+ObTNgIdY98DHrZFERayzmo
cDoKW64J4aSlJbanMwkyJHMBVhxT+zs+SFz7OxwQdZ5EhbYSKp3HBc875BEnOzNB57xpK3cZQnFH
HXEH+UHOD+3G6LmOY2+c7rCxL53SkG6LfCWcQUuwiyqFCH0ybheHoeQtCFEXEUiKpX1Yzl/knnb2
/eSTp8k+m9ivCZGEzisJkbimGc/bRlMH+Gj9LxCDIIW4oLbpqHIov+RnBqsxE3qNbfjsYTlx0GYY
MebZ96F3FC0gCgl1yRyd/a9MDz/yxX/baMR4ax0gSDpwFKWuf45P/r6a31nRD7Z5m09jz3KA8klx
Uz/hn3HyBD5f9L3KrB1J0eD+WTEla71Xlf5QrlGLHEjyeCUcIKdlM3EBhI5ZrrRwrrjot+VBQnb6
0DIDGku37+tKgmiZbLdpeEDthIPE9esEqxGaKYsN47h4AoXNakTwwaCxwrjqhfIcIGvu7vTkN30L
RkqW4xS2DCDRSL37XGSPTt2jZgoljwvlHtZz0JoDxUNH/h+RsPA/ARt/bw7hjLcaZ34z3/uGL/WU
dILB8w2D7xer0XJKXjuGWOeFpIT1KJGw+CqEkdUpepyzKC8Jchj98n51KJYFuistGZSDUy/zRg3G
XUtUctJFvqd7L872VYgY3G1c5cHV431AleZaX8Ny4fBEvynSHVhS8AGc8czwVxvyyXKiOURaKqd+
wpJ/qf20mHYAJJk9xYsJWY+B61EeYsZd90FbwyYK0dKAToEM/cRcfKLwv7wuTV9FI9g+ithoI+sf
U/I4zgEWWyJcBu1PN7xMZAEehxQ/8PqhH08hgEwMCeacwjOs7fzudGHQrR2dgUBfBqYK0m16P892
sZTe8hyFJEJyZFISBVdnx7vc0CjM+pHPUTiIwB035SxquYPGv+p3rCKfjbtGUZuyLRH7FkXKK/e1
2++GwVF9yD2QRDMzL67x/RkdSDuKtA9twyCFdOCVSr8NwR6hRhJO1CviYpV2/lIVW8175mb3eg9B
IAtyuoq0Z04eDMrNcHDo5vzrQcC7Tn3T7ijL2mcS9x3zjMzlw8cHxo8+x41H6zaXFZRBptuvzNdi
auXxFkPybD1wv5cZHyrCCNXqkurE+0JwU/vQ0G20QetVBf+bHAcYYBz5OiL4G71tnTYYdwmDM2qs
113qDJ4KmG8MSr0m+WN/2K1MNvWxs+bXGpepjXbzQ8U/fV2r/yQWWYxub4u0yha6MA2pyiCHyUfz
JoDTFIis2L24U25mg1HpxEvdCh2tvHQpaFg3hkh+pqhdF6HBGfiySPqF+B4+TXgZzqZsbCCWHc2b
XkWZtI/mKzt/SZCfaMHte1GLBBwGnHPgMFak96UYM5gwIv0aSgzM4TQH8AhDRXHuq8Nxke9A+aqL
57G5UPq6SHSSBeSjoUKYGQPP3isY/fd7FnIODusDn4Wnr1wZ37KPKDZET06hmXVxggC6PFuJFmAo
vRA372CCAFHqPqyJn1C3XBOD8LvkgNv0/+rF6bkhfmoEK+0vDUYuDzHXMollMg2+A6QWa86iEp4W
FS5fYV53VaImpIoqZkPkAbE5cg+2HVT16l/3H9KQeNO4nmGazW9RKc4qq4c7BpA3d894+yyx8Fk+
2AWs3+eB1phkjhGuWuKhY08HVhJhoN8I0DaL2M7gRGtlWO+Y1vLK4eQwZPH0jAo2HddAmkBzXleq
XO8WzgTiE1+EeLq9iJryL5tG2qBWkPT+BfbtkSZlAJt0ggqxQm6OQs3EVQGcWlxHZBBFFPk2J/it
jzWZk7jN8koYNJhWoToTJp4S7I6kqVkwf3Q6orrSg+bOBzDp3kYJ3ODl1u4h4/k+XKbARYeUHTGe
ah6W5+tH7H3rbF6mZceZJd2j26yPcEhQENf52qiyST2AlW5Lo8313sT6+qLjIcbusFBy5hAOGNGb
GnqXWZ0tRgjFtLp6v38wnAaDe5uJFdIEwHCwz8YLRlG/8psdeklYCReLOmjrXv9Oo+w8yoOkh96A
2VoXST4dCE+7BtReVTuLTxnhWgpRpYBIllQSu4pAiQUpNhg3YJXQKFKiy4VoGuUcnb308c+byPbz
jso8cY9x4xkykWwedAZIKLn4Ti19O+Xln59MJwTIYv/q9WmMha2G3HPx5B0i+8Z3EqvApi/V3GuW
7e3MsZsWCckalVg/rahN52ud0aY14fvI8LkB7fd+OUY3KV1ofV7mPwSagSZgydkSg6L2sNdEOsnn
4AsblrrV8iuP7XfHGYJ2xF2XjAhXP4QK0NCvga28QrWX7lFYpdErRhsAjZGwtQeFJnpAOzVAdzWD
kI8CmmsqcYqfWhAc1gqCQrzcOrRJEMrE8Zxp2gEShIka0HDK3q4AxYhlJxZQOxY2tOYd3/PPRMPz
u2RpOOsIV3pGJTMJmW6Ua5dzwlQmQaG6WtdBXwlGGfyRoaqudUyhsshbjUBzXU1MU4cGCag8Vhmh
3qH2u70m40BHwgg6PvQjnqfZoLobaoYyp68G4v0URrn6KHY971PhE/XfWxTsXbcuvS4Srnprr8JL
60nUQP+agBlGHL5hBcrVLHY8/UzEmoTDLVO4xEo7SU4pkTEHQdm1ZDCuNuUA7za0uFGYV84cblbY
QWcr+VgMoOjZuV18601UsK/ZabD1UJ7V/4/1yRCtMNZbVbnnhpv40yQdXat6tMp5mEXe7ISlV47E
Db1cykB3+Ey/rsmf0uetK/O/nTGZVkVVsxGVI+x0DwhD+tpKgM3s3fd2K2HJK3RH9SQ0Gn9P9jxK
6LSUBa11uR2L0VYMsUHuFuZb0J9NgQ/bnWusXHOQSVUvMKgq2YYkp09a5I93VzyJzjV4nMKKLlAp
7vT5bPyCY9smR8uNXQnti0gY2WnixGVc4Ww6dAU8PZqvHNrYqONXosJTRzqg95B5nChp9BD3haC2
GZT8Du4VRCAafPQLhNNSc/0W2HKiMRIQaw93yMP1psZ3XV+eIGyGrUFi109TQitvc2CUy/JwubaW
o+CRE3jG0YDhGg/Ohc0+QQcaoV98aPBazN6SezqaeLFLQpzuSBGLgzowFmjrIuajSwKCOPx7A9V4
l1CyNUNehMCc6FpKYWzKopiQW7JmwA7uvjkogPuvrLHqrXdLpywx5jDJSylr3KcGbx2urz4QWStq
g8/1C+ePMaGfzGbugLmTy1o9P2hCgC0iiyNYpweTRUPAHFklnjMRdnllNml9PUmZskb1Ui+oclrE
I0xUueFF82EottZCPM1rG5M76mpDWVgub/PNW5eF+NtmQjV/vWcFM0wwK108uxIkOK0jJoglLM9A
kaw9fWpzILEKinV9GOIWZ0iAtWxkvgLrNWEEa3pSv9FJLW9Dudf4O6jCDfyFhXvnSYvjmqiS03G2
yRK9KIR3gxxWZkQ2rqqM9mmvu7A8Whgc9EJxDoLIcVNooufsfh5jgRnw408TOYrvzc6ZCjbbasZc
YUHkm8RK/vaQjhG6QqOMrSjynmVB6mc1ZloaR9BspqHcs56MB75jZ4GhdxSBPFh4XGQvGLSdXzun
CIVhciLPQnGez8OVKZNlmDkUbE/aZmhUSB34HFOyODkuioqvlZ5K19BWCIHETD0RGycse8lVNEcU
iSbYLaG3B8qcnInFWeZLNapctJtN2F4+lHHOn4NjV594390lzXlZHV8UHKlmauE2qG4tJX4xccVQ
KxAKxJSEk0OqbfdbQXohlrR7GUhonyu/XFKwcDGp01dPDJNRGWx/oXhKbmx2wKmJbCF512VxDJ7g
s6/i10z+Cpz3hsE/qo7DqeFrLRxDzGfum2P95iWawRkbPGkUBBr1q7UAQGv/tP1iqynbTLRvjrgZ
SBfQHlAwBL7FabqpYCRBhjR6EJezMPZFAxFd18ZjGHWlMrWzkjo6swQUkUQAJu5JSsYbqnpYliHK
sz9If2t/PSvfgTkKlNdzg6juu0iJWLKudo9are0S8EgidDujT4F3N9A5BJQ12k1EXt94bXVNSuYf
jrcFgNn8WRevQ0Ft9tkJdSvad+pk0wE/B1IYEjlwNnsqlqgdc2ujbwV8aTvvKhDd8BA/JAm5lAIm
AX2TJULpi4KTI9YxpJnWSPTv4WFMS7LY+3sqoY2DLH9ocynnLPDxnvY5/1oWiqnzzgWjKVVjNDht
KzEygPq0GFqzFndyXT4tzxyQ/r/K9PsG0TenR2aU6rKml2FEfMJxl+/dVvJs/C02HnasAAfQk4Zk
tWV31JWEXegqLgWsOD7U+rJb72opuLSf/nutHIH28rXh1zHow0TR2fPYe1YaIOuPvu6XN3eDo9XW
75Fz8WRNh4L6WhmoCCB1WFA3SCKDBgurFgUp0PG86Lj2ZtpVLfj7/lnHVe9Pkoqi5Zh8/394rsti
nnXuVLJmz7Y7oMdpLz/TqES1SrS/TErZuwZ7MCR4UrX3IJSGGKJLta3cGj6/WHE6tBOdzH0eQGBu
s6dkpEpXX8TfPjf3QrQs2kU6r0v6WPq9kbJZNa55R9wCKQcEYTfAme04MFlwHOKaBwJr4IOBTh/2
Zi3/bnLnbcZBVjkOUsJ5tUocUPtkhuUEz11awphfggYN2f+hfB8Th8Pjvahve/Y6fqiFVIpCdwgJ
vPwvf6r/MF6c06O5ZLbzr+0wv1aYzJ10SACVS4NbNmr23PCcXk/jNEUMQOURlRrSsn4kcu+i9rZe
L140BWATLqM+a+hUHvtrRnnXP2jkFvgMbGSbCNaf0WZ/XCp1v86E7qwC8kMZ2v25Ps2Iisw8GF65
u/daJ02Y8OTz/FE8hILz1J7MmV0ywlUWhRYl7sqGenAH2s3AOn5SRpUYfJgCLcPeoumQTg4ydfl6
0ckelvtRcunSsrBpODMT2+7n7BDS4OND9g4eCa1Yybz0tY1IHKGn3AmOpwonwDloJ46vLxdwjdcp
Sl7OjKcRR21V0WSRIiELnGorctJ4ZY5mTTJXFRUXkq1T4LRSYiJJO8ki8NND5oFpaWLsKNlCtPsV
CR3Wl64Uq3kyIzfHR7hVJpXMdpVrTjhqJWNgOids3borKJk+0NGEjr6b2SgvO/iUnfOvCgqb0WPl
O0CNcFFS+4RP5AdwQWT+bUeHwpSy50xZAiwyYx4//2yKwdoIzENjGtlnZF0mz36bEQUmXiln+xOX
jUFNvEw88v4Kx1Biri6IHqCj7Dfl7MdcVHp3o8QSaGbBGnheqoZj4Suu3LtXeQSuy6YUz4/8fkgN
XD/P/kZe35ewQ5nmMF38ztDRRwX8bvELFWjadnZjWa4qA3wU/vcWqTnww3NOd0kcB00Ax95HIXW0
y9/C32RkHor8y9ui9rBUfNeI9L1kvdaZXP62NTs/BdqgMM+FlYUEXOr63HOVvWI7awXzF1fRBN7u
xe/eMU9B1DhX7YOcWymGMJy3oN81xWskj4/uSKtPzgbpX8ZXU7bQ396cNUOGP8VI0X3wPmMDrQox
rP1W76D9oKl+39abSrQwXvjlkHXgzGY0huZT7QtsXLozSE2thfzNQXdyYL8qcusLtQEXhLYhvuKd
PFNN8q8u4gGIIJe9Yz06Vbcj1tw1VxQjzANwDBsqRlRsTpE0ie8tKDCqTkrD/rq3yrmUR9DGD9Zb
2A5vuuJVZ72vrmYGHz/D2sH5mONiLcSu8fJ5cho0pxY5S3bvBadYjJx9OP0NxOZSZtGUeS/Ha+4c
UtnO5OA5M8ihItCgCvGKKVyo/PSNOM7XfmNNWNBlP+iMNIxbs6jWwVFtOn3i4g3Wxz/FmLwfg6iV
VmXCF6RTVaEUsTt5iJDX5f8R5ofcJJ3v+E3Z0AuJX/ws4EjjAsBHIKdwgM1tzD6i6agk6W5EjXFd
I29K1+QHkBrgIgUwcbYaySAXaFIuHGG9Qnj86qFjDpsXM2Bn1OcGPCgsxPQOQSKmpRGzJf2+YeUl
43v/tvnvKzQegr7f9UwLAgur8y5Ise8ospIB8tBULMHSTCWMa+M1HndYnEYZEcgOSxTCpJavSI6P
sfkJo+uElTsnpaPjcNT/+FqmacFy90TTPnd+RNz4lMleXJyE9QqQ2spVtooQobrXKaiCDIn5gnfu
rzOu1/XeOmQjZsHjP+KpEl8VfJiKGphhavKlUX7tlCECTkMf3YbxDv90i3BxX2GaP9fr4yXwYkn0
wNWaePecxidnlBG4Pqpmfb2dG0H+JKQqA0q1Uonf0GnYiWJ6+Bnl1FFOBZytxSeFS2MeUN7Oc3/M
DlTJfs05i2aL6i5LGvWBu2gr2sXJ3rMu81wAA/S74MlC1j5gJtN/iiT8L3X0uqaM2c20+Lyl9785
cYiaFuP94neB+AG+B/BHEiLsvY0RP7LQeEb6miWaVgpS8dd7pZH8QWO9ydaeSPfm+Wn8odRylQpF
2+p8PqNgVQb0Xg1w37ZXtKp9vYaERrRxiXD4z+qDXvigt0ugQRxM+DZRXfG9XhshbiZ7shuMxgeW
Puxnpz1uBEqcwBM3I17eNcKLVMlGYdq/pr3gNHH0WmaBe1tgLgTPoAS66hILOC/O5xbjHAAtzXqL
7J3jDquzYXbszkl0b8bBI0fpwPQlWIH7uH/naz2goPlj+kglZrJPqdTTvHduqkUDQ3+lFq/tK/Bq
a+HWBFemH/gEhORKnI3flc5lngKaiSwqvWEr/o0j84yHpkkDwuhJ/qRGKtsQKM60iRem9j+8YyPg
WcDeTi7Tld3SP5OQonnzzIOtdhkT2Uor1qk0s/loBQ1qXkEkFT4HP/Eykr6mHsPANsAGnkAVNMwj
0SlPDrFPrMk09tQy7pCeWbUCXZpJ+vk4ZJwJqWGpmCh+fOhRCKtvJqSAPuhPXRfkGqzrF8jgFBj7
bhNMtLGaWgX05ZNWqL3mwmugga71PaStW7uNNmOivDru5yeiHGOjUdCWjnAxi8RauOURk3NdqRu2
Kq20AqMcXjt7jW55cg1AnAkYQBoLVItnU016exYEAvUdWXX4+h4qBJuLiJqv11tuElS9rXDxl/c2
4/FA5YxMSOyryz0MZV7m7pycx5oL/wm0yRUe3VKclkV/mjC/ft7GwDGsyGhQGPJzlsR00DQyQM2k
F/n4zs0wKJZPccERMzazI2yrl5kmdCpLxagY66xjEmvuBHDx7KneTbYMEoj87fkcZQVMB6yBxv4m
bQUYWAdbOtwWHLzvX7+SApIqz8q30V9xYDXBia5mNCssumzB4xG+Y5IDrz288oru/aLME5eG/18o
HWP/2WI/Rbt3wE1Kc5Hg0AbvPJDgQ5dQU+cVOwC5C41ZQjlOc+doIe+9OVUnwqpTmGiAQDpWAKGU
fR7GTAdn39SWSTWpH5errVN6ofrqwnsLwpEiy4hgHrXp2rc8Dxy/QLELQvtboEZ8KYw6KBzj5gAU
kUbJvatV6ObUdkgp7lEsdSWKnSPECT12YFQwuvrb4Bqm3qMmra1Mo7Av4YnaoKOL1YI588NMqYTT
e0KJkfsGPvuymcMTtBYXW9L62Hd2td4kO0tjo88bRzvpmU/FPvVjkPFSTw+QD7IJp/NssN+IoXbR
EgJMYQJ6wLvVMI2/Flf45jTjkx9mDlnIYmjeUjs8+Myp6UXp3JaL5PdONWhcbnHd9lJ56h7aC4xy
iYeLBKo1evhlc70Ip6cdv6CQj+kNIVausRuDfQgyk2yhE8ob19eyQ/AU8z8UC9syh1487t4olJAH
SPhtAOI5O1ljd4jRQpSpyOdBx21smDWGgTp6Lfcp4BrbJnLzDfh+CY7eKRA6gO/Hu4JJmfNeWbdi
iteueQl7KCsUGL5eO+JoIpxJWYE/dMK+Z7EzUKi/J/DUeltbZLflTYhGYWKPyMNAzIv1ZsMm5KQs
Dxgqt55OrCOLm9YBaUrwHyyim8i7VltYkQsn5rLU78+xBZFHlaosEmtidXbZ7TZcG/sFAyomE6FL
75mdJW5e5x8CmZcMTJEV3szt5worv38MuYk2Gr9tprWd8SEUVx6cPqVP0G3rCqKenF706E4+EHyX
LaQ5jEdoMsmADLDiQVszybPszlImL6/R8pOiTlofdr1is4ypP/NCoRgtw72hH4R4fL6BAOLro35G
e6squwDl3MRC9yuG/1GUcl0KhADcuTg249XDcx52zQd2NQK0/44pq+AhFwQbbJ0e+dx+bQC1SfrK
k2GbcXKG9XXuAFZMCeE4WDyq7T/wNiQUr+zL7t7Vt4KwnNFOHFC+7ZWIxppOkKdq0VXF+fbbzLaN
kiMDOzjVpiewdQAbMpkNnh9/CD0dvXQCeo0rg9TTiR4fBdjAE50FeNpFDrNSP4NsFqNjIdwJ2Kb0
f2BIjGoge3NjCdaLjXIIocs5aQm0ZxQf9mPh8hOBt7MTEJdctNIthf6+Hdeorpeu+0bMKuxxNX9B
MbY1ijnIWBCsyIMaNpTrNvbn2Y5tBRNJZ7WkaUdTAG5JWp0fvmEVebqWvyNoZYKNdt3Qsfh50aJQ
qvcyFVFJKAItFY5h0UugOANS/9HypwaoOxk5vxZbLyXuAASn1vynCwL32xkpKFYdKt8fphqccwMT
NoFLehInQVZpx+IXVgceNsWSrpQHUSqy5dbjq1ZObQyoXXj1q6GDq+1u/LsioGXCDQ9Y1/uZy+cz
r7Ys+r3bHrBtWwm/1a6TBxfETh2nS6Vpz7+e1BFXytMGPE39UfV7ISRIcYmgdSWC/NeJ1a6CrO8K
k3njUD65atPnOdKoMWMYf0vKm8Kj2LzSK20/z0iv3TXFBs0UvmnQEqHf/Yi66TxKwlxI5XIdLO9l
1m8lFvQyyYs8MopDJXh6E4LWktoaVVA3RKQ62DaZmBddNCRG18YsizxjNUEfKamZNNnSuWBoDfyT
uWaAeSkLiJQNewBD046yVGLNxl3QA/kcscGqZAXS6xQcICXv8XqhXIazL1Xi2IkoFtkbRxj0x6t9
Td89Oy3bStwMDJC9fAJYyjw5B/koAY4pTplFPmIh35uFpKD9j5UFVGCqDE/6tMsb/KboMA4v08is
tgTNNHPrhQdiyuPxXuEzy6N0y/7hDaVAR0+SeCH7Qqez+r5WHTeKL8Zo9/9oTrul0yzDC67KaTfT
0j72H9fnvzoXlJ4w4R+UZ/WCotWIR4QCU6fX6S69Rppp1GZLOADDGuQWKgkn9AKwC/Krrolq4Ik7
zWuE9vsliHp2IdLUyIFtB2/ZVuBphqyK9P4fQyvJwixr5kV0Ih1OtcUw/evGXSa5butLbBGr+95v
dALLscpffrTbm/cMzi/002YGAAbjBXFBbtCkxBep7oteOOw5jGUFCJsBp7yxyKhfhn9gzVzWzGKE
rLv21ujj4sN6WIOmWm+PZfMKsLLoGLHygIOefdHWRMoLJbXxCusAyjJZptKJgo5Sl9fAMtgYGgpy
D0wSMOmVdAM6vf2RRC8H7UESox6f/RLi04jubmL6Yz9ohI+PiN+MeNbzt44vTVpykClA1L+85FUG
MFMC7D+gONBSMeVjT8XMxmlrWX5q7QRFRjAlw2mOooWcEiKLWJupk18fCM+PUiGbNexBlTrLHskC
TqQ59vCiV3a9/5JCG7x03oZhzk748CTyoStkTYl7Ru0iuy/CNJvgDNuQTG5Mgb0ZRbJ4DGCWcbff
HtBmzEQc2ESh6XJWeCUEYDaLd8tBoicH3Rtxc44oehFS5z4SG6zhZ7DNvpfRMThxEzYu6rsJtzWT
x++nMoqmP+jrrSCZqmFQVtNdADhDJB2DxLPvrrzzvOMhvrDf7+rLPygxBvpGVbSdxr9K4U/nBVxd
ZllaBC3anZ20abw8LfSxoBZO5xMN1d126JUYxVRtqsFdsZRqe4lADzBudfgLTWw28S4qfZzfgccp
ygjvvCJZsUHCEd4464tNU3MsTCMy8562qxQIGd9ZUDE8N3rlrgJKsJRPfudwyv6Dxot+iPU+cA+j
mjOjyQBG6ioI+RzL8v7vzO6j922IB/Vm05TdnW802cEQ38oR2bKnMg6FDAWEu6qRi9QLBGquGiny
TZhYACY4pxj41n1+goYqnttpYOxN3wd6C6StuA0QBF8VpEzQt/804BdFkP3EHSbEJaNE+pNZdXmo
UPY+UFwHoeF+Y3jUnzIINeM94mLZTZkCVLKEQbhsWETZ+1Vo4gRg1zUSxpNTuOvH7Gv6rDKDwtE4
wOmxzv2yjq/Z9ICyeJYCidAIlA11zeqNxSV2OXJI2NL07XjxGEWQ9XzTM0C/q1r9Vqzfv2YtmHL6
fNEzkW1DDegWmS8G/Jf0H6zLygoJycZ5burj95IU9VAVR+0H2JiZSphvlK4YdawM1NH225Urki0C
J6IJMHUg5JiDVF+1Rxb+p0uPqXx9m0pHUnsYtqBqMwUgoTyOV5VDvqJAl8P2hyLNDSB/zoBm4pYK
NjpQ9xSdvK80yhexHNmPE8iHGStiwf9aWq+GyWbXIzV/vJRko2qKJLE9HmduGqbGESngadJZGJWa
NRnHxhVr2cBpjq6JiuxH1yOntJcBMUDGniLxyFOfPAEwOv4U2ZDmZEbAOZ5q79vAJaVZNFsgUME4
lBKMsHXp+HEysAJB+bLPdF91plzrpXDqzacT+cIDflu3fkhS/J1t6UGKVtqft4KvhXlWNz644Egt
bbhvipkeMoKpuUGsCVTjo5d42yuK6EZ2OFEJXO/B1Tg2x72YBVYLgC/qwlU1loJe4F1iyhQwbdp7
J9Ef2eUry1a9PjdYprHSWuscX+j1A/oXRo44WuTBDNckBiNSEYaFljHaa0MKSGL4jdvtkxf0e1hT
MI5q8vRmSmCL3TutVFeFworfyBUuDVNeDwZS/TMbC2/vii4y0GmsX3SKeKr6awyFxRhKWvD/uD2b
41vMlRq/caZ+K5+haCoG5ezyFqLWcGeEOqLPEUGHvu9yqRRza+xmUGyb4MVlYm/2xf1LPUJ5hL47
vEek2Smpo2tmCoNmroqwjDjoU6SXo8hFzNqNz+L4fjRwJc65g/MdkXAGntlyWbWvZQX/lSuAoL3c
KMSY/lHoSeEDjZ9s7Daokuh5NhphAU2UeGnexufXpFhyYuSU4nwS17ofF5jh6+XwVSi2TZCdZCXK
klN63g52ARVK7BH+dGghOCDmMXnZ2M4b6bFurldxq8GFw5tcu54DDTip0Oue7y5W/4novmiZrf+3
HlrKPiyRTrqUHC1v6rF79kD1Of2A4MJ7ldGzYX6rHTHYa8z6EkTyBQ62oK36AKRRSrvSviRebqKD
jauW3K29tCnjbrubJMnBYW2vacZstWN71m8yUp5KH/ul94sLRqXZM9NHH4xrON5Yc2VpJ+/0dFuw
qll5xUH2Soqhi24GvVHPqV0bzJU67BGC2x0/qQIG3QigTaqSTnqX0583zyJt1Mif0+Gh/xnGlaLh
wkIkIUnYjpyr9Mjy1K0YCaVbU/9eTCYW+Sph9RLpUxp+b6Mt6Dx8H/TMff9Ql4AY2MhaNHRoFKtH
wCQlA9pM1bIBAtseRTpzCCVb7+umVOWtdXieRLyJ6KWpuwqKqURSQmA5ZaY9aqiSyGjDFaDTbPhQ
nKN5UuiyPHAJqAtxvZdbxMAwT/YcJWASmK48Ie2fY69nleB5YhtYay60mQj94Sb0ku6zjXasjD9q
BMRCNCMFPrtb1PoM59Kl6pgP4a5yc7sUp2ZkpFcdQKJ1VNwB6w1+QGgo1bj8r4A107EamshkqQ91
MaUF16E+4xks8AdUrj5kl4I9C/+1l36hV201XWOYiwkU/76AiBvj+6QsE1sv5e3GhjXDj5KLjbr6
Nijcj9q55K2ca33pBAwoYiDjUOKevE9ep0HStcRzTVCB+LCaASFB5+gCKeFI6CkBCZYM3wvOV33B
uOCWzXXDj6SeHXUTAtu6qPDdiRZeAC6G3FP/0R2g8tFAS5cThnkhv+3H/WmkeYoqm4yMHUZ/XCMG
T/qGQwN4KGk0q4IgExOgwPpuOJd1Z/8hxkWGJ+OCFgG3X9GhpfdjVd6DnR4qkCfZpVg+2Y/Hm6tB
DkksRZJ6uTB40cr+QyuhE3k2j05Z84gofG9Zi2wlBDfGN4Xl4OvJnbky8xM74wRGukaKgQKC+mP2
EWIgzJQx/qUp4jaZrAQhkZ58ecG3c/boBr4YMgWn858qf0yRmvI8ZdHaAwethj582CGZW9QHHe2N
AoID+BEg34IT4/YR08mbhy1PC0LklIIlc6KfxXckC8f3BDoVpZ0NaxrCPhYhzHY/V3DnIQ0E+She
16ODqOlSXfk9auDM9ZPmn7lnslR2GD7aHhNo4Qap+ndoIY3gkZ+WNgf0djufRunOd5EEdo0oDify
kjKpyGRUq9vRRcpORC/OxsQvU138cgrFAt3vYQ7ZEje+Ct4k/oy80/FPHh1Ll1enApEHpsPuz2DK
cdcfBXqQXwOpH4IXmL7cl7KcrPhS+ZxCSG4tHzvHmyLzImMAr34bK5MdP3qFPWwZCe5Fq9kryLSh
G/TY6BDHiERPDjzXa5COWys4abP8KVwthgV4lwfclR16RDOmo4UEtWfGCAzzgfSeLtYeFG0Lstob
tbHL8WXBiR+1N+BrVemEwkaUK3Q/c8+ByhaI5WyRgtaBBqpKKTrruV3wdi3rJnkRPcfhn8FcRaqY
nQbzJKZqlFcqs0SYjsanN+dFo80ufW2hd+tZTYlPo6SHBxlBF6kkEVdSmc6AVc5411jq8WNoenHO
n6D+dASAIVOESqPSNRpUZJKMbiDv+jKiedNhGfiCiMFu2NRrx4FoKXKdD+jN2SO573hl2jgxqK6U
TcqoPm3ssTWwYpZ1eJhsRY37alAa2g7CuG75eeZSO/84Vp++4NEeeJTwpmGhRGmN/3lw6vdKs4Ca
UEmuXU9ydJxhRDRBZ5x++kPt7/f4/vsgQapfkWk8zfZuV5tVKPtzGchfuU8giMoTy+/Z3QnMptI3
QF4REbpgIdFopF7ynqX1+FWds+k0aH2n/ziI/nT9Fr+kSuh/qaSE2qcpQwQO+lBZ9puuQ60MpAqc
u2gXPj/+UOTNCZmH7y+L5Z5j1es9zHtUYWHsnGiSxCp7q9jcKl6l6/a0O4H8CL7HsMGV0v3hGEKo
kh9VhLJ6/1/0NfZbUis+qjDVHkoE6+86J+0kUGoE9PBUkmW9V/3jIVR63ErQ/t4GNiyTYSxgxonK
p8VTq4LXo3b3r135+siGu9u9ytBkMu8GWFPy8cXDhmH7L9s8kBK7gNPLCQshuaasoiQSPx4j1fe9
C8VR0eP/UtoLTzY0GpMBE00rlpmyK6NO9iwxV9xTCycGqoBi212jXgUI852mUfQ7Kg7o/6hUBqey
Vs4bO7YTCFZ2CxxQk7MgGzUAxbAJdj7QoGNeWaq43Ul1v3+aFRjrygDQL91PbD1V5nhOiSFGYyB0
m7PuGwl2Vfg90xjEH5qNMRMbMzBZpjPeBU7qzFftVybEfVxdOONEJ0rcM53RnfNXeHoP428EDL+6
4YHx/LfgBxEywEqQvktB1o+yZ53beHv1LcU/cBgCQZayxHFujckLf+SEz1PrFbvfkYX3dEndhN3U
iJBRfhUtPS2vZX/zHYekfNL7rtmQuIlOUxDAjCyQJf22pzBQLo386DHM/v0RQflbPby+O9OyRyU1
7FX3tpc5BetfVGZOqRO9n3y/0f/CCmfGd8SG+zMoIoFUGmnd0dhI6Y5ga19miFTW/PQ45H6+hux8
IdY3IzKT1OHM2dJrfAG/AJp8J0rR27m3xPXlrDevKpXXrtohX7M0yP6Aic8Jxg7D3HoD/HpP+y1U
yKCOxFG7GTqP7vTSIge5nzYRut7+GsIw3y7py0ipAkTsGMTy1NeP+dIrfhUIo/urSJJHuj5ov7Os
H5iw/pIgQPceGUyytO5pcv9ejf7SuJZDgK8Pg7ODibrMnHXHB/rD/SPvMk9vw9yWvjDA0rhCk2qq
mx8MgTzk4zY8tAZAlphQqpl1hEutMpiVQy1rfmSHXWC37pkKz42D/e78U9XFkKbC8BQ6tyT8DNsx
5KGBWoJx+fo7g1Z6aSH0NWHM5VFhvvjf86CsN0g9qSUJshI1OEalqUNaPLAP6NGjfMStNp7LA6R7
3Lq+BnATFaJ2u0hxpOUXkGBefN7Zw2oIZKHQhoqU7vAhmF9EyxNOFEmjoQ3cUixx8xy7Ij5zKeJB
JsPMqFBJ6gDxXjSez5b7c0oMaWgSOE8LZ5dQk7nagwY05dNkSmxgRKO3cQA7KE6z2ZU/ROnqGT46
xo9asXOgjJJzckFO0szQOQ3/BNF11j1iPO1gTPh3nqQz+28YeCIX8Hc3Z3sOzNsAg9+yBe7mO2hF
6N+RxYspWGuIjPduAy2C1LnLI6TAophQ/QNiFfVFuQByEafoIKkxi9erReSNhjGSNcqwmyBcuIQp
wEv4Lu+E/0Ut6d++ZpKZvVc+qhqBCdEWEp+fZuOj8CL9k3xFvo3pdwc4BsJebiNg0blK113CMmSx
S/1NKKJEHjblZHR/992KoARyMGiS+lEUtPT6hqHtM/q3UzklgceXWT1naQ3c0xBur+vwgq5q9sCC
yUFigei8irNdPn6Ubaninz0vzezbLFuqcySpa6W2/Wi+PSjLAoJ/zjoyBbBcPmTaXTPDgaVNwBE9
+4a8vV2E426NPzF558vbGJpyPrAq+Jywiy/TfNajEyONDTjr6Je5MIexQHAob5hi+wr8/OkewxmI
czH42a+Lqkwb7PqexvZqot6xz8pHnNkO98Wwi25zWKWX5lZcXiwBVWMHlh1Z9EaqwDtW9fuWUswa
KcBBZdHwOtpqugIo5BlBjet7PZRS8ZT9G29eYwc5oTVCW8c0SMI9g2rVGRvhugSMkaO4Q8eFioWU
jX2KA+D+6K8aNNWRC+X4+KJDSlPb02FbkQezpR9c+IBStmd+rE2O5s0nlhjMc3FzjhfEgnGyDj03
1//OmN+y9migsl15E4gKfm/Guc/Lt4tBFCCe/EjV3Caa4iWZld8xLLBr8uB68CXY4T75UFg31F5r
lDSRcgb2WevUvszhlaczfM24OeiXXglmWjVMIS+mwgkmjQWE0xpdoGkiCs11YNDO+24idQp6jANP
SGjUZCZozRZNqEmIee1ryzXx5HKNq4erqL+llh+zAIaMaY6csB7Lbz8YFPl4U+jUKMX53fMoveZR
YrK7XLRLVNivSY3mst6yp584XcytKoldUS4lkd7gnL5iXNqctwYSB4TbbL0U86ZhqphGw4QccgmY
W8cTLnlsKLzccsgEw77CwgVBZ/IaJJOyjiWJskMkD5aVlrJdlz8ppkEPm7LpuxIYUjQuqJnGFl4Y
mtXyAKHD2/iou3vGsgk5ND8NNFaLFkqHRl21W/bT5JmlAN8MZNZQS9aMBYGfYW7jzrDP6C5zkOQf
Hxsn9R9OSTBxlGl0usGqpdI/Jy5ixUxqDL3yWgjh245Jcc+m07PRhzGKzgd//+EWH2Rc6pJ5/1Sm
qUMgKOijvU0x8P6ULm1koaugAItdnMBdm4v9DVWEVuERZSF/OGeaIjpmS31CgDsjVrv4xCqB0Nih
Ah4SnTqDyassm94bZ2Ap6NO2ieITGhDnkjs5rAzUBcSRzVwyG4mSIdbbxMgc4G0NSfS9J8hJch1V
5mPcaB0AOMt5+Ssxw/sAnEqxlij6RtChibsauReO8dLdYEJB3Kkih0Z2n1AQO8Am1uqoCpLl6+pe
yNEA5aMZv/UbrgSXaUhEf/85nDR+g8WzzCi20e6Rmwc51r581+ULgjMESnog3KtOobDen2jDfsmH
/T1/MfNFD7SiJ57l6fhe5hDnifP65Ff7ap2j9pfrg0QsySYhEu4jt1bF86FNwtYWd6iOri4K56xa
6siwGjtEgWMeWLHAMXLx5EI0PzBzHjcGERsKIT5ADjvnFejcvrdwYAd4pmVdOrg52ABs/0hhUja3
41RM7rlCp1G94OB1Zu3aLYkH2o1xyFcurXgObu9l/ECEaLzj+fhQTZVtCm1oM0vxsm3R4xiyKBnY
OjyS9ZzgyOQQOKaezA6NCzWlqAFyqal6YsUpyd+Su72KXe2SyhraJPBHau4cU2pm2Gd0vpQ2GEsy
EkIWN2QmMd3q75TmVifLLO5X39ERmMvxZpeOYbqHs8JwEIt3QiM4EiwJGAk6nORMku0JPkCxsF6E
fpLuVwgiOeItbiy4m/IEpPNO5Cgxg/G9AtVO1/Jg4sMg/JwYyKdXiRnwhL6J+gvZ0ItZr3fQ6mJK
KnJqyrT+jmbiwAT6ErgYlUHkN96kO5x3eAO45ubBUdgkB2RZEdlx6cwM53RtSZChAr3YMGE6XLhk
D1V9zmPKNOI+NNAl9ShqDz/70F6E29yYvlw7rfVo9FTrwi/FBI1waI4aoJ0fTmcnoqTZxdcGvP+O
Z+9JrWhQzks7V2wQxWHFWUmqxItdHvtS7/in91Otg9rnbcQdYhKqwiAAPmvoW/QFGc8t/hAGzBZV
SYAdAZkB2cglY1iLUpyiD9xTdsrgwDRU1lPePjwcJmPEEqErHmXsvqoUlFVCJyfW342AeX7NbZBM
uCfRFVdRwQ7Ar/NnfQEuY9toIIxKuCmyUg2NG9lYsMlRltbx1DsHOge6zYF/QTpCa+n0W5qkXcJu
UYoYm35O8iSUao4iGX/U0hSG2CbDqRJeFQ1Jxz5UU09wc5PvwT3mtCdsLJu2Y+dH98eQhU53vcFc
MgKgFbmyxb7pZlunX2SHyBoufxylqtg8lGvxs+UrEN0o/VZFW7lsxV0MimNmQC+bTevzuWJUv4Yd
haMWPsgAepxDEM68vxS4HvXlpDHzS/lXnFsVFZrtkNH6ErE6F4OXLJhhaBixXW+RE0tWgWzvF+/4
3wZa/x/DwujFc5lvzOGZKP+u9bmFZhudvC69FY7TETSLwm5TlMVvCa0ehbcUZiRQ4mrTyBtNcSND
fq//8rw2dtqEG86L16btSAAlhzHif9IOBwCw+oXBMthdteRfwi+UqAyza/uVNyI9ojbZ/nkf7iZP
RrtS8gKGb8F6XteR+4JCsqX+L4qdvWsKAMFW3dUcqRNAFrcv5P9Q2TSNQRjNp115Q4f1EGbxDOgU
SbhagCvDDA430/BwNcE83eX3GVtc8YZUs2Q9Z1hXKXVrTPEK8MI+rz7mhoKbMYvspEQmZXcdGpMK
T36dF/UM3i4LB3a1iVJ/YrjWYmXWK1tEO1kIeGfl0q9E+YDJn4xWvFnRxmi1cgCiffAotlfqqOxD
33TPMos06GYB5QsOFq+S8SaRDZK1aZLxlDYmYnim4oH+wqblWzyaxkWtUc5L3vjqIg3In8oZwCRb
wgjsD4uLLbWde/ST69LMO3j6x2ueXmYsc3ZyCZOuVD37+qyeyqqlrO2+wkgdHq+pIxbslVvvpEzp
9qi3Fgl6oHJkHuuMakgUg4Pe8PnhljU+HbCQ9utJgfMEuQVt75u6rwbiEx0c8w2Qs+4N9UQxxOXI
K+cZkIeBts83u+Fbq26WVCTy6LyXCFPsftzf5zfmKIc3+SGG5oBGq8oAZ+50V0MMmsVxqar4iAFZ
nyi9YF+7phJoeQbIcEs+Swwh4a4jEzLtVU5Ohc/r8OO+3pZWCUTxDPKkOOhYKdyN+dNTvEhe2STq
Fd5UknsPVjHj2bxYqRR468FtJzvEUOrDPzd44iEg+69/I+AMYWIMS3EaWyvJZvi55SXnetne0zL2
N+0tyd6aq7HGDH4kpJOjpaf2cRuWC7JeT4kOFmig1KMxZYDFBFM1FfX1UHpmOIfku1dodu6Et/GC
3aWQJSms7Voy6voS51CcZIXMMrWcT+T7zik8zqJQbGdWFfjJpM0yFPzach7RxFeduUTKdKnODrsa
Tc/jNnXVu5DLXA3FKSa0dnASsg+iwMmb/YhzOAx4G95wLVqtpR70xdezxmS3szJIx4UnQthecCwJ
dJrVbFz2zPVKeAzOycWojlX4CalY6MYy0NceLGfjSP8UlYzhxAww7WT6BUNyfx6o2X7Z1bQXpB8s
U3A2jFQvE3r2saowhBp7hsHR4wMGExdX15DdbXYVl7lbqZzF/Ydzk066FCfTl9Ap9pqpKyHvKj0m
N5FdtHALWKUsVM8q8TM40Ara7SzxRs59im3ganl72U99GluxXMz2HTMKQwMYC3UWxKCMpyDuO7Uy
n/u8CBQ1hFYNlxOYjjlUPNlaJghZzil3Py/pf0G2UsfrYMeKs+QpL06PM/b0Z1Hn3tk4FI0r0/gv
4JjyZmW1y/T2VWC09i5t/rnuZz+Pl77BOFC8v5Wsw4A7/Qp+lBpJIy9yZ4+uxGhFpcZf6x7ukXXO
xg+pciX/CH254bZfcO4kLUdqJl8l6nRs5mwOyNxX3y410NwdW3+B7Cxw93IsFJr2dJdvN8dAlVj5
7iJ/Iar+3PVKCLIeT5YEmoK08vmz2l0YOGX2ke9wWO0UFXLSEXEzsE7lAyngoi5VD1Ha4DG/NPAr
Q736gORQ2XnxGdVEGWxLbnYo2vUbH9Prw+tqrQh9RGziVUoSaTZbgfY6E7c+osKZsuASTIE1ZIsp
YDgtWAMS4XY1rJZW4vGgD60GneVxwQZ7eyi7NbiwjxEKkQxjTc/iwT5U3QYEaWXPnSnmoXXCwJN9
BFBZ3/nfC35l851FR1zgeJy50vluD2pk2az51rVDoL9BvA854ssUFlKiM4e0kWcd1F32xOL3JYAV
Vh/JYB/DjSNKNQuBwwTTtMNSzKw2DOM+aNw+y5gntu5FEBxnFe3CrQbAG+xjNAVZDyOR6092Bg4p
LAFcxfvzflL4LxF83/dn/3imLP9BGVoAMmN603yk22HEoI0NfJ58iQWQAya3GQ2bVAV1CxZdh6LR
O3J10HS/cfHnz5qiww6Xs1DJ0WM2LBxySXnRqL173dSpSO0cO/jz1ae9G3qYqXPiTTgg5kAcOTTI
8+9npZv87Bndf59EqVtnHyndVBFlWwgF1JxSHNIifhSgBt2DHvSgwOBjoqco4R6Kfw8YkzbKL/9C
jDJEwVZmepfnONN2MH7SiR8RTvbKobB8r9907crZgFxa74tBUg87jVVHCpbr5+7ZBW/Pn9MZQQ2A
fvhmSZoLaS5MeUABP5HB6gGCLDjyBU13jG3KXz9N+k37JnIit3hPUMCf9uU1UYzdXPPV6x/zkjx/
Mcg1SbZhmUl4PI/VVTMO8XCi7SnBRwYTWLsxq8eTHOgeR0VUkLgXdU4iVWYDZroHiSWokueroHba
1Dycmy5eC85E1FYc1IAXrRuJ6VpJH8a+S/YNmZ0vfCcc/jkXTgaci01aTA8fRWz4WWd1GpbES7YI
JVbo/so9Jy1EISn/aSupVyoCqODKl2sYGGJiqOHPNnZA5YHOFAX9Lnbflixsi6lD1AN5thKtPJa6
7T8uo6/56rdjaxmYX75nkVWuESaDvI+kjSlmem3LPDibQRC/uFKb3AzZ2F0HtwjWubbgvlfw1LoG
gdH1TGLikymhjPI+8WOeDtzDXsBu6WomTKLtna1w/ms3/CXpDHo/b8k14N5otH5gb61iK1x1lrA1
xFs3KAKO6HaONvSFxXunLHk4qsWrG2z/TIUJEodI8GPGpf5av3NZ6FXPJ1pdUNugWTnh3N1MZ9Zb
rAofFrndwSwTz6y42EtSDOtlh8VflJJOc6/2YOe/p0sExmf8yy897tHCuGAlUNpea04iZKVzba4J
saS/7BOz0dSDXaMhCUQx22JAxaHaorHdBDfr1HHPBJnbFC/dLc5HalPW4BB2p8t2GDv2hUj43GAy
tPPei//ZK3R4QJaqHANmkiArksT38W0s/Gyjlub2Vs4ge1Ar2GlbEi5tNqv9JkTxj7wUUeNOxqGs
LYG8eCSX3mjFJUsbjEa4oUPyMfBHw3Oa6RQHwhFCqulJq7SeuYu81HmQ3qqozpU/qHroHtYmx3C2
Pg2y2BQn8/qsv42R0gOtYsG0hgFwAA9stimja8pIKJfY6zl1jmXyN30RQ78QV6NJXNDJ6DuzMohB
90550wesD6xo3+GkqKjeWXx5aNHfivjp+HDhb9bPT+31OLTW4zYp2vuqkeq0nquRMoje8qTr8FWN
4iZ1xWoAm7kYWyBG6BYMcmAy7jIyIQ817QnD+WFhUHI5FDi3ir2afELOXq8QZg5nH95Gm7rz9SDt
0soZ4RN0YHSM2FDAoWuqmrCnzHb7XfpY7m+fdT7INIF72x3a7A9DBmiN8WV3V8ftfY3lBj+JDmaX
1hGQRzjvlQHPOHfZL8PRCqLtJCId3ZbU/g2NYU0zF5ZNAaNDiqiELMgTK8+2oG3tFmmmGYNMS6V2
iGSRJjedLzetvOD40N6DyYGrfqMfcvdgCgTvK1t7Zapn/MpCdEoEgqj0Cg6IGSt2SI4L5fn+pN8u
kUMsUD/G1CZ0sYvPuVYRO1ZdHMNH4NfohphQU1M4mMIHkKZLw41KZtWorvhTyx5Flk5X8OCS/uRS
KOSszpR46OKyQxmRzD+jhUFanZr20qokRLxODlBPQSwRaSc35W26cp5A7D5/wteCqscsZDbMdK4i
I2zpWBJ5YZLrWJz+oPKQSBEsO9uoPM3WdW5FlWkOJuQrnCVcCxMODkh0y2pn3ExZ+q4iseeUKVfL
SHhlSZBbcKLduBRqlHHP0Mc7gmwR4Xc73LvrFVSXE9fs2rktbwTR9kj/jiQdrbUnp/WMf3b89OQl
DtoiWedgENOvyU8+pY5GpueLM1KD7Hlwwzi3tVrUm02tyCxq7Pm2ioLYTCxp8coCECJfHu1q+dgp
J9ZPuazAk8ClRil50OhC93KabfY8iGCkl/XLgS3tECWSrYQ9DgbrS6desOA9PZLCXRDPRg4S5Z2s
gEQBeJ7cbFJNJzsiOtcCbybAnKSDv3pvG1BV+EuRe4gpZt6BXZeXjB6n+rFANOzZAVixdrtQqk0m
d0l6jjzUkLrtgHtJMnNH2/E2imiL2+Kn6U0Ds/yp1QHEf1HliZwmweN5CzjZDbSHgW+eIkFcvryT
BaIcrCiPsyy0FemFXnICbtzhTG31c+nXVhNdIoRx90kNjpBoOWWAVaa84/0ANLENN75liNHL+pC9
l4/syx4HLTEnPWeaHG/7bgmEbO+5BnVWDFgPyuUhoXWc7lLQN4IYK3JfKxxUYqmDt7p3LWAJPZ9Q
NL/rCHSh0i10Mxvtzz40MNhMkcC1Uaasf25zkHmD8Yy960MSdILexkPq55xny9eo8imNKl0SjDku
AT7kIi6pXeL1sCSaqAb6rwQOteULWCuAofTHU2WQHZMBFrx66ekRqjv9v3YU0OxAVSVVFl5ZmR3S
2oKJPi1dsfgl3LYoOFzCg/5a6jf+/O3dBfT+R6aMOasDa0qV0VSJfqcCnajTmLy4mFE2+phsVW0k
sBueEQEn9H3zjBxqoPZ0ESWYcfoZGsW1ul9BGd3jgWBChqVIM9e0zZqlyW+wk2dtPsOgOaz48w4C
Sfiq6W7BKL1rduH159ZXFYrgo6h6K009q4JS3KBCoKql9pqkR4C6GSEiyxNGXZmS92cwFZVHXwhk
pCsStXwRDf4FBnoBVgT0xrkvZ7aW+VShN8UCa8muUlMToArdf6Imu/f38471L2M/ydrowumYyikU
3/wy7lavpVr7kLHxMO008iQzgzTYuPCFlViKFkuBn+AyMQVSbnemZlX2NSMty6Rj39N4nbyOz6u7
ZhpOxpd8c9Zgc0qGFPEIAZwtczZePgEPjps/NP4GgnjQBMzWZfNAclJXuQdAXZoCIoYGIF7h2KNz
37TCZWZ2MpjC0H3al2upYhsfXcNnnauDRM/HI5cCtdFWCiYoSydwqzQ0PJL7fCvi2gJ1XWJW7Eiz
XeLbjFnCQCFFk50XzmVJ/m7xfNhH0FAOX0MwYmhkS/thwzxap6tZEvzcEu/UleEqq5+c/YmZmqJN
iHQmPSVcGlyq3ylx5XKsg9AvOh3wxyWkGcDrTlg/oZrNQgOMjHF+MoeF56dHE1TuO2kLa3QD4W6j
zMI7qrhP9St4/zwIO4oVKIhTtmCbLH5WbNA7rQqVUlHFioEpLKRRP2BlBg4dJcOSjVP21lvjv2uc
RVaSiya02JJXuxKkKVyFN5lTIPMFIA5fbeb73QuGSMRG196wRnKlf+ebkcOq51lLrox9sfLgsesd
kQrbe07D/nDVRFVCHEkxU44rHrAL3k8Iyh4XN7T6IcqQJBIzjdv4Gw7uxjO+VdSmvAxyPYYpoAkp
2uJS/YjKAu4mY6utbPu/9ns7RObNW66egoSNlozupBkUUpYjAokqFE4jzsrHb2Qy9g7FJ6hGeSxf
ZHTUNqhGM1PEX0m0p2+wryAzeROCVi1TK+qlSz/9Nq9juTSaUOptpUTwQDdBE8nY8XvsN0PvvQ6W
xN8dJ7Ogl+zPvWRkVKdBPWnUerZpaPad0ccdjx89iAspg8xZfxIHhwyjA7vacAxdZX+WovfpctfW
nE/KJZwlB5qJe0xtLV+/Me2S399fXQya4DcQjZgVR/tT/tZVbKqA6qWR00LFR1vlxHmWbdPkAuGF
7hLvG0NJspAQZ/fwhw6Qw/nARN2CWpc9Oxw8+YoRBax1bxCnbFACGOKVDHD4768VUTIv/ffJtULH
0FXhjgOZ6a5lnziHv0YrNX6zYP4xHjQjy1l3za5bklqRkswVpMFNAMOEOy7a+TfzEING+/rgLOMN
nr6dESpFFWvx4BqJLrwTMFV0SPBWmv/d4J00J9ifUriH0cXURisOImB+384e/dutllADjR+49EE6
WSruKPv69agJqupw/oaSm7WJdyueqabxzQldbUhHv1vQRwp1EOJxvmFpeNCqzfG6RlVn+B1juitM
H0ZuUfBiLOJ0MZcSGiWGrT0DCJugvbz7nizaU47x7236e7EaPxBWdh1OeViN4BidADeu++LAvb4+
7cAPHluwDUe/5VrOAowH8yxpxNzMEDnPZTeajUCXDn4sGluOEhELXvHbtnU2zMT6djR73g8E5MdA
WxJO69bL3bYE8nTv/iTBf5PnpHBNRWrsd2kPZS4TWU87l5OfxYOoNgdqdAlEuYjKKSSDE5sIoFdh
Tk13Di72MRgOB3CUyeM+mEJ7IOP2LbvwnI2PBYMlvVgJfF5puBIZ6RiVTe45bHIsHe46JdkD95Z2
6jf05cKHAw1Gv8UjtiQJ+6gv9eAaazgLi7sotVKpg+bIigJ1OzXo0Tk4cln595QHrPoQ0WSLLHX5
bBDWiGLkTPF4ioISj7jSeBeMZz/ZQhb0ffJlRjt4EdGt+VMr0waV1s8T0Qd3e1uqbXm+FyLxDdWh
EspDov5dU/O2MWnYJkYvkLYdlnDOLgxxYhHqTNiOy6EMepvChlU0lMcJQbnkE5cKo6fxOaba53EN
6OOUQLiXC91XwJHr2zv1gjkSt0A9+R3W1bnsKwit6aJbcyRxAUON3CHegaqlw0dC4FA/24ih1eks
pB2TVoZagm+avZ0lW9BRgRQMXm502ncP5pqWU/I3EbjTWSbd+ciLsFY1KuP2ENY6Vq1TrFoGI363
5QlTiRKc8k+6GKuLttGuN76eEkqg0S67e01pEON/xbLmbBnUThsyQfn3hwnxCqdu6Z879er4iM5/
MQb8yXnmzE+sDPJ2jRVaQCtjFPXo2Fna4JFKIFeE5w/XMgTqYXRepCpImdu1f66lHf3fJtDHULsk
Y14Qrr/OgsiV7nsaW8y1Tw619bA5LcJ48Da4pSi+kbQkFgs89YOj174G2UBt5ikK21ve4GSclY6g
RnVn6mtrmZGgfqyIAByI9E41mUd7I8v9QUyiv9MNdgeS57uF2Zt8+iuEMkpvuu1ml5i8ngR4ZuDc
3KIpSw8UbO9cXr3ot8Y962Jk3+iqMJRzN94F8UUJZ7HLZA10TVdpl68w9nNELwTd/FbEJbr+7RJ3
bphkq21DFpPSYP5gVEn8hfWL3jlwrkGrYKq53Rr9y2h02Akl313ybSCVHfRwsejeAKKH9vujQCGl
8FoHHxUnBRL2EKb2hXeZ5r4pyNsvId/v8fWQ2F+6OZJIjDY1I25H/+DirseGWqcqqDglyronTjAS
qirs/k4BHwyATVqbLjFwvo1RCbr9hxktU7Doz3qtg3LTF0DdAM76DRk3FZO0WqBWrMob8u0jplIA
3U3xC6im1GzOuYYcHnud4pViS5ZrEMqA1ueou6KqBqupQs2QVK+mo0kI+oQLoC06z/LN+yRMhKsN
C+RAK14cu40kDBFQYBtU2PX7CCFFgT1kehgE1nee+SRHwg7eBGnhawa604XIlZOpSGn8kOFbT5on
yplzqXLQ3L2L0akbIWtkauPVbsy6CBCU8ERUaZWbrozprxCj7skHtjW9Kyd9lQhKHmONYzvxK7wS
Ts1Pzq/tCGwkWl0I9tO9M4/AuGM/i1qk3jh8CaDut2XPH24J0yJMgSqzr4E2imX+4rt317ktXPMN
9eKjHSv+ykIocSKlbE+wFlOE3UJFPX3cyoylZcZGcVgN/pujwWR52qZB+vOYCJIjyyhC5E8D7rqK
/esQQGylfzH2k3zTs0V3YhgSynoeVuys1bclvJeChmT1/pLN+a/NEFIlL9C2EB4iEz4DnS9p6kLP
wzlOvkmxmV8tGE7WZ/DRn+23XVIUpqCr0eoZ3NoVc66F39cijZ4VOfD6bfkcGS/u1h6LJ6BFuxB6
bbIJ+ZBc6kHW11kuHf3mCUhrlz0sBQ0AlcoQLVu+DAfZF2sVg/54FcXabh623fJvDUEsYUxj4Ah7
wMoQol47eDkCTb6oh29vvFCcscQ6kaoyIBxxg6UcXdfvEfCSr2CcOnWQvKh6NZGTDcXNTdU6W1g8
waPa4WHQrYS7CzgT0i1NcYG7LxuqDW+k+bYzSR1tI0C62RXdFQlvOxBpbop+ZikrEKBYL4b0QvFy
IUbY+62z+WGW/Z2fgFLvip5rtMkwpAdvDHEWMYdStzh+SmFQnOfz5K/FHrCCzGYZKoQiQ8DIbnh5
DXo305tq/v8UQ9DHsypJkRYOcEMNGmVC3hTeE9H3fqSyzUIRofX6suDjQsO2WYcK+PcjWNOPrhz9
K51mOWCV2RnfLcKmyEtsM1I0lTpknb1/Qcll58/DSyY8FiBc4LsAZgjuK7i2sv4AkfbLFZaqwnSR
PG0vIFQR+YvDkf3Ay0sekXlbeTEc8XJ8YCDaLHkgJzRWjfR4VCSc/Jagxu9gI3DJq0eXh1aEz5pW
Va3vQT35TsNUoTro4+mPK/R/5vQ5olUn0a691HZhyztuvWvORqKxoE/CDGXivCq95C3fDXEpOHum
dZiFLsBZugYT5MM5uDmI/DYgOWnehlw2stgtH6E/kCThYIvFzvXTX9LbH7GnBtwBLOd3Oq8jYN81
fS+oQZZWFA5TCGTv7/RPV7VM/YPMlYKFu5hKMuxa0hOYJR3QK7rOwX3lAdM+5MOTAKqTC7mWHtGd
XbepJp2WIDPs2VVilx4h9e7z332i3j3yynufsCQyRr+U9dq+2nKUELxYtvQuFDlNP8JuUfaszM+b
s+ocRvHg+IKgyPIG2DQMHuTRETqvbCsPDHkf2/l9BdxNWSnfqyEUvSotOhj1mVcp3nxA0d79FHgn
9iF4ITCrCpwy47RYtYhBQCEN8fpHBOQgozNKmB4J3OSMvcK47XyeII2CXvJkwpX5aS6w5nWXreFa
5idnGg3yqZTIU8n21UW5Zux2YlhGGR/IRAS9HszRXhaCBm2lMWa9AhRCd325IheShrbM883/4Iyz
rl6jzNj5NFm7P1hWfIJwDCdglySamktsfdRnlFQb24EOuuzo1H7dC4nm4s0SH/nt8HXHD8NbJagj
icsk+SA+PmDh31Ej9AOj7Kev7Dvn3np9POlRM4UWuB0BHQi0qUl5uvAJSogOOpYwnLMdHFAf9Mz2
zePb+COatpwSDewFlcrSfGlenHcsGj+9hzdpmk5yfpazmUI7JRbBnTyPNyn9Shmx4F/rF8Oq/pBq
L0G4JIC5GUqANNoawtstwCXSqsgH9MNN/jswZ0eosTJdg06/ODW3UuNC4IDg2/lQ4gunh7pqL4va
g0ClEHrNEvAEWwNnJXOsGb8jouso1F6FKh3zCxeTSlLPZQL19ov1T+iPyAd40IoIJKh4NCQeRpgu
XvnF7uboAjtc0bWA2xj0kSJvsjsmY2kYZXWcnX3pVqE1+tzCHbj7Ecl+233AMP2p775zUahh2u82
Sr5t/cZgXSqUOd9VylPLSvlQwWQDhNds8IjFV3ymeWdx92igHLTiIwr+m2szodj/MkLTHy4JXMPn
OOW4OH22bJ25Wix3aFbZlMBPmFkAs6wMo56Gwwo6Cxg/Im3ddiD6b0eKxJFdZv3FCzLnlbCyZ+s+
gp/4gH/m22CvGJ+MtnCzW5A4RarH4TZIsNwmfs5PuhAoC+7fRADgPHjgfD9om/xADxyBin+eTION
Aab3aOeupsIpF+3b8yoiZ3kS7Ddmk3UhKyrKlrxmIobsXQG/l/bLD/9cep0qJHYoS2gCJQslJNTM
d4zwov3p52gevvmqRdI/Ct/uYQEUWxBpfmq6ubX0E7lLZwz3BOQyL4qzvY4iJ6/QRpCq6Dd6i8Kw
YLpgOfdB+0BLs69HeTqlOVUBpvvVxxdcZey0WQ8sE0tl9G5scb9vLb0EEIPjkCR2b5brNHOvkMyi
JkZCFkcilNqw/4+gOj6Tu6796DY3BnQrzqixhENjyZzgvh6Zwza5yGAK7uV85bJrJFZiMrC7XNff
92MmZ1TJqGtkDv9GJ+A2JEWGYoH/JQhUWJ4fiXoR510YWr/bJ6jtsItbp8dFKmQRH2dqH1koTs38
d0eM2mEALvYVoiySyEoJdsDN2NnZC6CuABw8Nu7HE1oyTwpzTqkRU4B5uAD6EAkd9WFLlFRHxwts
xUicLl2b4Sqdd09qZS7FJYU3yVryKyA58bqLAD7+9E8Y7KKlBuCKxn/oUqbfPeiRsDfRAc52AyzS
BFdBi24B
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
