// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Oct 26 06:53:56 2023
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
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;

  wire [9:0]addra;
  wire clka;
  wire [31:0]dina;
  wire [31:0]douta;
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.804542 mW" *) 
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
  (* C_MEM_TYPE = "0" *) 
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
        .dina(dina),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 27680)
`pragma protect data_block
hlx9mvrxaucmj97kfNKP5/E5MxHwCWwHb4q9iTxwJdG0gVRxFuIrZxvyKNJO+7ZF9UVU2ScN+yuC
5gq+8tBYVVyqUMUauLyGHeckfkPZE2IUj8d0S9GqDa8/grCf8Qs3/FXIeaPR+ZOXfNxgTjKiSwE9
jb1HqXha7/Ui2grglEH0AvzkmjSV3yqrNa08LD3CK9OsGM97NzjQ9RjVZGDWv7WlULGSKkPig1Ug
9ORju8hD77ScCLWAzxfOE9oX9PkB6I7iB/IIBPI1ZDxpSzGb1hZVRlO0lJ+e6xj8hsXhujiRAhKZ
W/1nY97VKA/VDW5XllA1UR9DoP2eJGxU3LU0PWpMrrzpWpnk18BNPukfR2PkxzDm4YO0VAxCa5/T
tLBoQmBzqI6JYbkaYyGV65Ax9OdDAznFm8MJtvxYAHEYeQqOrfWymUO+NsEe/YhGvtvOcH5ajF4E
ZsnrKfY2Oou7Fs6TsBFZDmr5243zfb7psPDO/s+HeR020UWXoEyqOPHaYCt+e8y4KpJzA6eh1S7A
MAKj03v6TUIkCJ1lkqYnSdpz6sP4GC733owNkh4x4g4KEuw61g2BIeEhxlEyWgBjXFIW24O1JGIq
brlK/U+xxqiTcLpqj5RRIJliuVM8f8rAsCDBMS163RU4PUI5FGeA07c5unukuQ2lYOkMKbEyo12/
Si0qFRZ3p2Y+ZUtJ82EukOlfJHoGLIlkRK1lgLJfEdPNh+SF8i5+8xxp1K65OtAgH76Kc2Hi3qGd
qQQv4nD+kwSECbLMU4AKK4x3hx8cz8EfmbFdGbsJbbqfAHESrUu251ilGa5th+YgMPWvAtPrCAty
8cUfPxUlz3KysG3fvwB7kwx6EagRqP029HmdqtMFIOtP+6PbwKiqi8LlSfvL/q6P6ZnbCdCm7eVN
8bl9J1OCbAKwZe+mrj3hJpgU0OdmK3tHar77KaJ3ltSJTikpq7T/obqDTDxheKhsBb/hcMq7bdlh
hytlyBIKpf1Y/i+7LxE6a+uD/SfzbeagNrSG78kdkVKas4uwaWAu+H1kZ23P7ZtHrMJRm5/+5DHQ
6nd5ic7UZidGfAfWHzh2brUoDE34z0S8OgutEhcgresCUDEg8n9aeI1wNU20jxbdrlId08hAUUuY
iqSPhL3TUZ9JQfcQxEBPKe0+Mwo2VgvXg9K6vWTVMrft6exIA8AEoV2s/W2wJgehU6RFIO2yNnoU
2zFbvBripon30GOSmiJCXp4HrX+aORFDCk03zTcAziVk3OdUX4dtEsnJC3B10/eioAOAESszz0EU
cZIg2PVltepe6T8vAZ4LmyECuJ9don1xrWODnzwB/s/gjgFaD3LNdjVNDD+Qc+KnTxi7Dkx0WpFR
ygcjD+GkqXvHpgQD86Hg/8LDpF+xeROwUFv1if2p3/2/b8yiEkDDuEN62G/BrOiyO9IN+P7G+1NV
jHqydh41wAU3aE87IH6vSXFx1LnkI6f37EazQa7S+B70XT9CHIAsVRRaFNQPyoiQtLp8r8KWEFk6
PmuNiuGmoJpSqCH1acTzjXo7OkPhWfnR3ZQyyrVhkSEX79bP3qm8MaYIt2E7Cn4wCRUmpyjFasIr
2waV+UV8DDnEEFyXfRLZmk4o5P0FkJAV+RnEr8tfiYxEZGeNkLuGgw30hF2NEDRln6xdeUwC/npg
JVkRqctQawwskQRYac6GXXRkZ2rEZ6xpL8wWUnjPTjJdHLlg3vDO82s+IkjFAOtRfVltDQircqiH
c/gtSdiH5yI5Xedvn0FeFFbO9wJcEKE7djIkm0r4mov6PFfLl227KVPCNGuHPUw4d/1x5L1+6F6+
rC4yUw8SU69VkG47NxgsAPaRSNFsc1ioZ6nsiJAX3S9p6gStghS/e14uu2hUi5i21dLQ2F2rRbjH
4bqFrDbrDbNBpsoOJ0akirsS4w9ApCeBfufCyfa4P+8K0MbOzDT57gpVIKdvI43KkhhH3fdhYYTT
CHrH34PtRBWvnqME68Ig0P/6XJzNIbx5x7UmOaLpLjVdzfjLoypRbsfk4B3Tx0dbJh1IeLe3m9j6
/zFgoU4YMHWa6CQyHABjqyjA4sxCo+FdAZvDQ5u81n0DnYSBUGmlxNFLj3eF9c6OLBlK/YclIOVX
vGN1CNTosdZM9n0eHQXpN0v6f2yiNeS5nh8RY9GpCxkBOdKCdNk6W10N3lGopXygisfGzRiF5nl/
i54NGE0LHW6pZvjnIdN/qlpBm4nNzIp7XpqScA5YowCcBld3vCBiFXMTs/kMOof3jtXObYir4lEU
JRGxFWCVuEt6yztWCBpv+JkthHjZXk9shgO2Eb2sxFI8PTh/xo+xOOBtaCRPeGOiKwgS5lso79cM
x+rrNyan1ajFs5ianLF7o6Gu96WVoWSmj7bS3O6FZJTNSr/tkNQHd8ab8Xo4DxJJcefVoONdKCEr
tL4Pwpdd+KPfv8ecEez7UaCPLsoaf0Z31/U0UnyZrV6j5dMht+wQLdgUFJ6yZmQfe0waHNHMDIq7
P1DOWDQtCZzKm3hSW2rts2VrfqwYs5mS6izZPYXlCSV7PObqMsrTS6yCqG6igbNhPMfjrDt3WgaV
bkt5TbXHxkpyNQ/MgaIN0S5698w66bEWx1G2HkJ/cO5Mn6sT/C525sBOlBm8yry5Ye243WPL+JqS
DBmwW4RXtjkcKY/NYXZKmkkoTWkMs0N/86AEig+66U8PG5tlIm0qZwanFfohll09pY0b7ZZ8X0MD
6DXunf6GMPqj1cvt+BE7PmkNKdph0fu80nSrsoMBURSLG+vLdqZJwMXtBMTlxlqeaRYWHHk7CSpI
xh4iBmf+zdT5TgKBgVutjBfZQYdVFIJM7x1/fvi0bExx25oVdSiUe7gBmLtoj0hOlmIOUYDHNt+c
226nK8+uRRx+irhpcEITv48la0g2ZC0Hv57X33h2J4frsPa6eAgJmuoYYmKd816moyBqMPl2Vrvi
kT6WXjfiDFxB5v3C9Gdv+1caCiYc449S5ZPfd/a/e1kvnQyNMyMkBaNa1VNm2a59CGxyOWugX7c/
nRxRjQHCdC025CZRg9q1icGYA1hNk5nWMFy4vH7eNBCkpm++9m2NY5cPqcfsXN+5WkGwvbBOeFWg
iSC2MEMVFT79DRUr82Fh/3a+ZuoQW70l+6W/DwoLHCVw/UZIN5YGbfcZNQgJq7TTRsHkdKycfzcB
CS8uS+J2JYS/ApYCc4/7VgUMnnPmb4heG9Y9EV8eR24CSsTsezkVZM+yC6rXR2pOGK2MdGBcDR4Z
zvgWEMqFPke6YwNTKjAS8m/p0IZUcLUeMJJOSY4mdp9GaDqdu/gkgT+ZbyQZTFJGXJ70M50jBJO7
sKZ9rdYhPUoLJps8DQiDgv6VMkdIHoD/3jKO2HEcHpa+PQvdAneYSKwjfjVDvbDsixIfKIwVjnFK
RFdz9N4zvv80jj5RKTyREX2oEXpJivmpzQblEeYF4uoAig3u1QOw66IsbY2TT3Xa9h6OtWATbGnU
Acf1dI11bG4jiwFKm6fvKkz9rMIlcADwcoajvsFr1g3pOhKxFaaNRe/xvvNoh8MrQjzwI0hW4tvr
qvij2cJtPMXnadoSYxX3xDvJ88mq9tBr+HyHzMuxn69HWTB6YUtf8lglLSh612qEJI27XQprVNOK
tMBdKKksSxmNaLj5K/Nt8bTgat4T+VQyUxeIiugmV77lNFx9fYwLIrU32rO7UphlJYXcgCPvBAZN
tv9vujgWlSXco+Qtdf+j+mhbkI9psROPkM+2NGMyg/G+AMikyDHNY5oFm0zwbu6+6WkBJELO1UnA
M5GdWvtvvSFWdty4tmzHhQmXNuvcWpgRAXkM7aiuvopqxjqB8oYTxEBQ6KfrPIVjNppEd9Ik672g
9j/GPTLv/NRUy4EXvpvdSaRH/j1I+tEquG5YIy03Am1WE91ftLHMWBDQsttcDSMKjrWyrWEnUqg8
itis+SFF8uAPwXPi5bhoR3mu3uHjx0Vrhv41QBTqAck7YPGSvXSJvRsxc7oS2B5aBLsOWFOV5mTR
NeuKnlnFFoW7+mEQ5ChSb/BUh9yecIAWusMi8Ap7QGNP4z/hydesOevVBTOoZwBij7gwYHEcunEz
P1mVi3xbXCpNJEWHHC2OIaaW01QCQTYaXYHMDB2JmcRyU0A7iTGlcho6UiCrBb4koQz+YZ6ZeyJq
D7//WTK62tS+cmY6iRsR5YPBXh1nULoVlVRq4wYuSbjqwX/6FrL7lyVne+DLtoOIXfocqSMbkq01
n7If4n/XsqN6hO8KnaBz3OYjgUbIztt9N8uEPK8VrZi1RxwYZ+HxyXki3ilsltcibB11Udx2yE85
FWbCL2PgdctdhtQ5NlVvC+WEGJ91GIEMsNiwyNdztGRWDMF97KLcT0bxVhroKApLtUYOmH5TbP8P
WFMs/MucwRFFFlFeQZaS8htnWsfjns3UUXsnUC2INSOXTknAPEegVFsVVDUBPazHo22t4B9Ng9Th
pXkiIfJ/JSM7QQ6y6kNnmbcgCp2xLTZTtlx8Rxe6mtWm6TladBZ85j0Q/i3hcSXel5bLwNhj+fZW
thAw7qSfpPHquhlokUSxV09XSHe4wxTBFNPuMSQxPq3CSe9fIwb0V0sGqg0rJ82iEzxAkZFUzjbP
jen5qSYF3yGEyHkFNS34q74642IFBFz+viw5DINZdPHwPFVetpshz1mJulbAuXd2YiJe+lQELnKL
NwC2IuEppOdQHbAfgY18adBRS0XYSDlS5VWNwaoB9EyBVKpcudJJ1T+3wgS6+w5xin+Lhcap7t9t
ULK9CrxI4BzaQqUYUpgfFMAn9UfYd2MXbB70pxPkGzKrTKPRb0LwGWpp5yv2HUgxS2FwXmBHS1LE
242+k39UZv9LQOZ8zttmvYCgFC38VnUMS13ZCKzl4I6j/Tf6FC+54geBmq1IV+cD24qTHIFmB9jH
FKlakHVMfbFH7kFynWSCZGkK+MMbGFTSmnC+pWsC4fV6CZ6S35nV2xEVvHLHsgAWuh8aKx6XPOZ/
tepE4LtDvna5sAfSbuCHlQjMemAiOqXRUHJlftf95l5efO0VAzL9vkDG87PDTzhTk4XJbINqFOcq
/Nwh0ciCG0hyLfIrlO87u+5PwqLvZAKL9JYuoMBjtvlX6TaT85VFW6uWBNgdJkuuvqsVjvnpEVwb
PyIuLn5Xf9qICemJpZk00weWMgm2JK+mhn4Y9D6GWZ7PY54DJCIEBdXGDEWw4rgOCMgyTuEORaXa
JK+BM2kWdX7ty7wV7cXqMTkvINyiPagi9HgPbEzogtjrBppSUc/cDx83VTgxdA3E1cBMLtxLOsEN
7AQupJMKCOqzv+MZIPleRJO080fIMKwHUPpan7TdG4L4QjbZYHmoFVZSwpJZ/FndhmNIThHbM6fx
XfZQEi0SDfRdoC3MtuIDW+XLR6Dgz59ubICDOc0tXnxIvEebsPUBWLJxG8HhZFYSdPPA0NgTn8J0
VPWCGITymJdFkpBkebarJwARJUb6bZvTKFBFJ94gada6j/VVv2JZ42yTdekBBgy9fI7A8+wWPWHj
uGm9CER8jR+dPP9buGCc/Uoe1RnIgYx5pLEDaEG4Qq59VBBRcI5Gf5fmYmK9bhPalfjWL/yUHWBM
z2Jc21mprFsW3hyKZWM4pGfYDYRhoNJQb56fBygu8LIiDlHbo6pwPxtQYBGcl8F4NAhmsHmoTgI/
oZ98YIe5t9a2PbdXdbeorvUqU4DqHn4cFeYbw6TFU3VD+7gBa2qfYEpZb/0HfomemzrLApGmeYgC
X2FVJ9Yml7H13oL/2uMH5zzIWTqP85xJIq8G6IzMfdaeJfP6R547lvajPFab9EYUTazj8VQNGR6A
spWcXq1iPW4LHZCav/JvjEgOkky7EeK/23mJ75HJJWCoGORpmCPYs4sJ5VYmh+RVVOe0BkQVolmV
se55LNhkMcYzy8Vq5jbFw+ZaTXOVwRQvoBmvNDlyyC+gqy0Ndg4vAb0Ps6IqD+av82Yhl5b5GuLO
RE2lguLTfBdVT9qEuvQ2pXUXvj7ZRdr60tpPdGgsJSspHQe8vczcKv9f6bTPgHUnZIfsDu2oRtZO
V2Xa6u9TXEr4OnY81jAuIGXQ75jdhOfBIb1q7Bdw3BSLKgL6aokCxQsLioVrNW2gsbvg0C2vCg2i
78Jm7rnHb/IV/CbJsKWuwiLJq5NEWGYErnL/hSHwELnhfXsB6xCKbgfYKdAHgH1N3UKahCuextE6
35eL439KVMK0OKtq9WmcUuHAR0GdasQ8zIWOOHlf3hmhOkaYx2V5fTqWsYsin3IpFC+xhFSPAliq
oA+eZY5z1l8+D3SLQhT+tu5llbMfxMNEwWKUEje4bI8stIUtWNfsyg/so18X4VrdoBBrXoa3CnaL
q/FhPokSMmPqB6gOzvc/UAAQRY+LV2Mg3Be3IrRSo7fvCELtItAGTMniH2KzyXiVuKKvUgsR9JAX
PTq1q7o3gOrVgcnG5s6Nf9aaFrJ/TgDoRO9CgBTU8ytjK4o2dgRJ2LsflY+Gq7Wc446C01XvzUMK
dFKfncEOrEFA6tP22tUhBZ3Qd1UCyklYAHRXrcqiu4qdr6PrEHXN9SjpBUJgkNE/MjxlZEUKyvcn
5juzgIrIqufe5t/tHlg2wIo7OEtIIIu9fWWGqOHfxxA2W8w+llPQcnn2WZtZ3li63nGIhrFC/khv
ccLPznaeze6WT/ZICgSWXV1srVQ63/yAsCZiEH8Uel+2Ki+rBnaZjlI933+71dxGWZRh0GmuJIqo
y89UnSWIfy5z/vHkLo7lq8jIEZBoZfRRNIpLxd36qT9lo547dXK4u4z+/5cWHaVX3VJ1sQxbfyU7
iVBdI3so+hcEP6LrEclaaSZd9HjdZf++QnLfa9xKsxHzTU9NUueKHFWHC9eioWFVsDeuGeGdmfZb
GPR7gg1/dwz9KdBKhjdvna/t/CQAp79p3nUlpmuL7aAYnIKiNGKsLMY6BzCJlcnX1hZWHJ+oLUtZ
wkC1nGyuzg7Go9HUQIRQQDKLFPPGujgsptQ2UpS50nyUs2r9ArAS6tNsowcwvLVMBSoRHSvYK+qU
BhKQwXG1k+H3I+lCUwIdIhVBX0gMcInpG0SNpBL4GeAACZqf+8h7B5OdJ4QY2/PCvRV+AP96AT/C
jx/DDQTqCZQZbXJJ2xmgNmVFfGHdikhtX9Vg9YRprccBZAUETXvOuauAKOnqJd+uz7/LAEytT7/G
VCF95fGA7okcCRvdaTLMTHq9QFP3AltYyBXeUq801hjHLjjrZvNqL6jRSGf8HKTjq2SIZhRuQJVN
2QlSK3lP2CCJ39teglxi7cdpCwx6kp9SNIvb8Ms/ZDe9w61dyO6ppCoN2jzJRMgmNF7l4rCtorAt
9u5SVQnIb2O/caRly/7spuDhYb9MaJA9GrnhuTPBto8fHf6qbg9V+oSZ7w6lHeOEquEkxftTcH0c
1UmLB1FIFcEM2LrOo0+lpKa9nwWJl8kMkkjuMPeW8tTIfv20B6IxVxHE1f8uokR9Np2/FBofUo+w
GZ5evQ+FfkGmxd1gQhCWGcjTmiFGLSSCNgHS0BXarZXWdnlPtaG/QyCwGH0wDDUPYAPqeOLTZIrj
HU6OqSMuxUdGXheCRz6EMO927OZ+eTyF4jBNpTqpkwQcZlyTi5OoAXCubhZig3vz6caS0eHbgWGD
/NwKSBLU5Vryqt+5u/dJ7yYKLoO3aOF0ypTimuZFORmIoZBWy0ardOqMOfqlzp8MAs6tonQrAfI6
bTD7bnVUO7lp2f5UzqUWqRbMrjxrG8gkXHvLaBHjCyX6NuPiEAtjCEgiTguUNzDu7R43Sbm2s+1g
RT4ffUa0F9gjY2T/NTOIrcMGGsCqAKIBE1nX/M+NLHGtQIRZdjZjWf/Tr6t3oI9CRTDUw2C19OcP
lozhcyjYKRYrV7GMXvu/lUQzz9dD4dGMMjLqMtwNCm/k7wTp1SOLYQEK2jYDguzKomf2sRI5jY75
O+sMqZaMSOwdzd7ZHJiVb5LpwAsfXSgzGRQv3W/m2ab+tiK6lvESoVP/6MDYYibZFUYZ7IRcv2PG
nOZ/OJz15TL6doilf2DmsdF5la3KgG3HDWzsnVayPMBtEa0y1glRF4pdwKpA/dgNCEUOzPNTkMoa
OO1kqFDLdfavjbm/zRDItrgqcmzIqJ0vPfpXjLFNPsb8bPIb8eBmWle9eG5DcsBGjBHUrel4xny6
IS4pTQhLJLgNDKh8UOkjt9rzLS9LL4jSr0qr4Jid64IK1HPD+pv1AXNBFUTBa+DjkcMu3zUsRBkK
iggS0JB0CTryqcJIVUlnPqv3ZjfKttCXvxt+hm3pfUBQKAhdcB2tW+K0wXvKsQuOVlzLc8xETP8I
kjuS8GzBr6YRKc/EOdbAuOoqGCLe+Bo1fU9k1N2k5Qpalv/6qnjnLbW2ENYmpo++wLElwrQJ3oaf
pPfok9EBqQ0jyKHyefKTRCLi98zhxnZTMmNWADBI59IyuL/FWvBEm0vBBphp/yvvawM8btoEq2ey
yTGFj9yze0PQu+6bFiNTq5+oMXiwMerhpAC6bw++Q5voJq7Ydi8UrbIWxpWmh1uZpBH1v99Tu6DZ
acmMBfdwLWib+cf6DahvvtFldBZthwZIEamSOHGNUWqnQsI/yantl/aGUx9ukqI3EwlPDDcPJzGa
olXpyaNFlcG06BCSlMCrDflMdALtU/6l+K1YOeaQNQXShvBT3WubIgm8RfiqGrKwz5AwroIFdEdR
muifufoUJkA6ESNe1uhRm2JvLXe+/elL7rIuj0Bb5+V9HnPNnl+1c9EVWOmOTsF9cxwifmL2ay79
9XzT+4jiMlbQrFxhJ8gPJsDxzsf/RrQwqSQepig3HfABiHrGJototfW3Mmi/MBZkbYfVr92Ss3gj
d8OyuOvKyj7J7Y7oWQE1UoSHqWRZn4luyQkrxTuoXWADetKvYURfxbTTlR6ubJXLoVcaukzvIabG
diVB1hH1OvjF98l2zcUtq1wM5ufqRkKP4pjMCm4r3NL+DV8+p0R8YCgA5aXwKJfYGwzra7s3utwb
5gnQRtyheWBdUmzLA8cLk5JT8W4uX1Y9QuLyeB0Cbr2VRkJydwTRG6c2xLUn1AJB9FP+/gf/HPX7
Y86/yivMIrbpQH6LYlrWNw2OVgxLJoNQlqBtDE9dL/UAf2xHDk3x02dIpJ3AvNW9aAaU9hQ3fYl+
3QRNL94Rh2brpxJYRCvsu47b5dj3m/KnxOK6Y6e1oxbIhybFY7QGIEB2l8oh6A+GXs1KLJC7tfs3
Gtv/tBoQaencIJ+3ABMN19b/gB7xwfudXLuY3s2t0J61WZ1L3YRl8n17aiYP8MFIC/ZYItEkvGyI
qW1OZjYU+FoDFqNW6xD3ObC0DuenVHqTTs09lR/ShvNGIrerU02ROYa2d34wswpJ4fHmWDLWrVPV
jYJLZeiiWssD2HQ5VdZW+RSIyAZ4/Z6KAuEPV9ApKkCg4IW+hlIK9k0amRr+QGriUf9WkukVMfr8
qsfcJThh9u2ztMRSE4DJwT0SfLp+JCBYPyH2/gM3PRNJpb/bY8r+xS9+WUyl5TAZUE2Ufzu3+eyw
vjaDZHV1eKyuAuosSIj9BLOxmjAOWlsixIi3pjKUOqk5YpmyZpGs7UhLfnT5CHO7bF3f1yUVqYId
HqyAqMIuTzOGj21eWye6MoMYBr0i8Pr4ZfS00KqzZNkWosCfmTxUhfLe2yTkcBuGEVRQ/0jgCGOJ
cd5IgYl9wVli+Llgx+kNIv4gVLXZQ1zBvsZMciubZX/HfOq9uKsvdIxJkKLiGjpU/rvPXLS8/Wzq
+Oi+0LUZvRhkfj0WxX2bCHOYJFGhw91qh4Fqti8HQLPhSGWXzLRwDNaZ40WWEFKXOrV3P9Vd0GcU
chcB9PCX2Jm3QbfW+1wW3blECEPKpI/epTqEkmI6hbabPIX0G6iJVQl6QxEqoQME41vQccf7zy6u
W3q2jLlNnUZ8+nf6fxvR/aI0gPxxToG/igPYKnaoCRJgAZHlca68zaAJO2QHBxtk5fo17eRazo2N
BDFuYsG2pXcFTqY+DZZyb2MF6AKhB6RczJc9gQU/iQG0nBjAnMkNt1EZbG+9H1AQmKaudzWrlTQr
YoImr17V0FE1zHJN0aJPhdcwtEyQciBHOkE1sAoxCSFBqZwEf4YHBkhm4Et5jluPcqwKXkEb9Ud+
canSOquwllq0MMs78bh7KTEMrzIGpj0BSftw11pJicDEbeL22/0GDL72yflDQSRVDkr/rsKuSxIQ
6kA7/ftRAvTRTsEXH5uWF1zKdEDahURNPMbrwEvF3Ji0amTNUEPHpwVcvp3HMgkIIohNkyUORS/u
WQSkm2YwmwrMepgcCMGIlW9Q5DW3/KaLm2fxgaUoh9u+7ETGvRLSemr0+l2axlTHm/BqDpY+dWjA
7Rf68u87CzRzL7SD6LREJxPbpu6ymvA9pn4PP0L8uYVnj9//NtihyBNKQBWM5SGftuuyRa2OgRba
H/R70lgFUFs2bwdTzZ4rtY8s1eAjCiCoB8ehcnVOUmos/qi7A4Xr1G94jITs9R5wA1NhH/KB9k3y
NkYfQQCEI3bsnJ86ZLJC0KspwQXqApfVtGO4IMttzqTR6g18l0cBypE/XuZ73LuhW4Xbgl5yl1Pk
Pczzri1e8G5cTowjQncT9ayTXKXdJ0ZgRyvykfxXgdWLhocDZrbZfq68qywL05nTUd8SerxiPnfb
lI56Caa/DQ+B48+IOrwBji0B+7ag/C+lc8C0zYAzaByG/r4hVE7rLscR9GA78/idWqi4p9asJS6e
bLJ7WERaRI4jft5z6QOykLYCyWZm90uWZ8BAEjIHmrYOyTjIcKEcq8K4JEi1JuYnCpvuCJuG5Qrf
HH7Z1IBWnK+DBWU50icgnET/p2ik7MhoQoqoen2A1nkVlcIpxrluofuFCWrQJHSxNBHAh/DzUD31
CMDzejpkRtIp5/gyW0fET7Fn8KQRwmvoYjEchfOQZD8AX8TVX19xGYXtp9New4xx5N3rVbyF2vqI
cgXvJnjsOe+HVCkXI4sTtvzMhFj9IFAgybur1H0XP5rz4MWn+5Gj5F3CGUvIGDZutkYQ5GHodmMq
EYAC6gras7NFzjHx5nJ0A2z403D62PoMxy9V/SL7sDMb0lqvIlDjLz6li5it1lRPtWjf/dJ8fGDg
Q0JOYpd7OZEeP0OgR7xhq/3tvhPUycbeHHlDSVa1F6x9MK3Kkklls24tv9bOw44/foNVcQyCIM53
8RlU1LJeBRESoe9KYthPkXBzs10nx9pOdYI2hbtxBEzKAAvRC0wjtqQOY0W4NiU16ipX0S2lAYje
MykcUWk/hKPjg83uJQ4JghRTSgNOu6A+x/C1lydJLEa8wKsY5c3gFOQP50ij6MnhoRix+2TUfmIV
DLqMqkV/K4FmAyIIl8rGHxdN20Ex8A6NWwLzFQjW5RBVbLanw1PdkaZXFOOfPc0fT1B1BeA0DQkj
5DH8hzrlDoZrP0HG6YwiFKP3lWHNPxwTCS8+EHa0JFZsJUA97mKhsMH/6sbKUpFlm3KWAsb2imKM
ahGRknfTKdu8tVm1kVtRp+AX7LyhKGbYNyKPRqOpk9GjJgXehD3DVipWzFU41BZM9Y0/w8dSwllU
znnf2nGQ8JrBWqtK+pJSGGPnUfkLwPpKf8nrV/YQV42o05ApVLklO8d79vMwUmRYLsbu4GneF/hB
tnJlnPq+BZdogAqcLUIxxidIQUcasTBMczbfprk4gTEfxMWDK68mvOu8xQHu/KMRxzpBFlqOWrUF
5vpyF7Caa9Okwhfjo5EWMJnakw/y3p/k/v0gxQW+v7nou4e8sJp6CeIBLztWyzXPn0ZAqyjOHq5D
7t/yxl1UDynhmi5t+Sf0Tk6HbJYktMWA/vl0guzPE4tbOYlSrbMNbN9wJar28ZwTxtEMAXiUDUWW
1pNlguPhO8Hj2kCWWXSJdhrOipkmTL775zola0KLRRq386QvwAzf6yTlXW0k371jd6f3m2LDapVi
WutEoVVy6ndoF3k6jtGNCyRbHH06s9nsDe5LAlfRln+MmdkxnZ8jXmJDwmW4p8Vcpr2EoVeMszAf
RZxw+raGCa5zD0q74x/P+Qh5efnzr9mlI46tnh8p0jiFMM7M9WUEyKCfV5/tn+bacZpRjjTox17O
9BKwV4a05TNuGuI2U2XCUbghy4BlaQgQm/PB0C09rVWc2AD4Ww4q8tML2Hl1Kak6FdLTrZxCGwRp
Xrcof0C5Eac95A9ipkFiE96781s3puL3xgJW9v47aj6YcmRC1kc+n64x0GiOpvd952XtKImT0nkk
fHdIbtAMCPmU9aYg8sMz9rhCQNirPhi+VTr17QStlfLA4iri95E9SphrMGgloLpOT6aDSi4E203J
8ufA6L+ybaEpBG/vdY13SvMoNfrfI2dYuxTQkMufDtH7Z3B+CXmN5CkO8WAbpyQNGtbkBAI9PAVa
1Ysk9YG4d4wvhccdfuBlhjGiGdIYbsBCUYOJCszV4gzwncRFeqnzuz2NQf7MoHke7lapK6qIZrgc
9OmppXUNc7jC1pClpFTVxCC38VuVqQF+mZHIZyqe31vAEyyPCGDA6vVz3ou5xnYYRoRuR4WGPi74
bwJ4AMYgZgMBKMqdeIL6IU/AtJbvpK4j2zW10I0U4XVmgXznT7IJTcnT5Km0xQgcM2J9X+8i9uml
z/b2wiXQ1AG+pGlD6cguqlxJvdOmNVgd0xfqve2nqVnsi47630+nEX4iXEpIIZMvPNH6n2rkj4pN
QBUKZpWqSH6nYp0jTd95+ZrWDcGBPiZNaLymbsfpug57MWlmb+GDpkjJsonbvKN7L+6UfWp1k//T
nSOc4YKhZLO5kVQYynWqr5EQcvtvcAppwLwbKltE2vJtcdexzSMndTgQLl0FVoIlZgPgOMkJwGTX
9hbX+WjUeFq4Q7ThOBGo9vXtKLItaKU62ADrdVJtLvlh4QRZ5KZEDYqBUaxLAEBrZjb3S+i6Y7wb
p1fjxFOi+yi+FETGFj9aCrebgKtJIrB49wQHRzzldkwjjPkrP78dZBqCeeVAPrxN3m+zx2lt/+2y
jur5BBxDY4v/UWNAikHwO9g7uL7AeY3ca29nIO+5tpXwepILBDF8LFghyblkozc9q89/oYnCHwaW
c/35O+YqDI3IzlnVjCkTkiaT76JO53lKb+obP3v8GKQ7Dd3SMsQRR7mfs7z6ek4G0RXcHxjjY4TZ
RskqQT5ky7Usb0y9rENv/YuUtw/N1+e5d67LPpU+gccNqQKtIrV25MpybaEUeoSZUW94EsnPwUDi
T4lq2XZC+7wdI5lXDEGLG1NVU+sYBcZn1S5U7QQtKlBP5j+bbNqZLxHd2AJVRYMYm+3a6cotmBLh
P2kJkjhERKnAivCJmQ4SNLACfA0od6o9YHhlfqMQ8syPF0L4hstJgAUh6GxIYhkCOJPCKunaWDTT
T7RNllWsPbCOSPP36dSYo7kWrIZOs6AQyBCFxk41lCnGG7Mv0gQJy1xNPj9pV2jcJMJ3vN+GROHP
Kb3FJVmdVjQ+i02yU2UnxGHH/hj39s/waxpCrTJSj0uPWGXV7oUTb7/qfNxgHm213pIcBK/B1ldT
XcuHFJc6NeJtn7N3/tSB2RDImRvHsp0jr+JxGSR+jQd+to82OYNBkUJ5jojyUfl9l+QtHXeiot0I
xuo/urPq9fpUZBwOgzicpT+rtsZgI7eZs4KFWfTYx5+b8ReVwcETfeI08e+RcXrjPZT+kyw7Sqh5
ZoRxYJlflPonWCRD8RUuqbVhMDYJgAP+n1mdZGQgDMpgu20kAOTqRoMtcP1HcuZHjqDAkxoNjHlX
sVIPjYrIfin6GGAnoMVg+5rJ0kf2pOSf7xLvOO1H4ugancpsldQB/0Rsu537VMeRXOps8rZ+NATM
fb+uDXmxvoqjiiQaXYowqInKTY4jDtFOdLdgHRsbmqCs/RfzrO3lpmDCX99BaQaLVyu5DUFzlFDN
kNay3fJF4KKwSGZbdKmnpqNqiwwEtL6z23sbwJsF64mKiNW7Gpq9XaSMm+N9PIFbNTdDOH5EMgmm
ewwrCrg1tp2UcqDpMo5r6nlk/qTD4L4U+C4z+6qmwRpdmTM4RFe1R2qGWkDvbQBvHn/MKHnWNyD1
tNBvVCn5jp1DXEcFDtj038H7OVaeyX6g2oVmLHeJQO6U1s5BorbWibNv61JWYMfeWvQUdIrlFf+w
NmFndNtrUb42J5Ck8alLKvx7TIxV7PupTKhr01Wsgull+4sXeigayjTMFkzNOR7KQS6cXRWqtcWQ
JQB+ascV0OVq/MCdfNqACcyGjHtdVdpKxT4kmAyNJngIX5IN719GpbNZX/4H4TBz6DqFwItUVTE6
CSvb3flJkCDAPO5Acv8Qz5X2sOJo77K9eJ3L2kgawuXlT4sUD2S/3SXaNfjsu0fDwgbdmlw/JZC1
d7WHePbrodWAQepPUfxu1Tb4EroN69PI1HZQLUdH53s1cQwTs7TOTyoYbg9K0hCnpLkrz27HZ8Xs
nV4K/pt8Xp73MXZHhK5QCmymg6738XkLdqLg1uOMfcBhihDYXw+VL09oSOHKHdchge2Smmiyhzw+
+3Ko9aXJMhuadR/bs1VuEoSbwdTG4i/JpUWMQ41aqEqWA8h/PJ/o53eLPNm7M2frb4PpZ9NW4vKl
IJDXm5wBJOFhx0dy5+Kx5aZLpoBvBlQBufrebnkVaMJA1lscXl7/YjszQT6Vj5oX2hyFUg/oylpm
vlbMQyCyZMGe55e8xwTitBhg7/nxok7RNwrnK3gHH2Z0X+/yO8nM1WkWinXmRnCdfT/twBJFsVld
hHZuimpiXvaqXcMgTzTyHKyZTmxlorymB1cxmc2gSm/PkYa9Urm6KM1YO1lvKl7ss4hi27xGQTRd
Usni6Ie84Bw8K25mawByHMJwTdQ2BCSdivGJ4/4cLwpbZ9pDEcsVhvZVKh3I48KIHOH/ONqpPf1X
d08cle5evGLp503rIu5EyfDgkByP5ed4tXlsiW6UoDv8FYW3OV6z1ODJ0goQEodCTjPoEHsxDTYY
KXYQ6OSgGPmkG5NVFAR2PByU4YtC9FgHOpKwrng5+0CZwKjQ/pTtqlWZ53Mvh/xOw2TJG6HdXUfr
nVNrWEhtPxX3MpIgdMtDShbm/+zZ1bdnJB5/IEA+BRWC7VlgqxTTn2RW8ImJfVVreU5DpANiIVaZ
gKj/w/GShr2y3vHuEBl0P3kj3s8NULe0GZ7d0lE1fG4lVb5ZmNyagV81GQlQW+goLwMmVWztz/ie
hZ3659uE11vtgjnrvacXv31KTTy5Qpq6qxuge63f+1xMwJ+Y03wX7DIJfUny/vHpnuh6tFIFu3Ld
Lu+FG00ZZ8dNJ59pRvppDb+V7TJtYv3XZvO+tiQWkoNuZX0J8HK+gk/mL8kY0gWqmti9hdVmyG4E
8dKKNA3BnbfoeD2d7fWJQzXZQbUd4vdK9YVk9YHMF8UD133Xo5x3Rmw1p+sKcNgb5Ykog5HyIC0+
ttz8bqjpADDlRHB9ct1Oq5Tes2bf2hLk5kIUi0R+MxJ8rtk+Vl/YAETCT7ax7JokhwEdvl0ToBz5
gIN2uEmiR3fgzNPsoEl66Bm61gFTLyaZh0Qah0FFxQQGDjFSIU5ENob3OgnNS9pIgVoihgkNMesY
tuCPetRdPM9bo85L44IIf6UaujAQbcbQwdp16clZuQu4wu7HAHoUbCUTnWYiWls/vjzfxM2MqIbJ
ZkmDEO9a74BXZDLoFX7KsXA0A29/e5cpTAwWvxLLQ3QWntKRHR+vhW3YpeYfm4PIjPJJ9/XO1a2W
Py0q9FUC8KacJR+hIOnEplMydJgxT8dKf+JwubSOTdrhSajFkkSCO6LhG0VdkAup2OAna2AE4oKE
Aohr0i+YxaE+TQE9DTj6TadvDwuTfr/0AOWNBrKYnWEPGYJXJxQuythl9ScnRCuQf7VxXvSQpg0e
mayzjliqn4T0Z0pS1FJMKQnGZx82z7uub4NpxDhXgUNNF9lLJ4yP7u5rxTYcp/tp8ZCGhViAZe0H
RT5lXtnKfUJB4OVFHiDInfG8CBdem1Lmq8OnaLODi/sLclAoAdyfCvtAQewBEt0Fd+dRCDR3hDP1
CY92G17Y03/uEDXAjod2/o1tYum1vFnuYmGzmUtNLatPK7Kf2k9/nAWSX3pAIAggAFm1rei7l8qM
gCCnTiGGvR40h6Nwgly6tAMquLJibwLHvSECt7cLUDCygKMj+zg2cQmc5meDm1+GN6DvRTmCmUy5
bVKMdy8iJCjnzdROhE2JgHa56RyMd/YRJ4Itf8D68grzY2XCu9HN8KyFGFU3M7BeQkRz/jCkC3EP
QhdGxNo+1faBkI5hliFetsBjKBjgy1/s/+eTEw7cDQVmhvOWy4PFLPl+9AOVqlJArXXnyOR/J3Ow
ameJrI2ksLS5vrOcA1IkG9SwQ2tEyN535SexGzOj1oAk9AaFoAC2gcZ3Et3j+v0h4cTcvlAnpHm4
Mgii/nhKKhD2WoseO1UTTrCJ53EvX68jonBtZ7nZtuznx4+vlbHkw4EwUQNGD1Fyp6UzvF2VTK8p
eh43rdTllYM6+DaptUxcQS/6VRd7zt1J2ePqTPbk7bcmH0TYHF1CrSiWQbIo6AzytXbI02b9gtxO
Rgo7Hj3BSlqmcwLwNNOuQtRF/TyJ2hys7Lafz16R1iYOYRSv4TrNqptiipZS6D+xUQZTDZSAxvYU
0KmVS9yMYahhu1TPfmQK6oOZTbEF/LENCcEryfkkq5yzgpkBy6SbwTREqxprsYjJy07a6bp4p9pC
f3CBgEK8k0Ynb2t4/m0u1diRyFz1xsPARwKOMOcgsbm6izH092ZKQbb47Eo7j/UtNaDjidG6mw/6
UsojPhMgzWvMGXvPK89/73dNGykb0Plq2mmQ/dEGUHE4OYB81Hdgt5UqaB91FNZ9He2aWzqULlO1
I5bpR1eiS/ijPAQUJGh2Cwbc1ebMs/Hw4Xt/vqqhdv03BJJDExSJrzMlFZXbgXoitJZmIrerHDtE
9HjqjkqRLDHYAR/PEHVYpocrsKovlD7G+EWtMD7/aLPaMjYVbRKPYyr1XNg5KfAUfCX2amO7p73U
+bjhCR7h5NkBiee21rvuQqDqnd2Bxe0JPSpaJiucJM1QT4CKo0p+a2oJbgN2lmfLZWBXdK7QzLun
RqDMJ0K9JLSWbYHrhD5FiZzNyE40wKDB+8cvuSw6TMZBIxr0Puf26m7WBJ4kjBWTXX+HrD1rxoW3
rwgOD/HOk5wJNOmC7ipI2qgUWCvV30vS0EsYv5t/fy0oUxjKpDunyflyN3f8J2Ev3MZyj1X+H+yr
K1wO60NUZNehtoyODcQe8zdEIxVWNiWIs5HvfCN7JqQjshaa0zt7Si9HwbgJsPMZXjaUjN7n6SE1
J8s6QONXHrfUlxNdxajpbyi/1TPbx7dGOI9SLQNqTSPNd4H8kc9p6RdOn6VE8FHS6/8B0NwaPPMn
dZUFaPxzblhJJDbyV7TTLzLTB8CjJszGIifZvusjxgam5pFftYr8UX0BxZd3shoHU1EMgOPfs0Cx
LBmewnSs5mlaErdIbNM5lP0are9AejH5co6XEJ6Hdkxnr3NHZ6FfxOJGyP+kTxYIZY/9REISEcby
yefxisHLiSobcjfxaZsi/0Te/uc24/c23R5Zl90b2Qs47EdsuTJSqxVIX81dFFDPB5t7s3BQ7A+p
rZUWYVIslFAIcZyGb8yufohbCu2YmL8FHOM9v3SravQe5GZvCkkLQnvhSyfMYhZWVYZV9D3R6pNl
qYtnRmc+oQYmberVwH0nV4y4dUnuUuHnT84yNA6T0qZwX80AvkLXPkj2/TCegqyX+W6wB789547r
FoNv8xuu+6mxeHv2n/mTTTyMetafq9nT+qg9MWqlAE52byEWfgYgfdTLs7FU9QIKpG4A7X3zzsGu
wEMsMnn3/2uBHtmcK1vtgMx6gH/gM1U912ej3xfSLCbr08hic385R8QAPO0REKBgu3a7kZO2UBvb
xH4E8z0ANhN3KSUs0/tPMS5bZylHZTVTyu3Cr+X22F8+MayLbVuBRV6V+Yi8S9HQZso5tAdENipy
OQUSHuWXVXrixtUsgDP8wqkui7V6iMcGZ9PpZxgTcr15ngUAm28u86gdXAdSs+MFaDfqwFwmJ8BB
fNS87+SYF0Nc7uY7KToRcqYSVgUKI3EnahEpJJw/rXU8/FYtzEdsg+/HEerdJccayBNgckNdow45
OX8+A4md3OVG20c6pY/BvGZRgbIGMBw3w+360b6Y/DWHKcrB71DO1Bs+qCrIuNNsATaOXbUdRbTH
A9tUeGTTyrQgsnsLEuUl6jAGOkFp+BFvsrhenEo2/i6caVzjRpLKcjBkVuqZJu70VLFztV9fJeHh
+v+eHS6HUFYTOpJ+73i7LPrVyNA6f5CawKjn4kdcvxK7ybnqgp6jRrAMr+bm8+T2GQmw9XePUfj+
2B727Q+jlYW+Py5MMGoV5efVWENVVoM4c+Llvhj1xod4xtGXIts3ARmm6aBZeHhQFVwOHSIbUj1A
5Y3lvtnKaP4UC47SmXwUekrOCjsOEqHQrfUqC2PaGPISAZXyJMknTqexHLnby01/8reNQNDu/2/y
AJPsHuzsvlXzArPd3FCq8dkdCdL0d6tlnzW37fHXh+dM4HezWVx+pKekfn4u0E5kLkosnduBNl8u
mXnMGYTm3FKXJLtY2pwXXkDffrzbvKp/5/ybCEbaof8rlj5KoyrxzjBYldctqMWb+/NoMl/sszGv
v9ui31GPOvOh6ig7Xzh5c9a/32F+p8bZOMD2zGqAUMiPvkU9CXPK/wAC5PCjGdbzX5XGfIhlgM9b
kj7jM47CYjxXmGusZweHkHeZBaUzyyIj8rckseg0X8yMY8OxnjFlIDBhTO2y+Z3lT+zyy2oQb77n
PeHCrnlxZ1a/rZPpC45lyNZZMwdzMSUn5NesM3W/qNH8F7EyxicK4VYItZZeCSUeLs1ZC2ueM6M0
fKIBp2AmE5p/O8bHADY5DadTYgomqY19MZob3THoBRlimkGZGbYCpIvlICstEJOYDAKiBf34ZttY
iBtI+gKHatVOyzA4OIO+r76SPoopQsgQsY7P7C3DxwoYKMy2L4EuID7SyK6F7QhpetCT9y36iGz7
6uCphCtrhW3471sSFvLJUAZzmOOUnv03QbNc4Z4dCPkQAsuQgG8dhPjGR6oHmwoIt+46Lkuf3UIW
VuIHa086SfcTlrYEcGA0xlbNiwSg5ux9pBnDhmqrGayGLYIM3Dwm7TLW4RkzvCbXVzCM5lfMqGRG
ldfA2r2bCuQ6v90WhkAS+Yq/0BTiISGw1VZurqkiuFhZOZaLdMz3W95T08mKWuN20lo3tD40hxcK
gB7K2mZHTo2Vz9UOggiio/y7KYYavw3NVxHMX2ZzpEUNTF7XjAxcn8aA2VEUJcOSJBcxBZUUNYdu
aQeQQszpQXB5u4EdFdXOMpSMPGMYt9UphNWYiaHBTxMsR4QZ4wf77Rm212ebs2haw+VQ+9wG8EMT
fswt2kRZ5LL0aGm2sF/8V2Ry3u9FAPEugfyz5saAacZmNn3vIUqZz+QlFB13QaqX6aey2ZbcpEmh
FbStGDm+WaNXNs+V8RN+811sJRl37Hj7MkAU7HlJskLfvi4gJ3DjM3xBhSKtAhFk8V6hOMxaW5KR
/5xc+6RxAZYBeiJ+W0fROmQFp7uOHo7g7ks8dnCXnePWcxiWiw86hAfjkNfvHVKuQ1cvJo9baWHl
DHDQV9Nqka/5QMfZ0IBBFjiWomNP2UDUSDpzGKKGQmWYvplQRqqhPexSya8E6My9+RneUrWeA12O
U1spdekCE7Gn37HfGJwVgSWxNsoMTCAUtV1Aq4faBWG700tsCge2dsqj+0EcV7aNypv99gnZZ5Y4
62WxML/CaCkna5lPmhAu3aAaIc3hNYZ1wS1MiT9sWlFkNRwvd1GOjFNQNPal3awualyg9AcvYNU1
pye2edKphwwXBJjf/TNU+bUsafTJp6yMJq3dLxO4zGNrhdRI7BTzK/YBd/ngVeFMarwhHBVWmLc3
ehzZwQ3UX2EMe1k+OXc0e/13MxxaXD+cMQDwqbUlFIqRXI88/CeZ/lcuh57nIajcFkpQbC2phCkG
7eYoSnl9V4M3CZFL3dhKmSp2lrwVooirni6y0MR9lid3sWq7MTJPn19OwAJBeo4btGobgb1Rql/o
hlELj3hppiTK9hfGszCemVzsqgjSa6yq1F626cUjezX+LF0PvPF5S719BuqVpNMwtKtxfcO4nZTf
+TOe0RyqSFuePFYlizSw7IDu4Y4yLNX8a2smaCBvYvlkP3rclTkU/c52Vs4qUJAonfgu5JkpFJQX
epXPi+VDo+F/OiMfJt71noPhiJ05yy7tAM2vVXMZwcBeGr924mhAJuzfwizDkc8wlN3ebh6P1j6b
BGBQLwbuXZw+YHaMs3l6XyfRjDHBXRnFu//fBb3+cwyH6GcLnqACdL2A9/Ga8TRAgsAbcwDTKZjl
Peltw3kKo/37qnsH+9y4/rthTV+iCeRW6a+TrnB8zV7muaX1m9iLS/PvAumxOuoFUg/gDgLz+Q0U
e2nNAsnAlEfQz0VLBtdMx5QEuFORoUzEfFsfm9rnzc0ZkMEJKFPcmpoP2wfmVj/gQHNvcjH6h4N9
SjmoizzEpOeKWMDkseOwjor+7ht5AUMsq4BlC7pfCNszwFPMhRE8iwkX22r5RhFu+QDeNn5xniEc
5KXdp7GnAMul7N37TDpDQBRwzjTR+zwZFV+CUMzsPE7cbi+f1Wcth/BTBukvBfve7EFAiadtz360
ehjSYw6LlUOeyvy9KqcIopwtBvtqYaFIutfQXiy6lQcaW/l4di/Uz36O0dEUbpWtvPrzzBme5zcp
vy0rMcRhCBDYsWqDbuwesTAOxqdZv+hh347RxT4h5Iyurm8oAwQE3j0NbiyzHLGPmYJulH/aBEsZ
fIBQ4x5bULZrjalDy1hUVW180lLeb1ePy/5bQeOL8Hj9n/PFeFpnxa8WcVLWlezw5cZp8H11Ikxv
4enQbVMSsQHnJ4jnXNsVO60FQSXxzCkpTNkNcB+h2u4ti+RFeLQ2HnQIcZUlMcJvx/wa0UUjkmFz
FceLdqucjqG6eIQ8Kf1m9kssBlLK4h3JJCxuy/PUAD5oZQRuCvFMkNTOYxB8RwChHOLMfIEkreQ7
GT1nLVFpjqzlFfqC0xRL1MZmy93il8DVtHLLGNmfuSc3bQcaDnILiVX60IsuH+L81bFUrcvwuTR4
ZMzRc+LR2UpI+TrFVTddcCYw+viFvcxczRVpnbXyEfv2HufM2vGbuQ1dC3/l22KjsSPLzERyIDQk
nb8u3KHPo9VPQhMXtXMnvZc94NZTBhjAxi7IbKz+iQkW9D2PLKL0nWQ3QGBnmFlvfcCfc6z/g+nP
JX2F6U76DAvlN10o8+VPSoT5upWRJ9xEpt3p1Xp1/MDvIIhj8qVGVBTR1arsJ/yZVpG0AYk5U6gB
dwuRuz2G2KY73H+2vW2hrl1PDm5v6SzvoZINCq25iqNmNyhyCp70aEo+iI/tsfpo3WFUyDFFmvXR
zqKNUIMGe1xJ+7Wmt/TZXa+cCwJmM+/WjZylhckGHZeiwRBXefP0Yq8dYOBKVWOkacD90opLxLlA
SFQH7vWR5G7zxKcT1XEpA5CbdE3Z9oCE0pTGVJNO/Ij+9Jpas7JyKtgjEn1VR1thbrIFKJlvrchl
0ReLKn5Jcf//Nar6rnIyFc6+FsxaykzOZfRmfFoPd9vYICOsiHECznxC5LsJvRzKqrQXzKl4Gylk
e7P/8HUidYLYkDNeLLr9IuoYSE/S6efnf9nRIO8EA6Xe8p52MHyc5lAHYLN14pZXfk5cRBXEb7Cv
vyZeefFhlRPawYuYreOJKL5FGXL2en5BTR0e2VOMNNV/3YG2clmmugqXXbaOgOHTfdLgnYWJ1RZj
YBgt0FSysMM36r1vBqf0HxTh8ct/n5ozxdiYVcA3IDC6GJx4ijk82fc3WRqEz+lOpbl/R+NKTprz
8YPQ3qZl/t5hGn5UWhOn5XxVnT5abi7BYLzZrf5LaZifo4+sAUkCuR5gPg0KaSwHUH2cCtjvIyki
vYVK3yC/f0YqPbH1aSpfAgA1IUyXxXeZA7H2/ob7Xv4f9m+AiP/sceysqgZUjHzPFajBfZ/cmT3M
nMlJkElZ8IinEHrkGFUk1datEdkJTZZshvg0GR+r1gTjylIM4stVpsEzqvsNuatrV8gq9yccbXyj
O9vh85KN9QmzXsfH4vQZVPsUeQNxMPcFQQ5s8BPRgmEOVecu4ey9MU97DwE5PPi3YAp2uqW9dODC
vno5v+mNLZ0fOQCPqYezqAfjETicm8JA7WbTumt2P0QNS7XgjA8q2R7ZBC0sd53eiYmKDNqt3x9E
sNWA915622PAYMPndY4jRaPntBJL+uuH025kbRLjED3CeCer9hFFIRzcTjR0v0C51GG7k7OsDxdQ
iVaMW1u+PjxV7uXuTf0c4dzVl6BEOxm3vkl5EYWLQ8N+P6mNlYz1AjFeI2yNXXSqRxZTFga/mLH1
fF7hdjPgvPHaGjQqlIN3UYFhRPxKuKlAuleaJsLpWYxzFj57ghdxenei42bHz8/nmMUTQ0KioYcC
PS0G1itAknoXrguYRyp/0QTi57gQnxUrB5847+e7cwc9au5SbPTMpuPup+tnNL8TXzrbf0sSby2n
CT3FpjpVvoD23bUKamoRXZwqk1NFQXu0LGlqBjonw4MFlu6m0cFxTYlT9p2OV5oSMgmA7MSEjaq7
+m9s++AnGfPMjd6zjhA9lutHHEIVUYOKnZsmUj40KELl9gBOSMwNv0HiCBjHy27BOIrzEeoSsofx
+NpoVth2AoCR7Q/uuo4EidhTCO3PBgB/9dbZ5L+56tZtwk0D4nKMR64jgzGqH5r3RKZJJvGZbHpc
Y0Nca8G8H5Pu97+rpR6Rn8FLVP3c17SbnFd2OziuFmNHA9ZylZt7dfL/onHZzoPqQNGaBNRySAHj
73pXeSur0WWTBOrdoV4L2U5VZ/CuB0Dup3fiCfB2lF3Nzvf02bfA7JRi27a+1yd3Li7JHSwDDwpF
k1v5UfiEuuiPT3ovwzwIthGDtXqk9xSEJ8gBLgRvcb3uvJRLOBcuMNQ6VtovrfgXiJnyWK9mFwZ3
VF7pKjSJTroqENR+nKQpGrlD4svH0hp7LCwoKPypow05skvAKqxdMNnqOfNvwjPxCBIE3hWVMjWP
wtg6ByW60j/bAGej8bR6DxwJ0OiBexcKjJ/AOnCU/kUvmxcq2ryBo4EtWQbuYDC1/9bqbjfnr11n
VB9XeAlY3hJIJHkHL2EVXBuTiAkmUN/hqj5VKvKH4UPFBxNjFppEtW6g551xtLRoklvEs5e0jHuo
Rr8dmT+cwmR5APTnFT46XqguzRJDUp/S+SdpSTQUdE18AoAnWglGJiEM9b7Dwl7GlVo2Pml3oTsV
C4K4tq8v6cwDMaoRhbRvcsOyeRYDJxFsMyJ2BhY4qcOOoUTrevZKkMS4ixRiGopJ/tvtFFDd2WYp
UjTv33FdX/SwAjCEUxWJSUQitfJCf4dPwBfJ1tMtzeZfpCLfKXJ8Ur0O5Xq3Z6jnHohIjKB7ih4X
dJU0tDtVsDx+gT2Q580C0/ec4v6vEP5FTMDhCs+w0s8hmcWAU9iaTNG+5tEGuXdGjnADH9pcE0H9
U2gIocFU3F7BZcSE6NgqUbkaAqKqrmUB51wS126/fFF29+x9yqLdDo5ILKadKOjujaGpLfZJZ44z
N652UbqXAOciwklWbvPo2kI25JVEiKmesswbmE/AWd/kx0Q41WYlcdUnnqYzFxjV5uMgSQhFllpj
54Yx80ILQbjxl1Qzp4JGzAICTFGEsfhQA537cK6f1Ey8PFAhJh2z6MQXXhczUysqlzfc50DCfoiT
x2glc/s7NfewStM5S18dxp9DE7/kgoJHo1rrQVkPKC7abC/XnSglIyUcpuFWL3/k1Gd+9shA6Eyr
Z5de0SO5uXKsuKity17gQFev5ug1qj0yNBTIShIfGv75OAkPCIkul+lbTYZgM6MiI/SizqSfYjS3
+vDsj6RgXNFm/SVeHjWvhrD9l3wOJf6XPvkdYaTM/sLji1dAbkYQQuGq2eNsW1DpSoo/pqEU58N8
GjNyNMoreytsAq259rjI5gwO3Jt1GerlZlQvQSyZu7v3+eLKuzWipdLKXhjtfxQwttfar1fSiCGN
+cez2xesHHcG0nl5dFeuJq/yM3jxCj6oqFsJ72mKOO1ECeocB3Ra2eqbos+WuDOM+GzvtrcZFFOZ
MgecAa6aN+L+y8KK6Gh//A7I8nTS7hi2kpHBrssIZmoKHXu1fyqVhnl/CPDCKSnJstPwL6FL8Hf0
PKEg2uX6fKKV6PDhHFLFuySG0D6sZ98gr9fWTk+dftwJkys+N/4niDjkiNVCJWtYAxXU2UugyHlD
XSZEWWr4CgRUdxI6kpin9IKxidzq6qxtorDpn9Qf4thsyvFdzpbu9tvRq2wNZ9AXcF8p3WztNwdS
mnxxPL45SG5scwxp3Ji18V7V6MxfMzgz+2yiV8bV9+ahNwaeiEJ/FxbLtGGO4M7LuxH0xuFfO8gA
ib+bdLMmSkkv+PCRLKo/D9mx7304UKB0wE4GMD9GR1Ikox5ttYhKNw33AojDZt/Z5xOAdAEDira9
x7U4R2gaYFAhEF9TMA3Mb2TXCTdfE/qxrC9gdMgJOyRv+FawPmQdeFfLVsDQh9Tiiz6Q090ICZW2
Jrzmq1qi0d+DIySrcbLpi+OzE0gSR9BbGWy5p7ATDm6Sr7QArCL8sQrVn3UXyvpgHuurbb7FC2fb
9CoRsWMGamBipjliSYX1H1+N4HOQZvredRFUGDeSLEonyiaOp4SIBu+ju4ffukjiDb69ewmNgPbo
3qiWntG3X8YSmg1YYPPsEVfwH5EqaFznrOBt+G/MqSWRJ8PVOz6kaKLHKUWkgmfL2GobtGX39w2G
o/M5/86ix5j2OaXE4bisS6OcTig24moRf5J4hJY4gv41HlSfWg7Ru8K7XOYTRilsI98jbmwQEGMX
fP+Sp2m6PrFz67pMFV94kARWEAlDkmUsVmDM7gQEimu0Zde5JJYeEP8dVzIHHw30rkrJ6SnvryfL
+4jBcjPOaVRvuyOWDqg2dk51DjMyLYJG2fvMFHYtxIRFA9nO9j6xei2V+fG3OYtUZulpBfhUNh17
lsCSMeqfdCeUKG3/yKb3RYvuxLr5dv9jgrmVirkv17r1GzriLHNu6hCNXtyBig2l6e1I5uQssE2a
rSXmLyN5o6Ka2MgRcewep12StMUMUj2BT/aZkKXtsO9QT/CggcMWvO76422So3L+qCJWa97HDLJQ
CxD2oklnPxMJEtYZkBdHhFG4LT847kfUfRl4E1Gb6NADZU3R08+5PX+X85OjzJqcx4w3gc/7Ibjh
BMonbFAKFJttIKujrWpOeY4tLpFCxCpIH3mqmHW2Hil93bIpnkMCNmh2azxHRkCJB20OTZojdvAh
VwTiLFMHkGDH9xEQZTTLxSAesMPyR0aHTTAmeoVyZTRr8Dn74++wt9Y1jzOyU7UXsVfPyEr7Ee+f
6MDCaAVX1hrx6AiKpzi4Nq+ebfGwAyB/86xwLl61lNE9pf8It5bkuMRfO2QApnTiicOxuwzNDhjt
m6GM0ND0DHqcYz1FzZLjW+M2UmZ4NUOnHEsKsfrsAH+g97wCWetGQ5YmUgcOXJMI9OkyzUk39jHk
dqf0EQd5l0haAi4GyJ1dCogmukRJxWsq7bsHXYCVVLmUKQ0YpVIaIg2+3dMune/6gVUR1dQYM3ap
0qizbtwzsh/A6scNRhQzutEXPd/7pOx/9tsO0MifEK7liaEJG84rdGhMqtISu2qFzETjf05kl9t7
3rHnRlzMMNMkl6tXmX+rwEXi5RiruQ5UDOemWdBeD3UxXlaOcuPtguajeESrPhFynnrg+PpDYqdp
uTyZgEXMce1UMk6rEYYcL1D3Yit2WNl4q/QSE9lkQXidw4RvqHKuSTeZqouMCD+0K2vekkBq70tM
qmvwGn3mSWbkP07lpXtvYZ87Fv+971wqG5bLKedx1dHbxmZOby+77cmX8qj1jP9oatBtaiwHEx8P
ixUw673JnoBxlQsRxtEiJE7K+qAsAsOUR+v8AMINZ9Q7089AgOeNJWXTj3+L9Mksv9pKDxmC0jQZ
/4r4dKjDZlLn9/+aG0LDzAV/pDyxMeCNuU9AZ05BhZxhxDyVh/Eus9Rt8X+KARvGCosg38ORDEQb
GJCWWbAa+dJg0HbWC5CSHUjtjjF84GmufT/znddnsPdomV0M+SCyep3rQH2epf1AOjJeKqH597ZQ
TObaGXSRaWY/OHaZTDp2a/f0vF3zyxqamFxu5jEABWTA/NYlUj0PekIGN1GqVypl0Bkde9hpQ50O
oWtbJcWuPYb6IlGc3FU/PXv1PhHwfdR4anV9+llyrmX/Y2Uxe0GJvTgvcSGUF2D8HDNrljCJ39Ub
t7D+PqAA8oA32Nd5bvgvkVWege9fUU/c1kp8ry3dkzLcdBMq26EWJMz6HC0hqSunRZRBDzxKRCRf
yXByqzbEMJKh3NWuyB1GrXEGnsI2TxMOiOFxwA3jnqLb30bnQITFVzy4GKMi6rwCfNWXf/FD4J92
ENFiuDtjcGC5wkhPyD8vFLChhC0gIUa4G9+5KHZD2cZh+MEGNSLK8fWxT8y+WC4z4kaNV63zIzD3
J/il9VT+lMMawJLP9tgzhq1eJkZbasMsxO3lMLR5++UYFRVQ7xWnxEMm7s6+es0q8hmrZBdWo9vn
Hyk+anHJy2vzqqYsnk441DZmNDb/vUYfXU6a4fMRxIlrVGkbEcKcCm0IwnK9yrNIR7Es0hEIFkm2
7L0VzVjwVy3Buw6AUSK015kXqBaB8hPq4PO3grYAbYKcb9NjFeBcMmAQb+/2YpJbgEMwVsHqaPCl
TSCO6yN0SfSlEJaYDV+hBd/bmWl+pWmd8hYORAllB+VzI6uLgEc/2dGz1q6ZkKsYiywwo087Uuz2
8WDJdIImFnHNP89NgGl2HVjYn5B5vDfv8MZrOUpI4Z5Dx/oFPuZ01koV0B0PhLRgrILoHN6sY6jl
nFPTaTE5BNt1nPU+9TnUYbCuwshbSHdel8lhATFp2IVq+58Yj0OCtiOw7sHg7DepwR9aMbC0sLfi
GMnMmj/nQyKO+NTSBglC8BG+D6wy02A1NpDl9oLmftM35ewWK95ba1aIj3YglqLmjgILbwmPHVfZ
OuFsU6deyNunvny2hwl7q28RgETbYBIZIXm1oEgm31RguMaTyAfj8Tt3RbwmVTH/M/3v8oI89UpP
3EFvstEDBdqowV+/I4SdAg8joPHpa332S+CSgR88IT7meZ9juVjJv4oVARGUbB5zM4VZfo/EztVd
ubYiEAirQ0hReNg5munVlyN+rjatxhwOnzoO7Y+OTwvEkDRVos39HIOKRgJ3dRwNDg5fC+9Srogb
EYCQOjkcwFitmtgzkt5C+UA4n0LJwOceAAWYG15/58Djk331U9Q2Qf6XwUpe+K/TBfp3dofAeOZD
tiiBW2ld34SHKzCNOZgxr8Lw+3pZNN/DVEwbC6EcV2brxg/84NwRU+QnMXXsWG8pccx62waSxtcW
EMSFlXKQcF8tBdak+ZkMSaktdp+TVgGPCrzxibxOXI2MUtjZ1TunebD0z31bi2ViVRgZtQ+4f63b
z27XbKiz5wNq+ltpLXHTgyve577lQQDox5Va5nfsJlwpE6mPB4a2uAs7xp14dpiyRWvtB3xn0vGA
rE84qOIuVOOiCK3uO2Xrvbunls9SP0bR2r8pUGmVoF2qiY5SG3WaKjEwvBD6eV8CvtJWXEMLav5J
fiiIv/dfX3NrVjWClcAo4WK6Ba0YwOf9l9LNyBO6vkyxWvUBsD5nEq4FcfqmIHhPgj5QY/FZYxo5
kcGSzv1qpsi8lDAKN7RcD9PWrEAqlVDUM4WWL0tEEDCg2i7q7IYh/TqOUNyW7t0nmuqi6ahZKSOj
ncsOWReb9NmDKd+6YgcjhF3uddLbV8RKeoDW0c/PpkzuHwDfrGAsK3ZG0DlecKwNXfKsuGpRimlF
PQb70tqb+gn9SKxIKCGxf884TWu96CzwG0vbD6SQ8KB8mkTt0STddKmAWM2mICl6gJiTGG4St5tW
4OWU1x3sfLBt5XNO1rUsc1/D34IIhkwknIyIMgExZ9fezavRbLEc0F3KJVaIGEkl30Gtd1AhZckg
3ddZP0nqpUsSE494COjRUFG7EUzAu7OR5E9hJ61dY1L7imrGWJH9NS+RZwnE66DcBjz7JS/CQ4vT
1gl5lFdmLPl5idoMfIUNUxdDzbLqU9/SwATzfkguSRf11NsWLe4CwOpndu8M225akr38qfFi8SN5
8zKFFxJ447eeDS7kgNmPeOOGfLTn5UtUrtSLjXq1xCU2h+8HAhppN/EvgwS1z3dsQzN3OE4zI9AF
cigJnvfC91oCc3eJnEhBUSuQKjuT3pLcQpG4nG+39oJzrwC0s6pgwLwelBffM3Q+X77zmdNSxgJ3
S43qGUloAm0XQM2aOXZDKct8FnTGFUrFcmNib9tqhu689L+VrHrocnQESiIb+YxqRpIvb0nNtkK9
EhxTB4zjgrKvoAGx88AQguWSY7sbqIt/xMF8q60Urka/gnQbSA+cp/iDLPIKTcVa+Q9/AvWjutR0
8CfGYgNKZap5k+e8e3PsCEYzSWhj8ojfXKSGKa2amznYZWfy63FASNOnH8+4P6ewCjm6K9LBe09Z
afKf0wrL5nvjyMPtvUfeVcmBf19+B6xSjNsi8xDmaLfL498uojWx/KSZ/uBUrhIW6w3/1VRLV6UI
PFqWh7cKRLXaM4av325JRwFaV08iSjzYUypbXUPgWByHOi7BwoTFrB+ApNsOJ2dPqyF4D4x6gYQt
2V5SFWPxB8NrP9IGu9UmeU6p5PPtgNE3cyNEVdVfqrUbpVZQCq7OorX3GtYgTS16jx+LLNK/MtwC
7g4m41W9qNpzGefYjzL/QTV/Hpw4VAbkXbPEkwabR/jruq9jwAk2Ygynw21w4kiwGIGk+4fg761S
cZf5SZ3+zcGUVxR+LBMpAcvCv+6WZ5f3/ZlP0cywKRaVPOtefdODUc0QxDHRpsc37UZxllfTbfRV
HSLTSnShpYSCtEKctlkvmeu2YDEkUTjCtt5QNilBXwkBO+na85OW0g0x58dr/3PYmQwaNVLK7Qvl
rN1Y22i7pMwgU4PkQ3dxiikiSj3iGZqCzgf93Fkgx9z0Jq40NFQB+TK8Vx2D8HU1LyvbXxbjrFKY
4vqv11Ab1+Br47Vv3Gn45n7hIx1mRBjZdafsRtJrfe6/ll0APd4TVEQ/pqdtg4zqm+MgZPt1JvYu
Oaw6TwArsrDeuiEfjPgDuUqCHSqqSD2umugJYh0DVJBKOK7cebqnL3kp7FI2+uqBSwaDA/5ODePe
9kFEgDa6fJQZXlanA9KWIP8VW2kPtRQ9+ius8J30gkQ2rQ1WYgYTNwzjJtYR6xdct0H/V4FKNVmb
dicZR+awRG7Mr0t6Vqps7zp/qlV3uOBf3bswFVzKRAWwoUdGqOrZLzy5ZtH8uU4OsY0qLtHJSCMl
pwYJvk+s9Rj+e+V8metyItpMckHeb+4A6JiOLusYMO4Z7p1NhjtBlF9ZNXqXpGh3naWoDy5h7g3l
rNI1ia+LrRKBE6wJ06eYbAVSJLxPzwlq7QFPrBeaejoQfYAnyLeJ9w+Oq4sZ5mGoOiCSdpUUrgeW
BA/FxrUWJnWRs3XwBG9VI7Ttg13CwpbQrkYFkbmo7dfq0A16MlJLpXcWb7bu0unaX0EakKB+dTV+
QTfpEbheAzGVkBdRdb8HEzMn4GRhHsMW1o3KH0mCVeLq0fC3xp2rAzSNZFooNGYkDZTTX80PWHeV
77MFS+LmZGI4/DhAYlxEeho2XpqiriGzMJCqv/P3xf7XjPC+nDtk0HmREYW5asxLmiFaEICWEPU3
JgnRZIjLfP1FBgt4H+WZZYLz3rJdjXZmABy4xn6YSTfCbjlLj/ODTmhVdiyy3u45RxOa69l68ENv
4ox1bWMp807c64tMVZYFxkjQ+2uoVoX72G5qXRg1yhh4eCLRe5cnVQYot8VwobqCOLdSR1aUExzH
q/2UTOKkmpWeUCN6lJy4x/kKRg+7zTmstYJLn97W5qeB1UNrHKi5hKGcB2eXfNWGkPKqEK1XInAY
U6hYSaodB+26xZthWEtRxiIlTP6KM/OXx31RA4yZnAoYQoyAhPAa6zaZQtDAq3ZH75mO3fBhpiw+
xMLeZdMkBbNpV8ICwI5McvSB7bChcOntRHPGB3g712Ovl3dO+NFT8cfyVvpUtcgAFtR3Yq0WE+jC
P4WVGFIJgZs/FXniEnblsRpfmBBtbXpVc58gEWqZqx8JOoZVSlQP7lu2UWLkCPdjKFFL+FVVb3RQ
jz9jIqr454Urb7ot/tYCre9NmqgLdykKumoGInv7FsdIdC/cCC1W3wYNuDxsWb10jWTT6LZDNz+n
65wQgzCO9OGMJlf0z5/BvUk2kUpxz4Q5algeHObb5UH5ujKg4pC8hJpuRs7tED3m2iIsWA/nY2TR
qwpm7XOpFRDIex/aOFaFfTJKQLIoUDDulP4CBnvptdlVEMkxr9csiokuoiUDc/v8KE4onETCrrGY
QILfK/EN0reGIEDYuCAQ1oSSnjexuScEl/THGuE9ya/tNIWPZqnvYwI+WYiVguuXfU2Viko3KYn5
3ye6NQt7PnM6g53RIeNdY2hFkb9ZhdW9cisdh9+7hFKWuh/Mu2+CDi12u5L6vcR3aG2e54p6QCR+
ZIztBoSSLi8J5riSJ1U0O62qAinNM4jLqzhX0bebiz5QOL4r6pr10YcLgvuOV9B1tV3KJ4FgBY3Y
BPwzkAo16/PC4GKEa8rjosXj6OlwsYpH/ixLnuG8XWdg2sLYMZXgg5B+HsZ38cy38oQLIL8wmUhf
D7ncKXwJTx3g8FIWcYCHjGKKgC4fzyNGgk8LmSbfBozTn3ScE2ZbdM5lx4+6NLIy/8XzFSr+geBl
/Y30cMiOwtzQuHq8EGdVEHO5oRNIiCUj3aQa/p9qcfOaAEA1fLShtcmpBAoxrhy05zT0Ce4rvutp
3F5qd1IGQ18o2JRq/cfFM9nO2s4/PvmVaVc7fzkJ/zNzsrD8R5TYBJfO4C7ELhfT12GhbGn4XJPg
x4AtHUoe8Cor3Hl56N18Vm3RjDxoRyDLH8Qzj6IjnP989gvJJX6pJFNAYj3/8LDIKINV4m/9Kfus
VOWljm4vZAlwwP9MmPbsxoipNJCyRB/I6dIfp0eHdUnChpNepESs2su9XYGWTstFKeE3xCEIy/uE
beVl9eN1ypjtQ+QjCI98ECQWM3C/rElF6VALYhPCPNltjDYaOgM1bEXc/dtvAyX3HOu5ke7n389N
tYhS3LfTMngA2ORErsR6Slec48LdnLkH6arVDHqZ4zKkHv6/BLIfdvHsdSPMMnu/tDnMyeP3CQlC
MqyF1vrtWh10nUmx/IoAHB+z4NFov3U+Op33K6+dKO8Ld7/tIdd5Lp3JuaohLxBBVxRc67t9yvDm
aLVxIQmtXOfHOyoykGGAJv8vxYStj4Bpi/u8uSRg99MzEat4MivtgeuGYjT8hc5IOoGqJkPCBbDO
G4HD4jfZ/PGM7/xus3y4tJlPH+oqzXjcNLwT5WVX7Hhjo+D9QwCKJW/bJvftKb1aKux/qmRDRCDI
HDW7Suf0HIiJtrqJTSOkfAVm8Iq/N/SfrKctDUQm9tkxJ4ySNx+yuMfZF8wcFQc1iCjyeWXQr+3b
xhBfEuLAa8YvhR1V1S/HCH7Y1hwe0aj+Z/wz7Egc6Q9leLPyNUZ2mZ4rHAATLPu1CRs9bFWvRhFW
DQOS8bi1nXahxlb2LealTnvFnCAzyECaI0TyPKqi05aKkO+HD8eqrbxrycWjPQPs79DLDWBELoD7
fnBE9KW4UPzSqw3oNi6Xc13EoS5iCEs6HRCixm3ayBzNTMagI4Uoe675/tu7Jz4NulnWfatDVMGx
qMFaaQP/IzpLnhIw23GcZR3iy8FJtfQunx1jjmMy8ViFkEc7mPHUJqqrUCXofnqzroUWkE+jzMw2
kZJxvOFNrCuBdDI6/xbRiX4LI9OB59So7MHConNZ32M/L5NZNfSjVmKhxyiwKhKYLhnRpUW0txba
BE+X5Y482wTnhLmJbMQXWrkJx1ULldGgqb3JUjNcnQx/eqt4h4+IDAxIMg2y1CMxMDj6VSO942sZ
MmfwoPM0YN8UdieTrxkGN+iFlCdplyXA7Qo1mzMFF13x//tsmBbNXtiZAHLe/84iCZsfegty9wZf
qxZnfswgr2sPjJDx2R199O/gCtYnw1EGylpUEKywajfR/F+JoTnzpTmkgV6hduGH6INzml7lhllT
bJ5CJl29uwSvWY3CJw4S9qe1i/K4h+6BtS6NVGm2svIORDdi4LOST44LUP998Y7Sv2qEfr9GW57i
hLlp1o93e8idEFipHcTanW+i3tt5euwmf2z1BQ8My8vdfcC8rA3psz/JxEYEf5B3pSXf9R5cKNAB
XwgKgqbGjqHHYCo4VF7l0G9f4Q15+QpspGyVEtzY275xeBQd6o8OyoPTmRTxx3fDFTywT0r2SvQ8
75C9XzVGRlyy+N2ZpiT7vuNOxdvMo6XX+eZg3yHXxTHtEMJiqS3kaJzNk0YuGekoVCaPw4iYJKnp
Xgv2RZqnWcKI6Vvd92Mtuc/PFmOtV5WMokHqA1hsdXCcESz40frpL3TBJn6pR3hQlQhduSpyPVoj
yyVTDFYoqyhCqV0rboRSo+J+VQIrBHs+PzTPJIjroxAp4x+r4Y4SUmzBOD8Ie4DCStVaeQ/9q5zc
JmLkiiN/NmWSNjIpWlQNTrYBfkbChaH1X34Skki+ZfUrSVcVFSJQt5TaGqqrRhqgTG7K7thsho+y
cnZm1VmZPlcO5UKOh7STOIPsbh//RyZ8iEIKlKaQvIbl125JuS/fcFflrRuXKFUSiihAJod1o1Wt
xlN8SnQrCCouHUf6acJojv5nH0A2BQRFb0wAQfpt0qloE8A8TGu7tQVZJIUdX6c1w0xks1sfs5CV
H6Eaw+dPU0vhnN9DeImHP03RTpqcENXszaqyvjk3A8F3vGL2v91rQMdfhCHLg5dXmUeuLYFWtzgq
+sPE65SKrofQIXB6ajMVbwZfgSZelQIvrHQu3pKbJyXrYqhffSpHdvkLr6DKXzTd9flU7PSHkazd
1M3LcwtsPj09PiiUuHk6eTwZIFR9xdRFQphj3Mylz08b4KdKkdmKr0Ymp8RODv1qnV1lfTwsUzl3
SZ1Ldev9UU+HkMNQUMCcZZlOencgtSev4YnbXq6aAGM0Vxi623srCWfw6UIBRcQMwKUGmC1FTRnQ
Np+sDCRcCRBnHg8SshHqArJVQYE8QTOkSuRC4X2ii9zxQVwOLJIlcwh2ZL/+AjPW6W7LMQ1zz2qh
+Bw/EBtVylrN3+NUQlrlTtRfNnHAkBipPTlLiMkxDmRwnXTUExc1P1UZbo6bVofCkSQ1gedXry3T
mZkDucY2ZIJGKsTdv/vvfE2d2RA4OTPqJb8uKFYqGhrL3/Qn6NbGZatQkOVSvzsHGpLLxwQ25+Qo
KsjtG0+FOP4m+2DRpD/Vwd7l/cNIHyIrU73691PViBEVKzD/t9/bPjEruzg6EgFF7/AawIVau5oA
IJewl+FqbMNQ5Yq2rdP5LYVHuRjMwIpVQFCty5VlUTGr6FEjMpLmgcHyEXrvqQGaXbU628SsrtIw
JPsx4EjX7Z2xouhQh4yn/+h0NrerDu/OiC+D2+49fiGIPwSBMMJjRJQbe7TlhXhU1tWXXq3C4YVu
m/9/CVTEFhTRmH1pEzPhcu5NPQEeM5T73q+7XsoVefQ5WxnuNKQEDqAh3fohPkeOLdFXgmKa1y+f
oMZ4y4AhLKbvNtvu9pduvLv+x0tVtZwKlTxyGaQPgZca6o9bkh8HCf44HfOC4WxsxjvbfamHRYpc
WH0MLVyvaQBE/+AX2UIdyglvcIr4tI9FCmqSyjEtCJQfUDXKAZs6790rS10x9HjUTP29eTl63L8D
CJReBM70/tE2FK0bMiXVt9evJut2P4iAuaQr7zzD4GTMHTXIicd8XHvjjPcSGGlPvhflOIUS6em3
FJkXESJrDpsfGdzV7AXbWcY+0wYp6yKqAfpNGcuma+KZGzFtD7sx6PbVTjeXxvB7d8HBWJJkAEEI
6Bm8l533JJE+YrU/6P3CsfpKxPl9mzRWU7M9WtG/tXAEQbhuxIesS5pj0+gbhtfEpfWzRzSRPNJN
Gx2+lX0SlMUSYKvrvz8q1NHwaRVp7XEGX1htLajidrpFywYAQ8Rwe6w9pkUR3wZHnfgernB6lnag
GLGgCVjFiLnRjnLC//wHiCiIUjFup/ar+JiqZLgSgY87TynPe+8CjQm/ldT1lAPCuJORTVrZX3gn
UjPukuq9NQLWZMamKSs0lX8inVLc/zdsxDMF/gPEcL8ok7nP05vjKlNfqAhq5/zFYNqw/4t/35U5
qivhnl+s1xjY3LABo0SUSVLsu+UZr8pFYCH+jO3YTMZaxOAFVlD+hREyqxycMlORtUIKKDApks/6
TEoAbNL0DHFId+Lu3QzxGcupuN59jBpPnS4p7YLLldhzlTFQQKbj89WK1LjHaWqjmjql29ilKSXs
RcP39NLyr+BwernvaO/kYPsm60UG5Ujdjx8GtoX9dYyN23LpjzB6evtViOlnvXDThEIovy+6jLQe
rU7zxUXHkuN3bx1y4zZFNUwPgby5jeiuCbsX+mV+4l3WFmw9T91dVD04h5XlLLkf/bzVpBuSWQIp
x0MnlxFzCp61XdSn1cPoSkVJEv1jhNDG+w4pPYEBYbxsGmEYQXICWF+dFw4WwVEFudbXZjHCZOys
l4jYGLVjiNPEjleOdOzgI5wp5gpn/cOiz5pzL/jcgGDodKkr8wHxpQbMHV6B1K8bqvudvWZu5Vvm
yBZkEg9UdR+r0bbKSJO1c/T9bJrGThZuKgaC7jZ6/ygZxI6YT7a2EnSH9dGLSLO7kNkz+qrl1Wzc
/INRpBqkiveil86OJ8RKKXyXIuDiCB/yHpA2LbfID2J5dpwlE+GeUBggmIqkNfXYgw7xo2j2DoV+
Un8g9Miu6gfQL26PIUbzEOVo3XkQ7Hi4IE4qnHA5T/Ku1Yc58plAwJinFY5oLpo6D3w+iG4rk2JL
avyTNswArSPugKhz/nMeuBq7YRLMSxXj1XeNe7oP0F0/jvEiKnedyCttQd8zST48o/Aso9P2cvE7
V4bGISgLc+IfAaVFGvoPthSdOzQ3KTm4WxN2vukS9ZRXXfKlQWZDoLNaXi8OmAzLJrabfBIPZl4j
zMwttm17rgDQj9mY+XeCXQxeXTcf5wQGFPRZ0GuhcrjUQeJF6LJijBrZX+nL/f/gMGZY5o0AQusK
sGnsovQaK9NzaRk7dFz3Rs4HTL0/4hm9h8UXkNCs3WEd9OhUh1engYmAkQugpT/rcbQyBTyQTO7y
7PTlRPAO//PaslcrilMiBphYb5z2llFgOE7AT/2MEodokVORMERTyFUxqZFVlQm5J33bRuHYcaaR
oLJpZwVhIIcqBWM6BUt8DtLzfNNKFnC/fbNE0eJkedDrA0STrzuYh/va1xHNPBzdAe0csvuOiwZr
zafJBENOrmU3gZsBenlFDMVBr6NeFa9L/ZqZaHm/9KGCRuw1w/mwGY27rzMl00wZz4QfrqNufdMo
5asT9l8+6p/Bjbh5r/pp/dAm9m0ZciFThZHQosjanf5jPGiDIGGrKnnzPCkGnV89FJM4kSlkWzP5
3mZqS/0NXMLqRYPFTQQIry96vLE7RrrBan+UvvQwuU4dzR6Aeo9kjIMdN2UXnclReUhMd4Ypc9mb
hw2pi2pVkrQ1uIkqN8XZ03ryhgMdFeqMJJPLduGZ7wh0Zh/SJlBqTZFpzsm4oHw8bSVPl970FwS5
CGl9RKv7sb2ibHh5F1ni26dgarYjKCUVxiplo4r/g1oFjCKaGsYtTyCxDbtBQ+8Xd6s7vizirB1z
p0mPzg0VWyL8awAtXhwqSNHmQXg2QjqNYcMHUmf2CWTl7sph+JKLMBVU+HKp8a9aJGaqkZpqO+vO
UQJttLJoAXmM1lYWc28NdHe04Q49RKGexXxzVCK2uSS9D2Jl1oMlIJsgRKklTe6ObtceRqIG6Sml
ECVrOU/twhvt2wkowmGzq4fWa761wKJsDY7Mo2yf5D4bYxk80fs5d4CNyQv4u9u5FqJlZ/3ldqzE
vMJKtjBCgguhtCaQIQ7eFExaqBoH4hLoQVeZTdilvBVJM4l0HWUS3FSsKGGWhV1Ot51E8lbSripu
ELm+m6avCYRBL95NEprptyXiY5EBVI7qO+AJedG9plwtp3RqP+21IGhwtJGdbbY+u1iO/yRa8Uft
x9w6AXaKt6i+grWrx0nPMz4WsNWtx8UJA28l7ZVV5WGLndVLGmnD6RqIo6f+1bN/LumrR4PLpaof
i05gwDDpedvefOO/MED8fD5yIL/LSMEK1vUbZ0eW/PPSe90MGK9n2AKcLomb6z6WEpHorwZHy5ss
cxgCWI1MziQKwaK+cJh3J+eh+dOYZ5ibOq6gkdrFWID/z+OUSPGojnf7MxOLtEYbsUOTDzZ+qBQg
om0bRR/Ro3Rwho4TnX7PmDzho/LT+Pi5fjkZoX5oxRHEkjypXZjTizO1JV6u0Yo5lQh3IAm3TX9H
DhHP5W+dkYrmXldhhpIXB5MQxjvgJiXvc2soHM4Q2cm5nyeXJwPY2Ny58H/L8lBx3H5kQ9XX+ulU
0JIYVTmqgcTEh2KP+yXcO3rpmxSh2lpafKCwPiUO6HTz0ak=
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
