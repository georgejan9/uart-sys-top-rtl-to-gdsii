/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Fri Oct  9 12:56:10 2026
/////////////////////////////////////////////////////////////


module Integer_Clock_Divider_1 ( i_ref_clk, i_clk_en, i_rst_n, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_clk_en, i_rst_n;
  output o_div_clk;
  wire   N3, o_div_clk_reg, N43, N44, N45, N46, n31, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41;
  wire   [7:0] counter;

  MX2XLM U43 ( .A(o_div_clk_reg), .B(i_ref_clk), .S0(N3), .Y(o_div_clk) );
  DFFSX1M \counter_reg[0]  ( .D(N43), .CK(i_ref_clk), .SN(i_rst_n), .Q(
        counter[0]), .QN(n39) );
  DFFRX1M \counter_reg[3]  ( .D(N46), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]), .QN(n40) );
  DFFRX1M \counter_reg[2]  ( .D(N45), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]), .QN(n41) );
  DFFRX1M \counter_reg[1]  ( .D(N44), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]), .QN(n38) );
  DFFRX1M o_div_clk_reg_reg ( .D(n31), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        o_div_clk_reg) );
  NAND2XLM U3 ( .A(n23), .B(n41), .Y(n24) );
  NOR3XLM U4 ( .A(i_div_ratio[3]), .B(i_div_ratio[1]), .C(i_div_ratio[2]), .Y(
        N3) );
  NOR2BXLM U5 ( .AN(i_div_ratio[0]), .B(o_div_clk_reg), .Y(n19) );
  NAND2XLM U6 ( .A(i_div_ratio[1]), .B(i_div_ratio[2]), .Y(n20) );
  CLKINVX1M U7 ( .A(n20), .Y(n22) );
  NAND2XLM U8 ( .A(i_div_ratio[3]), .B(n22), .Y(n10) );
  NOR2XLM U9 ( .A(i_div_ratio[3]), .B(n41), .Y(n15) );
  AOI22XLM U10 ( .A0(n15), .A1(n20), .B0(counter[3]), .B1(n10), .Y(n26) );
  OAI21XLM U11 ( .A0(i_div_ratio[1]), .A1(i_div_ratio[2]), .B0(n20), .Y(n8) );
  CLKINVX1M U12 ( .A(i_div_ratio[3]), .Y(n11) );
  OAI22XLM U13 ( .A0(n20), .A1(n11), .B0(i_div_ratio[3]), .B1(n22), .Y(n6) );
  OAI32XLM U14 ( .A0(counter[3]), .A1(n20), .A2(n11), .B0(counter[2]), .B1(n6), 
        .Y(n28) );
  AOI2BB2XLM U15 ( .B0(counter[0]), .B1(i_div_ratio[1]), .A0N(i_div_ratio[1]), 
        .A1N(counter[0]), .Y(n14) );
  OAI21XLM U16 ( .A0(counter[1]), .A1(n8), .B0(n14), .Y(n7) );
  AOI211XLM U17 ( .A0(counter[1]), .A1(n8), .B0(n28), .C0(n7), .Y(n9) );
  OAI211XLM U18 ( .A0(n41), .A1(n10), .B0(n26), .C0(n9), .Y(n18) );
  CLKINVX1M U19 ( .A(i_div_ratio[2]), .Y(n12) );
  OAI222XLM U20 ( .A0(i_div_ratio[2]), .A1(n38), .B0(n12), .B1(counter[1]), 
        .C0(counter[2]), .C1(n11), .Y(n13) );
  NOR4XLM U21 ( .A(n15), .B(counter[3]), .C(n14), .D(n13), .Y(n16) );
  NOR2XLM U22 ( .A(n16), .B(n19), .Y(n17) );
  AOI21XLM U23 ( .A0(n19), .A1(n18), .B0(n17), .Y(n30) );
  AOI32XLM U24 ( .A0(i_div_ratio[1]), .A1(n20), .A2(n39), .B0(i_div_ratio[2]), 
        .B1(n20), .Y(n21) );
  AOI22XLM U25 ( .A0(counter[0]), .A1(n22), .B0(counter[1]), .B1(n21), .Y(n27)
         );
  CLKINVX1M U26 ( .A(N3), .Y(n23) );
  OAI21XLM U27 ( .A0(counter[3]), .A1(N3), .B0(n24), .Y(n25) );
  OAI211XLM U28 ( .A0(n28), .A1(n27), .B0(n26), .C0(n25), .Y(n29) );
  NOR2XLM U29 ( .A(n30), .B(n29), .Y(n34) );
  NAND2XLM U30 ( .A(counter[0]), .B(n34), .Y(N43) );
  CLKINVX1M U31 ( .A(n30), .Y(n33) );
  OAI21XLM U32 ( .A0(N3), .A1(n33), .B0(o_div_clk_reg), .Y(n32) );
  OAI31XLM U33 ( .A0(N3), .A1(o_div_clk_reg), .A2(n33), .B0(n32), .Y(n31) );
  CLKINVX1M U34 ( .A(n34), .Y(n36) );
  AOI221XLM U35 ( .A0(counter[0]), .A1(counter[1]), .B0(n39), .B1(n38), .C0(
        n36), .Y(N44) );
  NOR2XLM U36 ( .A(n39), .B(n38), .Y(n35) );
  CLKINVX1M U37 ( .A(n35), .Y(n37) );
  AOI221XLM U38 ( .A0(counter[2]), .A1(n35), .B0(n41), .B1(n37), .C0(n36), .Y(
        N45) );
  AOI221XLM U39 ( .A0(n41), .A1(n40), .B0(n37), .B1(n40), .C0(n36), .Y(N46) );
endmodule


module Integer_Clock_Divider_0 ( i_ref_clk, i_clk_en, i_rst_n, i_div_ratio, 
        o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_clk_en, i_rst_n;
  output o_div_clk;
  wire   N3, o_div_clk_reg, N43, N44, N45, N46, N47, N48, N49, N50, n22, n2,
         n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60,
         n61, n62, n63, n64, n65, n66, n67, n68, n69, n70;
  wire   [7:0] counter;

  CLKMX2X2M U34 ( .A(o_div_clk_reg), .B(i_ref_clk), .S0(N3), .Y(o_div_clk) );
  DFFSX1M \counter_reg[0]  ( .D(N43), .CK(i_ref_clk), .SN(i_rst_n), .Q(
        counter[0]), .QN(n65) );
  DFFRX1M o_div_clk_reg_reg ( .D(n22), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        o_div_clk_reg) );
  DFFRX1M \counter_reg[7]  ( .D(N50), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[7]), .QN(n63) );
  DFFRX1M \counter_reg[6]  ( .D(N49), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[6]), .QN(n70) );
  DFFRX1M \counter_reg[4]  ( .D(N47), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[4]), .QN(n68) );
  DFFRX1M \counter_reg[2]  ( .D(N45), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[2]), .QN(n66) );
  DFFRX1M \counter_reg[5]  ( .D(N48), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[5]), .QN(n69) );
  DFFRX1M \counter_reg[3]  ( .D(N46), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[3]), .QN(n67) );
  DFFRX1M \counter_reg[1]  ( .D(N44), .CK(i_ref_clk), .RN(i_rst_n), .Q(
        counter[1]), .QN(n64) );
  OAI22XLM U3 ( .A0(counter[4]), .A1(n34), .B0(n40), .B1(counter[3]), .Y(n14)
         );
  NOR3XLM U4 ( .A(i_div_ratio[3]), .B(n35), .C(counter[2]), .Y(n36) );
  OAI21XLM U5 ( .A0(i_div_ratio[5]), .A1(n11), .B0(n10), .Y(n34) );
  OAI22XLM U6 ( .A0(i_div_ratio[5]), .A1(n68), .B0(i_div_ratio[6]), .B1(n69), 
        .Y(n3) );
  NAND2XLM U7 ( .A(i_div_ratio[5]), .B(n11), .Y(n10) );
  AOI222XLM U8 ( .A0(n42), .A1(n68), .B0(n42), .B1(n41), .C0(n68), .C1(n41), 
        .Y(n43) );
  NAND2BXLM U9 ( .AN(o_div_clk_reg), .B(i_div_ratio[0]), .Y(n29) );
  OAI32XLM U10 ( .A0(n31), .A1(n35), .A2(n30), .B0(n52), .B1(n29), .Y(n50) );
  CLKINVX1M U11 ( .A(n58), .Y(n59) );
  CLKINVX1M U12 ( .A(n50), .Y(n33) );
  AOI211XLM U13 ( .A0(n66), .A1(n53), .B0(n59), .C0(n60), .Y(N45) );
  OR4X1M U14 ( .A(i_div_ratio[1]), .B(i_div_ratio[2]), .C(i_div_ratio[6]), .D(
        i_div_ratio[5]), .Y(n2) );
  NOR4XLM U15 ( .A(i_div_ratio[3]), .B(i_div_ratio[7]), .C(i_div_ratio[4]), 
        .D(n2), .Y(N3) );
  CLKINVX1M U16 ( .A(n29), .Y(n31) );
  NOR2XLM U17 ( .A(i_div_ratio[2]), .B(n64), .Y(n35) );
  CLKINVX1M U18 ( .A(i_div_ratio[3]), .Y(n9) );
  OAI2BB2XLM U19 ( .B0(n65), .B1(i_div_ratio[1]), .A0N(i_div_ratio[1]), .A1N(
        n65), .Y(n15) );
  AOI221XLM U20 ( .A0(counter[2]), .A1(n9), .B0(n66), .B1(i_div_ratio[3]), 
        .C0(n15), .Y(n7) );
  CLKINVX1M U21 ( .A(i_div_ratio[7]), .Y(n46) );
  AOI222XLM U22 ( .A0(i_div_ratio[7]), .A1(n70), .B0(i_div_ratio[2]), .B1(n64), 
        .C0(n46), .C1(counter[6]), .Y(n6) );
  CLKINVX1M U23 ( .A(i_div_ratio[4]), .Y(n13) );
  AOI221XLM U24 ( .A0(counter[3]), .A1(n13), .B0(n67), .B1(i_div_ratio[4]), 
        .C0(counter[7]), .Y(n5) );
  AOI221XLM U25 ( .A0(n69), .A1(i_div_ratio[6]), .B0(n68), .B1(i_div_ratio[5]), 
        .C0(n3), .Y(n4) );
  NAND4XLM U26 ( .A(n7), .B(n6), .C(n5), .D(n4), .Y(n30) );
  NAND3XLM U27 ( .A(i_div_ratio[3]), .B(i_div_ratio[1]), .C(i_div_ratio[2]), 
        .Y(n12) );
  NOR2XLM U28 ( .A(n13), .B(n12), .Y(n11) );
  CLKINVX1M U29 ( .A(n10), .Y(n8) );
  NAND2XLM U30 ( .A(i_div_ratio[6]), .B(n8), .Y(n45) );
  OAI21XLM U31 ( .A0(i_div_ratio[6]), .A1(n8), .B0(n45), .Y(n44) );
  NAND2XLM U32 ( .A(i_div_ratio[1]), .B(i_div_ratio[2]), .Y(n38) );
  OAI2BB1XLM U33 ( .A0N(n9), .A1N(n38), .B0(n12), .Y(n24) );
  OAI21XLM U35 ( .A0(i_div_ratio[1]), .A1(i_div_ratio[2]), .B0(n38), .Y(n18)
         );
  AO21XLM U36 ( .A0(n13), .A1(n12), .B0(n11), .Y(n40) );
  AOI221XLM U37 ( .A0(n34), .A1(counter[4]), .B0(n40), .B1(counter[3]), .C0(
        n14), .Y(n17) );
  AOI21BXLM U38 ( .A0(n18), .A1(counter[1]), .B0N(n15), .Y(n16) );
  OAI211XLM U39 ( .A0(n18), .A1(counter[1]), .B0(n17), .C0(n16), .Y(n21) );
  NOR2XLM U40 ( .A(n46), .B(n45), .Y(n19) );
  CLKINVX1M U41 ( .A(n19), .Y(n20) );
  OAI2BB1XLM U42 ( .A0N(n46), .A1N(n45), .B0(n20), .Y(n26) );
  OAI222XLM U43 ( .A0(counter[7]), .A1(n20), .B0(n63), .B1(n19), .C0(
        counter[6]), .C1(n26), .Y(n49) );
  AOI211XLM U44 ( .A0(counter[2]), .A1(n24), .B0(n21), .C0(n49), .Y(n23) );
  OAI21XLM U45 ( .A0(counter[2]), .A1(n24), .B0(n23), .Y(n25) );
  AOI21XLM U46 ( .A0(counter[5]), .A1(n44), .B0(n25), .Y(n28) );
  NAND2XLM U47 ( .A(counter[6]), .B(n26), .Y(n27) );
  OAI211XLM U48 ( .A0(counter[5]), .A1(n44), .B0(n28), .C0(n27), .Y(n52) );
  OAI21XLM U49 ( .A0(n33), .A1(N3), .B0(o_div_clk_reg), .Y(n32) );
  OAI31XLM U50 ( .A0(n33), .A1(o_div_clk_reg), .A2(N3), .B0(n32), .Y(n22) );
  NAND3XLM U51 ( .A(counter[0]), .B(counter[2]), .C(counter[1]), .Y(n58) );
  NAND3XLM U52 ( .A(counter[4]), .B(counter[3]), .C(n59), .Y(n61) );
  NOR3XLM U53 ( .A(n70), .B(n69), .C(n61), .Y(n55) );
  CLKINVX1M U54 ( .A(n34), .Y(n42) );
  NAND2XLM U55 ( .A(n35), .B(counter[2]), .Y(n37) );
  AOI31XLM U56 ( .A0(i_div_ratio[3]), .A1(n38), .A2(n37), .B0(n36), .Y(n39) );
  AOI222XLM U57 ( .A0(counter[3]), .A1(n40), .B0(counter[3]), .B1(n39), .C0(
        n40), .C1(n39), .Y(n41) );
  AOI222XLM U58 ( .A0(counter[5]), .A1(n44), .B0(counter[5]), .B1(n43), .C0(
        n44), .C1(n43), .Y(n48) );
  AOI31XLM U59 ( .A0(counter[6]), .A1(n46), .A2(n45), .B0(counter[7]), .Y(n47)
         );
  OAI21XLM U60 ( .A0(n49), .A1(n48), .B0(n47), .Y(n51) );
  AOI211XLM U61 ( .A0(n52), .A1(n51), .B0(N3), .C0(n50), .Y(n57) );
  CLKINVX1M U62 ( .A(n57), .Y(n60) );
  AOI2BB1XLM U63 ( .A0N(n55), .A1N(counter[7]), .B0(n60), .Y(N50) );
  NAND2XLM U64 ( .A(counter[0]), .B(counter[1]), .Y(n53) );
  NAND2XLM U65 ( .A(counter[3]), .B(n59), .Y(n54) );
  CLKINVX1M U66 ( .A(n61), .Y(n62) );
  AOI211XLM U67 ( .A0(n68), .A1(n54), .B0(n62), .C0(n60), .Y(N47) );
  NAND2XLM U68 ( .A(counter[5]), .B(n62), .Y(n56) );
  AOI211XLM U69 ( .A0(n70), .A1(n56), .B0(n55), .C0(n60), .Y(N49) );
  NAND2XLM U70 ( .A(counter[0]), .B(n57), .Y(N43) );
  AOI221XLM U71 ( .A0(counter[0]), .A1(counter[1]), .B0(n65), .B1(n64), .C0(
        n60), .Y(N44) );
  AOI221XLM U72 ( .A0(counter[3]), .A1(n59), .B0(n67), .B1(n58), .C0(n60), .Y(
        N46) );
  AOI221XLM U73 ( .A0(counter[5]), .A1(n62), .B0(n69), .B1(n61), .C0(n60), .Y(
        N48) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX12M U0_TLATNCAX12M ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module SYS_TOP ( RX_IN, REF_CLK, RST, UART_CLK, TX_OUT, PARITY_ERROR, 
        STOP_ERROR );
  input RX_IN, REF_CLK, RST, UART_CLK;
  output TX_OUT, PARITY_ERROR, STOP_ERROR;
  wire   RST_1, OUT_Valid_wire, RdData_Valid, RX_D_VLD_wire, RST_2, RX_CLK,
         TX_CLK, GATED_CLK_wire, RX_OUT_V_wire, \regfile_inst/regfile[4][0] ,
         \regfile_inst/regfile[4][1] , \regfile_inst/regfile[4][2] ,
         \regfile_inst/regfile[4][3] , \regfile_inst/regfile[4][4] ,
         \regfile_inst/regfile[4][5] , \regfile_inst/regfile[4][6] ,
         \regfile_inst/regfile[4][7] , \regfile_inst/regfile[5][0] ,
         \regfile_inst/regfile[5][1] , \regfile_inst/regfile[5][2] ,
         \regfile_inst/regfile[5][3] , \regfile_inst/regfile[5][4] ,
         \regfile_inst/regfile[5][5] , \regfile_inst/regfile[5][6] ,
         \regfile_inst/regfile[5][7] , \regfile_inst/regfile[6][0] ,
         \regfile_inst/regfile[6][1] , \regfile_inst/regfile[6][2] ,
         \regfile_inst/regfile[6][3] , \regfile_inst/regfile[6][4] ,
         \regfile_inst/regfile[6][5] , \regfile_inst/regfile[6][6] ,
         \regfile_inst/regfile[6][7] , \regfile_inst/regfile[7][0] ,
         \regfile_inst/regfile[7][1] , \regfile_inst/regfile[7][2] ,
         \regfile_inst/regfile[7][3] , \regfile_inst/regfile[7][4] ,
         \regfile_inst/regfile[7][5] , \regfile_inst/regfile[7][6] ,
         \regfile_inst/regfile[7][7] , \regfile_inst/regfile[8][0] ,
         \regfile_inst/regfile[8][1] , \regfile_inst/regfile[8][2] ,
         \regfile_inst/regfile[8][3] , \regfile_inst/regfile[8][4] ,
         \regfile_inst/regfile[8][5] , \regfile_inst/regfile[8][6] ,
         \regfile_inst/regfile[8][7] , \regfile_inst/regfile[9][0] ,
         \regfile_inst/regfile[9][1] , \regfile_inst/regfile[9][2] ,
         \regfile_inst/regfile[9][3] , \regfile_inst/regfile[9][4] ,
         \regfile_inst/regfile[9][5] , \regfile_inst/regfile[9][6] ,
         \regfile_inst/regfile[9][7] , \regfile_inst/regfile[10][0] ,
         \regfile_inst/regfile[10][1] , \regfile_inst/regfile[10][2] ,
         \regfile_inst/regfile[10][3] , \regfile_inst/regfile[10][4] ,
         \regfile_inst/regfile[10][5] , \regfile_inst/regfile[10][6] ,
         \regfile_inst/regfile[10][7] , \regfile_inst/regfile[11][0] ,
         \regfile_inst/regfile[11][1] , \regfile_inst/regfile[11][2] ,
         \regfile_inst/regfile[11][3] , \regfile_inst/regfile[11][4] ,
         \regfile_inst/regfile[11][5] , \regfile_inst/regfile[11][6] ,
         \regfile_inst/regfile[11][7] , \regfile_inst/regfile[12][0] ,
         \regfile_inst/regfile[12][1] , \regfile_inst/regfile[12][2] ,
         \regfile_inst/regfile[12][3] , \regfile_inst/regfile[12][4] ,
         \regfile_inst/regfile[12][5] , \regfile_inst/regfile[12][6] ,
         \regfile_inst/regfile[12][7] , \regfile_inst/regfile[13][0] ,
         \regfile_inst/regfile[13][1] , \regfile_inst/regfile[13][2] ,
         \regfile_inst/regfile[13][3] , \regfile_inst/regfile[13][4] ,
         \regfile_inst/regfile[13][5] , \regfile_inst/regfile[13][6] ,
         \regfile_inst/regfile[13][7] , \regfile_inst/regfile[14][0] ,
         \regfile_inst/regfile[14][1] , \regfile_inst/regfile[14][2] ,
         \regfile_inst/regfile[14][3] , \regfile_inst/regfile[14][4] ,
         \regfile_inst/regfile[14][5] , \regfile_inst/regfile[14][6] ,
         \regfile_inst/regfile[14][7] , \regfile_inst/regfile[15][0] ,
         \regfile_inst/regfile[15][1] , \regfile_inst/regfile[15][2] ,
         \regfile_inst/regfile[15][3] , \regfile_inst/regfile[15][4] ,
         \regfile_inst/regfile[15][5] , \regfile_inst/regfile[15][6] ,
         \regfile_inst/regfile[15][7] , \DATA_SYNC_inst/N12 ,
         \DATA_SYNC_inst/N11 , \DATA_SYNC_inst/N10 , \DATA_SYNC_inst/N9 ,
         \DATA_SYNC_inst/N8 , \DATA_SYNC_inst/N7 , \DATA_SYNC_inst/N6 ,
         \DATA_SYNC_inst/N5 , \DATA_SYNC_inst/Pulse_Gen_wire ,
         \DATA_SYNC_inst/Multi_FF_wire , \RST_SYNC_inst_1/SYNC_FF[1] ,
         \PULSE_GEN_inst/FF1 , \PULSE_GEN_inst/FF2 ,
         \RST_SYNC_inst_2/SYNC_FF[1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][0] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][7] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][6] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][5] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][4] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][3] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][2] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][1] ,
         \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][0] ,
         \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ,
         \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary[3] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][0] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][1] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][2] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][3] ,
         \DATA_SYNC_inst/Pulse_Gen_inst/Pulse_Gen_reg ,
         \DATA_SYNC_inst/Multi_Flip_Flop_inst/FF_reg[1] ,
         \UART_TOP_inst/UART_TX_INST/par_bit ,
         \UART_TOP_inst/UART_TX_INST/ser_data ,
         \UART_TOP_inst/UART_RX_INST/strt_glitch ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][0] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][1] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][2] ,
         \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][3] ,
         \UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ,
         \UART_TOP_inst/UART_TX_INST/FSM_inst/PAR_reg ,
         \UART_TOP_inst/UART_TX_INST/FSM_inst/next_state[2] ,
         \UART_TOP_inst/UART_RX_INST/FSM_inst/next_state[1] ,
         \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/count ,
         \C78/DATA15_0 , \C78/DATA15_1 , \C78/DATA15_2 , \C78/DATA15_3 ,
         \C78/DATA15_4 , \C78/DATA15_5 , \C78/DATA15_6 , \C78/DATA15_7 , n675,
         n676, n677, n678, n679, n680, n681, n682, n683, n685, n686, n687,
         n688, n689, n690, n691, n692, n693, n694, n695, n696, n697, n698,
         n699, n700, n701, n702, n703, n704, n705, n706, n707, n708, n709,
         n710, n711, n712, n713, n714, n715, n716, n717, n718, n719, n720,
         n721, n722, n723, n724, n725, n726, n727, n728, n729, n730, n731,
         n732, n733, n734, n735, n736, n737, n738, n739, n740, n741, n742,
         n743, n744, n745, n746, n747, n748, n749, n750, n751, n752, n753,
         n754, n755, n756, n757, n758, n759, n760, n761, n762, n763, n764,
         n765, n766, n767, n768, n769, n770, n771, n772, n773, n774, n775,
         n776, n777, n778, n779, n780, n781, n782, n783, n784, n785, n786,
         n787, n788, n789, n790, n791, n792, n793, n794, n795, n796, n797,
         n798, n799, n800, n801, n802, n803, n804, n805, n806, n807, n808,
         n809, n810, n811, n812, n813, n814, n815, n816, n817, n818, n819,
         n820, n821, n822, n823, n824, n825, n826, n827, n828, n829, n830,
         n831, n832, n833, n834, n835, n836, n837, n838, n839, n840, n841,
         n842, n843, n844, n845, n846, n847, n848, n849, n850, n851, n852,
         n853, n854, n855, n856, n857, n858, n859, n860, n861, n862, n863,
         n864, n865, n866, n867, n868, n869, n870, n871, n872, n873, n874,
         n875, n876, n877, n878, n879, n880, n881, n882, n883, n884, n885,
         n886, n887, n888, n889, n890, n891, n892, n893, n894, n895, n896,
         n897, n898, n899, n900, n901, n902, n903, n904, n905, n906, n907,
         n908, n909, n910, n911, n912, n913, n914, n915, n916, n917, n918,
         n919, n920, n921, n922, n923, n924, n925, n926, n927, n928, n929,
         n930, n931, n933, n934, n935, n936, \DP_OP_178J1_127_4204/n43 ,
         \DP_OP_178J1_127_4204/n29 , \DP_OP_178J1_127_4204/n28 ,
         \DP_OP_178J1_127_4204/n27 , \DP_OP_178J1_127_4204/n26 ,
         \DP_OP_178J1_127_4204/n25 , \DP_OP_178J1_127_4204/n24 ,
         \DP_OP_178J1_127_4204/n23 , \DP_OP_178J1_127_4204/n22 ,
         \DP_OP_178J1_127_4204/n16 , \DP_OP_178J1_127_4204/n15 ,
         \DP_OP_178J1_127_4204/n14 , \DP_OP_178J1_127_4204/n13 ,
         \DP_OP_178J1_127_4204/n12 , \DP_OP_178J1_127_4204/n11 ,
         \DP_OP_178J1_127_4204/n10 , \DP_OP_178J1_127_4204/n9 ,
         \intadd_0/A[4] , \intadd_0/A[3] , \intadd_0/A[2] , \intadd_0/A[1] ,
         \intadd_0/A[0] , \intadd_0/B[4] , \intadd_0/B[3] , \intadd_0/B[2] ,
         \intadd_0/SUM[4] , \intadd_0/SUM[3] , \intadd_0/SUM[2] ,
         \intadd_0/SUM[1] , \intadd_0/SUM[0] , \intadd_0/n5 , \intadd_0/n4 ,
         \intadd_0/n3 , \intadd_0/n2 , \intadd_0/n1 , \intadd_1/A[3] ,
         \intadd_1/A[2] , \intadd_1/A[1] , \intadd_1/A[0] , \intadd_1/B[4] ,
         \intadd_1/B[3] , \intadd_1/B[2] , \intadd_1/SUM[4] ,
         \intadd_1/SUM[3] , \intadd_1/SUM[2] , \intadd_1/SUM[1] ,
         \intadd_1/SUM[0] , \intadd_1/n5 , \intadd_1/n4 , \intadd_1/n3 ,
         \intadd_1/n2 , \intadd_1/n1 , \intadd_2/A[3] , \intadd_2/A[2] ,
         \intadd_2/A[1] , \intadd_2/B[3] , \intadd_2/B[2] , \intadd_2/SUM[3] ,
         \intadd_2/SUM[2] , \intadd_2/SUM[1] , \intadd_2/SUM[0] ,
         \intadd_2/n4 , \intadd_2/n3 , \intadd_2/n2 , \intadd_2/n1 ,
         \intadd_3/A[3] , \intadd_3/A[2] , \intadd_3/B[2] , \intadd_3/B[0] ,
         \intadd_3/SUM[2] , \intadd_3/SUM[0] , \intadd_3/n4 , \intadd_3/n3 ,
         \intadd_3/n2 , \intadd_3/n1 , \intadd_4/A[0] , \intadd_4/B[1] ,
         \intadd_4/CI , \intadd_4/SUM[0] , \intadd_4/n3 , \intadd_4/n2 ,
         \intadd_4/n1 , \intadd_5/A[2] , \intadd_5/B[1] , \intadd_5/n3 ,
         \intadd_5/n2 , \intadd_5/n1 , \intadd_6/A[2] , \intadd_6/A[0] ,
         \intadd_6/B[2] , \intadd_6/B[1] , \intadd_6/B[0] , \intadd_6/SUM[2] ,
         \intadd_6/SUM[1] , \intadd_6/SUM[0] , \intadd_6/n3 , \intadd_6/n2 ,
         \intadd_6/n1 , \intadd_7/A[1] , \intadd_7/A[0] , \intadd_7/B[2] ,
         \intadd_7/B[1] , \intadd_7/B[0] , \intadd_7/CI , \intadd_7/SUM[2] ,
         \intadd_7/SUM[1] , \intadd_7/SUM[0] , \intadd_7/n3 , \intadd_7/n2 ,
         \intadd_7/n1 , n938, n939, n940, n941, n942, n943, n944, n945, n946,
         n947, n948, n949, n950, n951, n952, n953, n954, n955, n956, n957,
         n958, n959, n960, n961, n962, n963, n964, n965, n966, n967, n968,
         n969, n970, n971, n972, n973, n974, n975, n976, n977, n978, n979,
         n980, n981, n982, n983, n984, n985, n986, n987, n988, n989, n990,
         n991, n992, n993, n994, n995, n996, n997, n998, n999, n1000, n1001,
         n1002, n1003, n1004, n1005, n1006, n1007, n1008, n1009, n1010, n1011,
         n1012, n1013, n1014, n1015, n1016, n1017, n1018, n1019, n1020, n1021,
         n1022, n1023, n1024, n1025, n1026, n1027, n1028, n1029, n1030, n1031,
         n1032, n1033, n1034, n1035, n1036, n1037, n1038, n1039, n1040, n1041,
         n1042, n1043, n1044, n1045, n1046, n1047, n1048, n1049, n1050, n1051,
         n1052, n1053, n1054, n1055, n1056, n1057, n1058, n1059, n1060, n1061,
         n1062, n1063, n1064, n1065, n1066, n1067, n1068, n1069, n1070, n1071,
         n1072, n1073, n1074, n1075, n1076, n1077, n1078, n1079, n1080, n1081,
         n1082, n1083, n1084, n1085, n1086, n1087, n1088, n1089, n1090, n1091,
         n1092, n1093, n1094, n1095, n1096, n1097, n1098, n1099, n1100, n1101,
         n1102, n1103, n1104, n1105, n1106, n1107, n1108, n1109, n1110, n1111,
         n1112, n1113, n1114, n1115, n1116, n1117, n1118, n1119, n1120, n1121,
         n1122, n1123, n1124, n1125, n1126, n1127, n1128, n1129, n1130, n1131,
         n1132, n1133, n1134, n1135, n1136, n1137, n1138, n1139, n1140, n1141,
         n1142, n1143, n1144, n1145, n1146, n1147, n1148, n1149, n1150, n1151,
         n1152, n1153, n1154, n1155, n1156, n1157, n1158, n1159, n1160, n1161,
         n1162, n1163, n1164, n1165, n1166, n1167, n1168, n1169, n1170, n1171,
         n1172, n1173, n1174, n1175, n1176, n1177, n1178, n1179, n1180, n1181,
         n1182, n1183, n1184, n1185, n1186, n1187, n1188, n1189, n1190, n1191,
         n1192, n1193, n1194, n1195, n1196, n1197, n1198, n1199, n1200, n1201,
         n1202, n1203, n1204, n1205, n1206, n1207, n1208, n1209, n1210, n1211,
         n1212, n1213, n1214, n1215, n1216, n1217, n1218, n1219, n1220, n1221,
         n1222, n1223, n1224, n1225, n1226, n1227, n1228, n1229, n1230, n1231,
         n1232, n1233, n1234, n1235, n1236, n1237, n1238, n1239, n1240, n1241,
         n1242, n1243, n1244, n1245, n1246, n1247, n1248, n1249, n1250, n1251,
         n1252, n1253, n1254, n1255, n1256, n1257, n1258, n1259, n1260, n1261,
         n1262, n1263, n1264, n1265, n1266, n1267, n1268, n1269, n1270, n1271,
         n1272, n1273, n1274, n1275, n1276, n1277, n1278, n1279, n1280, n1281,
         n1282, n1283, n1284, n1285, n1286, n1287, n1288, n1289, n1290, n1291,
         n1292, n1293, n1294, n1295, n1296, n1297, n1298, n1299, n1300, n1301,
         n1302, n1303, n1304, n1305, n1306, n1307, n1308, n1309, n1310, n1311,
         n1312, n1313, n1314, n1315, n1316, n1317, n1318, n1319, n1320, n1321,
         n1322, n1323, n1324, n1325, n1326, n1327, n1328, n1329, n1330, n1331,
         n1332, n1333, n1334, n1335, n1336, n1337, n1338, n1339, n1340, n1341,
         n1342, n1343, n1344, n1345, n1346, n1347, n1348, n1349, n1350, n1351,
         n1352, n1353, n1354, n1355, n1356, n1357, n1358, n1359, n1360, n1361,
         n1362, n1363, n1364, n1365, n1366, n1367, n1368, n1369, n1370, n1371,
         n1372, n1373, n1374, n1375, n1376, n1377, n1378, n1379, n1380, n1381,
         n1382, n1383, n1384, n1385, n1386, n1387, n1388, n1389, n1390, n1391,
         n1392, n1393, n1394, n1395, n1396, n1397, n1398, n1399, n1400, n1401,
         n1402, n1403, n1404, n1405, n1406, n1407, n1408, n1409, n1410, n1411,
         n1412, n1413, n1414, n1415, n1416, n1417, n1418, n1419, n1420, n1421,
         n1422, n1423, n1424, n1425, n1426, n1427, n1428, n1429, n1430, n1431,
         n1432, n1433, n1434, n1435, n1436, n1437, n1438, n1439, n1440, n1441,
         n1442, n1443, n1444, n1445, n1446, n1447, n1448, n1449, n1450, n1451,
         n1452, n1453, n1454, n1455, n1456, n1457, n1458, n1459, n1460, n1461,
         n1462, n1463, n1464, n1465, n1466, n1467, n1468, n1469, n1470, n1471,
         n1472, n1473, n1474, n1475, n1476, n1477, n1478, n1479, n1480, n1481,
         n1482, n1483, n1484, n1485, n1486, n1487, n1488, n1489, n1490, n1491,
         n1492, n1493, n1494, n1495, n1496, n1497, n1498, n1499, n1500, n1501,
         n1502, n1503, n1504, n1505, n1506, n1507, n1508, n1509, n1510, n1511,
         n1512, n1513, n1514, n1515, n1516, n1517, n1518, n1519, n1520, n1521,
         n1522, n1523, n1524, n1525, n1526, n1527, n1528, n1529, n1530, n1531,
         n1532, n1533, n1534, n1535, n1536, n1537, n1538, n1539, n1540, n1541,
         n1542, n1543, n1544, n1545, n1546, n1547, n1548, n1549, n1550, n1551,
         n1552, n1553, n1554, n1555, n1556, n1557, n1558, n1559, n1560, n1561,
         n1562, n1563, n1564, n1565, n1566, n1567, n1568, n1569, n1570, n1571,
         n1572, n1573, n1574, n1575, n1576, n1577, n1578, n1579, n1580, n1581,
         n1582, n1583, n1584, n1585, n1586, n1587, n1588, n1589, n1590, n1591,
         n1592, n1593, n1594, n1595, n1596, n1597, n1598, n1599, n1600, n1601,
         n1602, n1603, n1604, n1605, n1606, n1607, n1608, n1609, n1610, n1611,
         n1612, n1613, n1614, n1615, n1616, n1617, n1618, n1619, n1620, n1621,
         n1622, n1623, n1624, n1625, n1626, n1627, n1628, n1629, n1630, n1631,
         n1632, n1633, n1634, n1635, n1636, n1637, n1638, n1639, n1640, n1641,
         n1642, n1643, n1644, n1645, n1646, n1647, n1648, n1649, n1650, n1651,
         n1652, n1653, n1654, n1655, n1656, n1657, n1658, n1659, n1660, n1661,
         n1662, n1663, n1664, n1665, n1666, n1667, n1668, n1669, n1670, n1671,
         n1672, n1673, n1674, n1675, n1676, n1677, n1678, n1679, n1680, n1681,
         n1682, n1683, n1684, n1685, n1686, n1687, n1688, n1689, n1690, n1691,
         n1692, n1693, n1694, n1695, n1696, n1697, n1698, n1699, n1700, n1701,
         n1702, n1703, n1704, n1705, n1706, n1707, n1708, n1709, n1710, n1711,
         n1712, n1713, n1714, n1715, n1716, n1717, n1718, n1719, n1720, n1721,
         n1722, n1723, n1724, n1725, n1726, n1727, n1728, n1729, n1730, n1731,
         n1732, n1733, n1734, n1735, n1736, n1737, n1738, n1739, n1740, n1741,
         n1742, n1743, n1744, n1745, n1746, n1747, n1748, n1749, n1750, n1751,
         n1752, n1753, n1754, n1755, n1756, n1757, n1758, n1759, n1760, n1761,
         n1762, n1763, n1764, n1765, n1766, n1767, n1768, n1769, n1770, n1771,
         n1772, n1773, n1774, n1775, n1776, n1777, n1778, n1779, n1780, n1781,
         n1782, n1783, n1784, n1785, n1786, n1787, n1788, n1789, n1790, n1791,
         n1792, n1793, n1794, n1795, n1796, n1797, n1798, n1799, n1800, n1801,
         n1802, n1803, n1804, n1805, n1806, n1807, n1808, n1809, n1810, n1811,
         n1812, n1813, n1814, n1815, n1816, n1817, n1818, n1819, n1820, n1821,
         n1822, n1823, n1824, n1825, n1826, n1827, n1828, n1829, n1830, n1831,
         n1832, n1833, n1834, n1835, n1836, n1837, n1838, n1839, n1840, n1841,
         n1842, n1843, n1844, n1845, n1846, n1847, n1848, n1849, n1850, n1851,
         n1852, n1853, n1854, n1855, n1856, n1857, n1858, n1859, n1860, n1861,
         n1862, n1863, n1864, n1865, n1866, n1867, n1868, n1869, n1870, n1871,
         n1872, n1873, n1874, n1875, n1876, n1877, n1878, n1879, n1880, n1881,
         n1882, n1883, n1884, n1885, n1886, n1887, n1888, n1889, n1890, n1891,
         n1892, n1893, n1894, n1895, n1896, n1897, n1898, n1899, n1900, n1901,
         n1902, n1903, n1904, n1905, n1906, n1907, n1908, n1909, n1910, n1911,
         n1912, n1913, n1914, n1915, n1916, n1917, n1918, n1919, n1920, n1921,
         n1922, n1923, n1924, n1925, n1926, n1927, n1928, n1929, n1930, n1931,
         n1932, n1933, n1934, n1935, n1936, n1937, n1938, n1939, n1940, n1941,
         n1942, n1943, n1944, n1945, n1946, n1947, n1948, n1949, n1950, n1951,
         n1952, n1953, n1954, n1955, n1956, n1957, n1958, n1959, n1960, n1961,
         n1962, n1963, n1964, n1965, n1966, n1967, n1968, n1969, n1970, n1971,
         n1972, n1973, n1974, n1975, n1976, n1977, n1978, n1979, n1980, n1981,
         n1982, n1983, n1984, n1985, n1986, n1987, n1988, n1989, n1990, n1991,
         n1992, n1993, n1994, n1995, n1996, n1997, n1998, n1999, n2000, n2001,
         n2002, n2003, n2004, n2005, n2006, n2007, n2008, n2009, n2010, n2011,
         n2012, n2013, n2014, n2015, n2016, n2017, n2018, n2019, n2020, n2021,
         n2022, n2023, n2024, n2025, n2026, n2027, n2028, n2029, n2030, n2031,
         n2032, n2033, n2034, n2035, n2036, n2037, n2038, n2039, n2040, n2041,
         n2042, n2043, n2044, n2045, n2046, n2047, n2048, n2049, n2050, n2051,
         n2052, n2053, n2054, n2055, n2056, n2057, n2058, n2059, n2060;
  wire   [15:0] ALU_OUT_wire;
  wire   [7:0] RdData_wire;
  wire   [7:0] RX_P_DATA_wire;
  wire   [7:0] REG0_wire;
  wire   [7:0] REG1_wire;
  wire   [7:0] REG2_wire;
  wire   [7:0] REG3_wire;
  wire   [7:0] prescale_out_wire;
  wire   [7:0] RX_OUT_P_wire;
  wire   [3:0] \SYS_CTRL_inst/FUN_internal ;
  wire   [3:0] \SYS_CTRL_inst/address_internal ;
  wire   [3:0] \SYS_CTRL_inst/current_state ;
  wire   [15:0] \ALU_inst/ALU_OUT_Comb ;
  wire   [3:0] \ASYNC_FIFO_inst/r_ptr ;
  wire   [3:0] \ASYNC_FIFO_inst/rq2_wptr ;
  wire   [3:0] \ASYNC_FIFO_inst/w_ptr ;
  wire   [3:0] \ASYNC_FIFO_inst/wq2_rptr ;
  wire   [2:0] \ASYNC_FIFO_inst/r_addr ;
  wire   [2:0] \ASYNC_FIFO_inst/w_addr ;
  wire   [3:0] \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire ;
  wire   [3:0] \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire ;
  wire   [3:0] \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire ;
  wire   [3:0] \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire ;
  wire   [5:0] \UART_TOP_inst/UART_RX_INST/edge_cnt ;
  wire   [3:0] \UART_TOP_inst/UART_RX_INST/bit_cnt ;
  wire   [3:0] \UART_TOP_inst/UART_TX_INST/serializer_inst/counter ;
  wire   [7:0] \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg ;
  wire   [2:0] \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state ;
  wire   [2:0] \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state ;
  wire   [2:0] \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples ;

  Integer_Clock_Divider_1 Integer_Clock_Divider_inst_1 ( .i_ref_clk(UART_CLK), 
        .i_clk_en(1'b1), .i_rst_n(RST_2), .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 
        prescale_out_wire[3:0]}), .o_div_clk(RX_CLK) );
  Integer_Clock_Divider_0 Integer_Clock_Divider_inst_2 ( .i_ref_clk(UART_CLK), 
        .i_clk_en(1'b1), .i_rst_n(n940), .i_div_ratio(REG3_wire), .o_div_clk(
        TX_CLK) );
  CLK_GATE CLK_GATE_inst ( .CLK_EN(n933), .CLK(REF_CLK), .GATED_CLK(
        GATED_CLK_wire) );
  DFFRQX1M \RST_SYNC_inst_1/SYNC_FF_reg[0]  ( .D(\RST_SYNC_inst_1/SYNC_FF[1] ), 
        .CK(REF_CLK), .RN(RST), .Q(RST_1) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/count_reg  ( .D(
        n925), .CK(RX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/count ) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/bit_cnt_reg[2]  ( 
        .D(n880), .CK(RX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_RX_INST/bit_cnt [2]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/bit_cnt_reg[3]  ( 
        .D(n924), .CK(RX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_RX_INST/bit_cnt [3]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state_reg[0]  ( .D(
        n930), .CK(RX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[0]  ( .D(
        n872), .CK(RX_CLK), .RN(n939), .Q(RX_OUT_P_wire[0]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[0]  ( .D(\DATA_SYNC_inst/N5 ), .CK(
        REF_CLK), .RN(n2053), .Q(RX_P_DATA_wire[0]) );
  DFFRQX1M \regfile_inst/regfile_reg[3][0]  ( .D(n867), .CK(REF_CLK), .RN(
        n2053), .Q(REG3_wire[0]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/FSM_inst/PAR_reg_reg  ( .D(n919), .CK(
        TX_CLK), .RN(RST_2), .Q(\UART_TOP_inst/UART_TX_INST/FSM_inst/PAR_reg )
         );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/counter_reg[0]  ( .D(
        n759), .CK(TX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/counter [0]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/counter_reg[1]  ( .D(
        n757), .CK(TX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/counter [1]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/counter_reg[2]  ( .D(
        n758), .CK(TX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/counter [2]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/counter_reg[3]  ( .D(
        n921), .CK(TX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/counter [3]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count_reg  ( .D(
        n920), .CK(TX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ) );
  DFFRQX1M \PULSE_GEN_inst/FF1_reg  ( .D(n936), .CK(TX_CLK), .RN(RST_2), .Q(
        \PULSE_GEN_inst/FF1 ) );
  DFFRQX1M \PULSE_GEN_inst/FF2_reg  ( .D(\PULSE_GEN_inst/FF1 ), .CK(TX_CLK), 
        .RN(n940), .Q(\PULSE_GEN_inst/FF2 ) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_reg[0]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [0]), .CK(TX_CLK), 
        .RN(n939), .Q(\ASYNC_FIFO_inst/r_addr [0]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_reg[1]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [1]), .CK(TX_CLK), 
        .RN(RST_2), .Q(\ASYNC_FIFO_inst/r_addr [1]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_reg[0]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [0]), .CK(TX_CLK), 
        .RN(n940), .Q(\ASYNC_FIFO_inst/r_ptr [0]) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[1][0]  ( .D(
        \ASYNC_FIFO_inst/r_ptr [0]), .CK(REF_CLK), .RN(n2053), .Q(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][0] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[0][0]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][0] ), .CK(REF_CLK), .RN(n2053), 
        .Q(\ASYNC_FIFO_inst/wq2_rptr [0]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_reg[1]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [1]), .CK(TX_CLK), 
        .RN(n939), .Q(\ASYNC_FIFO_inst/r_ptr [1]) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[1][1]  ( .D(
        \ASYNC_FIFO_inst/r_ptr [1]), .CK(REF_CLK), .RN(n2053), .Q(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][1] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[0][1]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][1] ), .CK(REF_CLK), .RN(n2053), 
        .Q(\ASYNC_FIFO_inst/wq2_rptr [1]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_reg[2]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [2]), .CK(TX_CLK), 
        .RN(RST_2), .Q(\ASYNC_FIFO_inst/r_ptr [2]) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[1][2]  ( .D(
        \ASYNC_FIFO_inst/r_ptr [2]), .CK(REF_CLK), .RN(n2053), .Q(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][2] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[0][2]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][2] ), .CK(REF_CLK), .RN(n2053), 
        .Q(\ASYNC_FIFO_inst/wq2_rptr [2]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_reg[3]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [3]), .CK(TX_CLK), 
        .RN(n940), .Q(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary[3] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[1][3]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary[3] ), .CK(REF_CLK), .RN(
        n2053), .Q(\ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][3] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF_reg[0][3]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_1/DFF[1][3] ), .CK(REF_CLK), .RN(n2053), 
        .Q(\ASYNC_FIFO_inst/wq2_rptr [3]) );
  DFFRQX1M \SYS_CTRL_inst/current_state_reg[0]  ( .D(n929), .CK(REF_CLK), .RN(
        n2053), .Q(\SYS_CTRL_inst/current_state [0]) );
  DFFRQX1M \regfile_inst/regfile_reg[2][6]  ( .D(n891), .CK(REF_CLK), .RN(
        n2053), .Q(REG2_wire[6]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples_reg[0]  ( 
        .D(n869), .CK(RX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [0]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[7]  ( .D(
        n879), .CK(RX_CLK), .RN(n939), .Q(RX_OUT_P_wire[7]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[6]  ( .D(
        n878), .CK(RX_CLK), .RN(n939), .Q(RX_OUT_P_wire[6]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[5]  ( .D(
        n877), .CK(RX_CLK), .RN(n939), .Q(RX_OUT_P_wire[5]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[4]  ( .D(
        n876), .CK(RX_CLK), .RN(n940), .Q(RX_OUT_P_wire[4]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[3]  ( .D(
        n875), .CK(RX_CLK), .RN(RST_2), .Q(RX_OUT_P_wire[3]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[2]  ( .D(
        n874), .CK(RX_CLK), .RN(n939), .Q(RX_OUT_P_wire[2]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/deserializer_inst/P_DATA_reg[1]  ( .D(
        n873), .CK(RX_CLK), .RN(n940), .Q(RX_OUT_P_wire[1]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[1]  ( .D(\DATA_SYNC_inst/N6 ), .CK(
        REF_CLK), .RN(n2053), .Q(RX_P_DATA_wire[1]) );
  DFFRQX1M \regfile_inst/regfile_reg[2][1]  ( .D(n896), .CK(REF_CLK), .RN(
        n2054), .Q(REG2_wire[1]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state_reg[2]  ( .D(
        n931), .CK(RX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [2]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/str_check_inst/strt_glitch_reg  ( .D(
        n889), .CK(RX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_RX_INST/strt_glitch ) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state_reg[1]  ( .D(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/next_state[1] ), .CK(RX_CLK), 
        .RN(RST_2), .Q(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1])
         );
  DFFRQX1M \DATA_SYNC_inst/Multi_Flip_Flop_inst/FF_reg_reg[1]  ( .D(
        RX_OUT_V_wire), .CK(REF_CLK), .RN(n2054), .Q(
        \DATA_SYNC_inst/Multi_Flip_Flop_inst/FF_reg[1] ) );
  DFFRQX1M \DATA_SYNC_inst/Multi_Flip_Flop_inst/FF_reg_reg[0]  ( .D(
        \DATA_SYNC_inst/Multi_Flip_Flop_inst/FF_reg[1] ), .CK(REF_CLK), .RN(
        n2054), .Q(\DATA_SYNC_inst/Multi_FF_wire ) );
  DFFRQX1M \DATA_SYNC_inst/Pulse_Gen_inst/Pulse_Gen_reg_reg  ( .D(
        \DATA_SYNC_inst/Multi_FF_wire ), .CK(REF_CLK), .RN(n2054), .Q(
        \DATA_SYNC_inst/Pulse_Gen_inst/Pulse_Gen_reg ) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[2]  ( .D(\DATA_SYNC_inst/N7 ), .CK(
        REF_CLK), .RN(n2054), .Q(RX_P_DATA_wire[2]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[3]  ( .D(\DATA_SYNC_inst/N8 ), .CK(
        REF_CLK), .RN(n2054), .Q(RX_P_DATA_wire[3]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[4]  ( .D(\DATA_SYNC_inst/N9 ), .CK(
        REF_CLK), .RN(n2054), .Q(RX_P_DATA_wire[4]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[5]  ( .D(\DATA_SYNC_inst/N10 ), .CK(
        REF_CLK), .RN(n2054), .Q(RX_P_DATA_wire[5]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[6]  ( .D(\DATA_SYNC_inst/N11 ), .CK(
        REF_CLK), .RN(n2054), .Q(RX_P_DATA_wire[6]) );
  DFFRQX1M \DATA_SYNC_inst/sync_bus_reg[7]  ( .D(\DATA_SYNC_inst/N12 ), .CK(
        REF_CLK), .RN(n2054), .Q(RX_P_DATA_wire[7]) );
  DFFRQX1M \DATA_SYNC_inst/enable_pulse_reg  ( .D(
        \DATA_SYNC_inst/Pulse_Gen_wire ), .CK(REF_CLK), .RN(n2054), .Q(
        RX_D_VLD_wire) );
  DFFRQX1M \SYS_CTRL_inst/current_state_reg[2]  ( .D(n927), .CK(REF_CLK), .RN(
        n2054), .Q(\SYS_CTRL_inst/current_state [2]) );
  DFFRQX1M \SYS_CTRL_inst/current_state_reg[1]  ( .D(n928), .CK(REF_CLK), .RN(
        n2054), .Q(\SYS_CTRL_inst/current_state [1]) );
  DFFRQX1M \SYS_CTRL_inst/current_state_reg[3]  ( .D(n926), .CK(REF_CLK), .RN(
        n2055), .Q(\SYS_CTRL_inst/current_state [3]) );
  DFFRQX1M \regfile_inst/RdData_VLD_reg  ( .D(n918), .CK(REF_CLK), .RN(n2055), 
        .Q(RdData_Valid) );
  DFFRQX1M \SYS_CTRL_inst/address_internal_reg[0]  ( .D(n917), .CK(REF_CLK), 
        .RN(n2055), .Q(\SYS_CTRL_inst/address_internal [0]) );
  DFFRQX1M \SYS_CTRL_inst/address_internal_reg[3]  ( .D(n916), .CK(REF_CLK), 
        .RN(n2055), .Q(\SYS_CTRL_inst/address_internal [3]) );
  DFFRQX1M \SYS_CTRL_inst/address_internal_reg[1]  ( .D(n914), .CK(REF_CLK), 
        .RN(n2055), .Q(\SYS_CTRL_inst/address_internal [1]) );
  DFFRQX1M \regfile_inst/regfile_reg[4][7]  ( .D(n860), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[4][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[4][2]  ( .D(n857), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[4][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[4][3]  ( .D(n856), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[4][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[4][4]  ( .D(n855), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[4][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[4][5]  ( .D(n854), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[4][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][7]  ( .D(n828), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[8][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][2]  ( .D(n825), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[8][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][3]  ( .D(n824), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[8][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][4]  ( .D(n823), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[8][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][5]  ( .D(n822), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[8][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][7]  ( .D(n796), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[12][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][2]  ( .D(n793), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[12][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][3]  ( .D(n792), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[12][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][4]  ( .D(n791), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[12][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][5]  ( .D(n790), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[12][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[1][0]  ( .D(n905), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[0]) );
  DFFRQX1M \regfile_inst/regfile_reg[5][7]  ( .D(n852), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[5][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][2]  ( .D(n849), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[5][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][3]  ( .D(n848), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[5][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][4]  ( .D(n847), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[5][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][5]  ( .D(n846), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[5][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][7]  ( .D(n820), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[9][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][2]  ( .D(n817), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[9][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][3]  ( .D(n816), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[9][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][4]  ( .D(n815), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[9][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][5]  ( .D(n814), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[9][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][7]  ( .D(n788), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[13][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][2]  ( .D(n785), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[13][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][3]  ( .D(n784), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[13][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][4]  ( .D(n783), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[13][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][5]  ( .D(n782), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[13][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[2][2]  ( .D(n895), .CK(REF_CLK), .RN(
        n2054), .Q(REG2_wire[2]) );
  DFFRQX1M \regfile_inst/regfile_reg[2][3]  ( .D(n894), .CK(REF_CLK), .RN(
        n2058), .Q(REG2_wire[3]) );
  DFFRQX1M \regfile_inst/regfile_reg[2][4]  ( .D(n893), .CK(REF_CLK), .RN(
        n2057), .Q(REG2_wire[4]) );
  DFFRQX1M \regfile_inst/regfile_reg[2][5]  ( .D(n892), .CK(REF_CLK), .RN(
        n2054), .Q(REG2_wire[5]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/bit_cnt_reg[0]  ( 
        .D(n882), .CK(RX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_RX_INST/bit_cnt [0]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/bit_cnt_reg[1]  ( 
        .D(n881), .CK(RX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_RX_INST/bit_cnt [1]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/edge_cnt_reg[0]  ( 
        .D(n888), .CK(RX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [0]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/edge_cnt_reg[1]  ( 
        .D(n887), .CK(RX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [1]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/edge_cnt_reg[2]  ( 
        .D(n886), .CK(RX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [2]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/edge_cnt_reg[3]  ( 
        .D(n885), .CK(RX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [3]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/edge_cnt_reg[4]  ( 
        .D(n884), .CK(RX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [4]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples_reg[2]  ( 
        .D(n871), .CK(RX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [2]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples_reg[1]  ( 
        .D(n870), .CK(RX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [1]) );
  DFFRQX1M \regfile_inst/regfile_reg[6][7]  ( .D(n844), .CK(REF_CLK), .RN(
        n2053), .Q(\regfile_inst/regfile[6][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][2]  ( .D(n841), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[6][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][3]  ( .D(n840), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[6][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][4]  ( .D(n839), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[6][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][5]  ( .D(n838), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[6][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][7]  ( .D(n812), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[10][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][2]  ( .D(n809), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[10][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][3]  ( .D(n808), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[10][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][4]  ( .D(n807), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[10][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][5]  ( .D(n806), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[10][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][7]  ( .D(n780), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[14][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][2]  ( .D(n777), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[14][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][3]  ( .D(n776), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[14][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][4]  ( .D(n775), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[14][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][5]  ( .D(n774), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[14][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[3][7]  ( .D(n868), .CK(REF_CLK), .RN(
        n2056), .Q(REG3_wire[7]) );
  DFFRQX1M \regfile_inst/regfile_reg[3][2]  ( .D(n865), .CK(REF_CLK), .RN(
        n2055), .Q(REG3_wire[2]) );
  DFFRQX1M \regfile_inst/regfile_reg[3][3]  ( .D(n864), .CK(REF_CLK), .RN(
        n2054), .Q(REG3_wire[3]) );
  DFFRQX1M \regfile_inst/regfile_reg[3][4]  ( .D(n863), .CK(REF_CLK), .RN(
        n2058), .Q(REG3_wire[4]) );
  DFFRQX1M \regfile_inst/regfile_reg[7][7]  ( .D(n836), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[7][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][2]  ( .D(n833), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[7][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][3]  ( .D(n832), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[7][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][4]  ( .D(n831), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[7][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][5]  ( .D(n830), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[7][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][7]  ( .D(n804), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[11][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][2]  ( .D(n801), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[11][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][3]  ( .D(n800), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[11][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][4]  ( .D(n799), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[11][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][5]  ( .D(n798), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[11][5] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][7]  ( .D(n772), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[15][7] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][2]  ( .D(n768), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[15][2] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][3]  ( .D(n767), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[15][3] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][4]  ( .D(n766), .CK(REF_CLK), .RN(
        RST_1), .Q(\regfile_inst/regfile[15][4] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][5]  ( .D(n765), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[15][5] ) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_reg[0]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [0]), .CK(REF_CLK), 
        .RN(n2055), .Q(\ASYNC_FIFO_inst/w_addr [0]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_reg[1]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [1]), .CK(REF_CLK), 
        .RN(n2058), .Q(\ASYNC_FIFO_inst/w_addr [1]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_reg[2]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [2]), .CK(REF_CLK), 
        .RN(n2057), .Q(\ASYNC_FIFO_inst/w_addr [2]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_reg[3]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [3]), .CK(REF_CLK), 
        .RN(n2057), .Q(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[1][3]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ), .CK(TX_CLK), .RN(
        n939), .Q(\ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][3] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[0][3]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][3] ), .CK(TX_CLK), .RN(n939), 
        .Q(\ASYNC_FIFO_inst/rq2_wptr [3]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_reg[1]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [1]), .CK(REF_CLK), 
        .RN(n2056), .Q(\ASYNC_FIFO_inst/w_ptr [1]) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[1][1]  ( .D(
        \ASYNC_FIFO_inst/w_ptr [1]), .CK(TX_CLK), .RN(RST_2), .Q(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][1] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[0][1]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][1] ), .CK(TX_CLK), .RN(n940), 
        .Q(\ASYNC_FIFO_inst/rq2_wptr [1]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_reg[2]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [2]), .CK(REF_CLK), 
        .RN(n2055), .Q(\ASYNC_FIFO_inst/w_ptr [2]) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[1][2]  ( .D(
        \ASYNC_FIFO_inst/w_ptr [2]), .CK(TX_CLK), .RN(n939), .Q(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][2] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[0][2]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][2] ), .CK(TX_CLK), .RN(RST_2), 
        .Q(\ASYNC_FIFO_inst/rq2_wptr [2]) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_reg[0]  ( .D(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [0]), .CK(REF_CLK), 
        .RN(n2054), .Q(\ASYNC_FIFO_inst/w_ptr [0]) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[1][0]  ( .D(
        \ASYNC_FIFO_inst/w_ptr [0]), .CK(TX_CLK), .RN(n940), .Q(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][0] ) );
  DFFRQX1M \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF_reg[0][0]  ( .D(
        \ASYNC_FIFO_inst/DF_SYNC_inst_2/DFF[1][0] ), .CK(TX_CLK), .RN(n939), 
        .Q(\ASYNC_FIFO_inst/rq2_wptr [0]) );
  DFFRQX1M \SYS_CTRL_inst/FUN_internal_reg[3]  ( .D(n762), .CK(REF_CLK), .RN(
        n2058), .Q(\SYS_CTRL_inst/FUN_internal [3]) );
  DFFRQX1M \SYS_CTRL_inst/FUN_internal_reg[2]  ( .D(n761), .CK(REF_CLK), .RN(
        n2056), .Q(\SYS_CTRL_inst/FUN_internal [2]) );
  DFFRQX1M \regfile_inst/regfile_reg[3][1]  ( .D(n866), .CK(REF_CLK), .RN(
        n2054), .Q(REG3_wire[1]) );
  DFFRQX1M \regfile_inst/regfile_reg[4][1]  ( .D(n858), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[4][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][1]  ( .D(n850), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[5][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][1]  ( .D(n842), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[6][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][1]  ( .D(n834), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[7][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][1]  ( .D(n826), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[8][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][1]  ( .D(n818), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[9][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][1]  ( .D(n810), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[10][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][1]  ( .D(n802), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[11][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][1]  ( .D(n794), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[12][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][1]  ( .D(n786), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[13][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][1]  ( .D(n778), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[14][1] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][1]  ( .D(n770), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[15][1] ) );
  DFFRQX1M \regfile_inst/RdData_reg[1]  ( .D(n769), .CK(REF_CLK), .RN(n2056), 
        .Q(RdData_wire[1]) );
  DFFRQX1M \SYS_CTRL_inst/FUN_internal_reg[1]  ( .D(n760), .CK(REF_CLK), .RN(
        n2056), .Q(\SYS_CTRL_inst/FUN_internal [1]) );
  DFFRQX1M \regfile_inst/regfile_reg[3][6]  ( .D(n861), .CK(REF_CLK), .RN(
        n2055), .Q(REG3_wire[6]) );
  DFFRQX1M \regfile_inst/regfile_reg[4][6]  ( .D(n853), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[4][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][6]  ( .D(n845), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[5][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][6]  ( .D(n837), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[6][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][6]  ( .D(n829), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[7][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][6]  ( .D(n821), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[8][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][6]  ( .D(n813), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[9][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][6]  ( .D(n805), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[10][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][6]  ( .D(n797), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[11][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][6]  ( .D(n789), .CK(REF_CLK), .RN(
        n2058), .Q(\regfile_inst/regfile[12][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][6]  ( .D(n781), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[13][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][6]  ( .D(n773), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[14][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][6]  ( .D(n764), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[15][6] ) );
  DFFRQX1M \regfile_inst/regfile_reg[4][0]  ( .D(n859), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[4][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[5][0]  ( .D(n851), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[5][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[6][0]  ( .D(n843), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[6][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[7][0]  ( .D(n835), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[7][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[8][0]  ( .D(n827), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[8][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[9][0]  ( .D(n819), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[9][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[10][0]  ( .D(n811), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[10][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[11][0]  ( .D(n803), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[11][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[12][0]  ( .D(n795), .CK(REF_CLK), .RN(
        n2057), .Q(\regfile_inst/regfile[12][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[13][0]  ( .D(n787), .CK(REF_CLK), .RN(
        n2056), .Q(\regfile_inst/regfile[13][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[14][0]  ( .D(n779), .CK(REF_CLK), .RN(
        n2055), .Q(\regfile_inst/regfile[14][0] ) );
  DFFRQX1M \regfile_inst/regfile_reg[15][0]  ( .D(n771), .CK(REF_CLK), .RN(
        n2054), .Q(\regfile_inst/regfile[15][0] ) );
  DFFRQX1M \SYS_CTRL_inst/FUN_internal_reg[0]  ( .D(n763), .CK(REF_CLK), .RN(
        n2058), .Q(\SYS_CTRL_inst/FUN_internal [0]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[0]  ( .D(\ALU_inst/ALU_OUT_Comb [0]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[0]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[1]  ( .D(\ALU_inst/ALU_OUT_Comb [1]), .CK(
        GATED_CLK_wire), .RN(n2056), .Q(ALU_OUT_wire[1]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[2]  ( .D(\ALU_inst/ALU_OUT_Comb [2]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[2]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[3]  ( .D(\ALU_inst/ALU_OUT_Comb [3]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[3]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[4]  ( .D(\ALU_inst/ALU_OUT_Comb [4]), .CK(
        GATED_CLK_wire), .RN(n2056), .Q(ALU_OUT_wire[4]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[5]  ( .D(\ALU_inst/ALU_OUT_Comb [5]), .CK(
        GATED_CLK_wire), .RN(n2057), .Q(ALU_OUT_wire[5]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[6]  ( .D(\ALU_inst/ALU_OUT_Comb [6]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[6]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[7]  ( .D(\ALU_inst/ALU_OUT_Comb [7]), .CK(
        GATED_CLK_wire), .RN(n2057), .Q(ALU_OUT_wire[7]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[8]  ( .D(\ALU_inst/ALU_OUT_Comb [8]), .CK(
        GATED_CLK_wire), .RN(n2056), .Q(ALU_OUT_wire[8]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[9]  ( .D(\ALU_inst/ALU_OUT_Comb [9]), .CK(
        GATED_CLK_wire), .RN(n2055), .Q(ALU_OUT_wire[9]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[10]  ( .D(\ALU_inst/ALU_OUT_Comb [10]), .CK(
        GATED_CLK_wire), .RN(n2054), .Q(ALU_OUT_wire[10]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[11]  ( .D(\ALU_inst/ALU_OUT_Comb [11]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[11]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[12]  ( .D(\ALU_inst/ALU_OUT_Comb [12]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[12]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[13]  ( .D(\ALU_inst/ALU_OUT_Comb [13]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[13]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[14]  ( .D(\ALU_inst/ALU_OUT_Comb [14]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[14]) );
  DFFRQX1M \ALU_inst/ALU_OUT_reg[15]  ( .D(\ALU_inst/ALU_OUT_Comb [15]), .CK(
        GATED_CLK_wire), .RN(n2058), .Q(ALU_OUT_wire[15]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[7]  ( .D(
        n685), .CK(TX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [7]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[6]  ( .D(
        n686), .CK(TX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [6]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[5]  ( .D(
        n687), .CK(TX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [5]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[4]  ( .D(
        n688), .CK(TX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [4]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[3]  ( .D(
        n689), .CK(TX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [3]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[2]  ( .D(
        n690), .CK(TX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [2]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[1]  ( .D(
        n691), .CK(TX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [1]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg_reg[0]  ( .D(
        n692), .CK(TX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [0]) );
  DFFRQX1M \regfile_inst/RdData_reg[7]  ( .D(n682), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[7]) );
  DFFRQX1M \regfile_inst/RdData_reg[2]  ( .D(n681), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[2]) );
  DFFRQX1M \regfile_inst/RdData_reg[3]  ( .D(n680), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[3]) );
  DFFRQX1M \regfile_inst/RdData_reg[4]  ( .D(n679), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[4]) );
  DFFRQX1M \regfile_inst/RdData_reg[5]  ( .D(n678), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[5]) );
  DFFRQX1M \regfile_inst/RdData_reg[6]  ( .D(n677), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[6]) );
  DFFRQX1M \regfile_inst/RdData_reg[0]  ( .D(n676), .CK(REF_CLK), .RN(n2058), 
        .Q(RdData_wire[0]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/serializer_inst/ser_data_reg  ( .D(n675), .CK(TX_CLK), .RN(n939), .Q(\UART_TOP_inst/UART_TX_INST/ser_data ) );
  DFFSQX2M \regfile_inst/regfile_reg[2][7]  ( .D(n898), .CK(REF_CLK), .SN(
        n2058), .Q(REG2_wire[7]) );
  DFFSQX2M \regfile_inst/regfile_reg[2][0]  ( .D(n897), .CK(REF_CLK), .SN(
        n2058), .Q(REG2_wire[0]) );
  DFFSQX2M \regfile_inst/regfile_reg[3][5]  ( .D(n862), .CK(REF_CLK), .SN(
        n2058), .Q(REG3_wire[5]) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][0]  ( .D(n756), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][0]  ( .D(n749), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][0]  ( .D(n741), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][0]  ( .D(n733), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][0]  ( .D(n725), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][0]  ( .D(n717), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][0]  ( .D(n709), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][0]  ( .D(n701), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][0] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][1]  ( .D(n750), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][1]  ( .D(n742), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][1]  ( .D(n734), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][1]  ( .D(n726), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][1]  ( .D(n718), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][1]  ( .D(n710), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][1]  ( .D(n702), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][1]  ( .D(n694), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][1] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][2]  ( .D(n751), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][2]  ( .D(n743), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][2]  ( .D(n735), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][2]  ( .D(n727), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][2]  ( .D(n719), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][2]  ( .D(n711), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][2]  ( .D(n703), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][2]  ( .D(n695), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][2] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][3]  ( .D(n752), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][3]  ( .D(n744), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][3]  ( .D(n736), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][3]  ( .D(n728), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][3]  ( .D(n720), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][3]  ( .D(n712), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][3]  ( .D(n704), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][3]  ( .D(n696), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][3] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][4]  ( .D(n753), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][4]  ( .D(n745), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][4]  ( .D(n737), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][4]  ( .D(n729), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][4]  ( .D(n721), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][4]  ( .D(n713), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][4]  ( .D(n705), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][4]  ( .D(n697), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][4] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][5]  ( .D(n754), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][5]  ( .D(n746), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][5]  ( .D(n738), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][5]  ( .D(n730), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][5]  ( .D(n722), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][5]  ( .D(n714), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][5]  ( .D(n706), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][5]  ( .D(n698), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][5] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][6]  ( .D(n755), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][6]  ( .D(n747), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][6]  ( .D(n739), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][6]  ( .D(n731), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][6]  ( .D(n723), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][6]  ( .D(n715), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][6]  ( .D(n707), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][6]  ( .D(n699), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][6] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[7][7]  ( .D(n922), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[6][7]  ( .D(n748), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[5][7]  ( .D(n740), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[4][7]  ( .D(n732), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[3][7]  ( .D(n724), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[2][7]  ( .D(n716), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[1][7]  ( .D(n708), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][7] ) );
  DFFQX1M \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO_reg[0][7]  ( .D(n700), 
        .CK(REF_CLK), .Q(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][7] ) );
  DFFRQX1M \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_reg[2]  ( .D(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [2]), .CK(TX_CLK), 
        .RN(RST_2), .Q(\ASYNC_FIFO_inst/r_addr [2]) );
  DFFRQX1M \SYS_CTRL_inst/address_internal_reg[2]  ( .D(n915), .CK(REF_CLK), 
        .RN(n2055), .Q(\SYS_CTRL_inst/address_internal [2]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][7]  ( .D(n923), .CK(REF_CLK), .RN(
        n2055), .Q(REG0_wire[7]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][0]  ( .D(n913), .CK(REF_CLK), .RN(
        n2055), .Q(REG0_wire[0]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][1]  ( .D(n912), .CK(REF_CLK), .RN(
        n2055), .Q(REG0_wire[1]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][2]  ( .D(n911), .CK(REF_CLK), .RN(
        n2055), .Q(REG0_wire[2]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][3]  ( .D(n910), .CK(REF_CLK), .RN(
        n2055), .Q(REG0_wire[3]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][4]  ( .D(n909), .CK(REF_CLK), .RN(
        n2055), .Q(REG0_wire[4]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][5]  ( .D(n908), .CK(REF_CLK), .RN(
        n2056), .Q(REG0_wire[5]) );
  DFFRQX1M \regfile_inst/regfile_reg[0][6]  ( .D(n907), .CK(REF_CLK), .RN(
        n2056), .Q(REG0_wire[6]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][7]  ( .D(n906), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[7]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][1]  ( .D(n904), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[1]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][2]  ( .D(n903), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[2]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][3]  ( .D(n902), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[3]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][4]  ( .D(n901), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[4]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][5]  ( .D(n900), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[5]) );
  DFFRQX1M \regfile_inst/regfile_reg[1][6]  ( .D(n899), .CK(REF_CLK), .RN(
        n2057), .Q(REG1_wire[6]) );
  DFFRQX1M \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/edge_cnt_reg[5]  ( 
        .D(n883), .CK(RX_CLK), .RN(n939), .Q(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [5]) );
  DFFRQX1M \RST_SYNC_inst_1/SYNC_FF_reg[1]  ( .D(1'b1), .CK(REF_CLK), .RN(RST), 
        .Q(\RST_SYNC_inst_1/SYNC_FF[1] ) );
  DFFRQX1M \RST_SYNC_inst_2/SYNC_FF_reg[1]  ( .D(1'b1), .CK(UART_CLK), .RN(RST), .Q(\RST_SYNC_inst_2/SYNC_FF[1] ) );
  DFFRQX2M \RST_SYNC_inst_2/SYNC_FF_reg[0]  ( .D(\RST_SYNC_inst_2/SYNC_FF[1] ), 
        .CK(UART_CLK), .RN(RST), .Q(RST_2) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/parity_inst/par_bit_reg  ( .D(n693), 
        .CK(TX_CLK), .RN(n940), .Q(\UART_TOP_inst/UART_TX_INST/par_bit ) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state_reg[2]  ( .D(
        \UART_TOP_inst/UART_TX_INST/FSM_inst/next_state[2] ), .CK(TX_CLK), 
        .RN(n939), .Q(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [2])
         );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state_reg[1]  ( .D(
        n935), .CK(TX_CLK), .RN(RST_2), .Q(
        \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [1]) );
  DFFRQX1M \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state_reg[0]  ( .D(
        n934), .CK(TX_CLK), .RN(n940), .Q(
        \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [0]) );
  ADDFX1M \intadd_4/U2  ( .A(\intadd_0/SUM[1] ), .B(\intadd_3/SUM[2] ), .CI(
        \intadd_4/n2 ), .CO(\intadd_4/n1 ), .S(\intadd_1/B[3] ) );
  ADDFX1M \intadd_7/U2  ( .A(\intadd_6/SUM[0] ), .B(\intadd_7/B[2] ), .CI(
        \intadd_7/n2 ), .CO(\intadd_7/n1 ), .S(\intadd_7/SUM[2] ) );
  ADDFX1M \intadd_6/U3  ( .A(\intadd_1/SUM[0] ), .B(\intadd_6/B[1] ), .CI(
        \intadd_6/n3 ), .CO(\intadd_6/n2 ), .S(\intadd_6/SUM[1] ) );
  ADDFX1M \intadd_1/U4  ( .A(\intadd_1/A[2] ), .B(\intadd_1/B[2] ), .CI(
        \intadd_1/n4 ), .CO(\intadd_1/n3 ), .S(\intadd_1/SUM[2] ) );
  ADDFX1M \intadd_3/U2  ( .A(\intadd_3/A[3] ), .B(\intadd_0/SUM[2] ), .CI(
        \intadd_3/n2 ), .CO(\intadd_3/n1 ), .S(\intadd_1/B[4] ) );
  ADDFX1M \intadd_4/U4  ( .A(\intadd_4/A[0] ), .B(n2047), .CI(\intadd_4/CI ), 
        .CO(\intadd_4/n3 ), .S(\intadd_4/SUM[0] ) );
  ADDFX1M \intadd_3/U5  ( .A(n2046), .B(\intadd_3/B[0] ), .CI(n2038), .CO(
        \intadd_3/n4 ), .S(\intadd_3/SUM[0] ) );
  ADDFX1M \intadd_1/U2  ( .A(\intadd_4/n1 ), .B(\intadd_1/B[4] ), .CI(
        \intadd_1/n2 ), .CO(\intadd_1/n1 ), .S(\intadd_1/SUM[4] ) );
  ADDFX1M \DP_OP_178J1_127_4204/U21  ( .A(REG0_wire[0]), .B(
        \DP_OP_178J1_127_4204/n43 ), .CI(\DP_OP_178J1_127_4204/n29 ), .CO(
        \DP_OP_178J1_127_4204/n16 ), .S(\C78/DATA15_0 ) );
  ADDFX1M \DP_OP_178J1_127_4204/U20  ( .A(\DP_OP_178J1_127_4204/n28 ), .B(
        REG0_wire[1]), .CI(\DP_OP_178J1_127_4204/n16 ), .CO(
        \DP_OP_178J1_127_4204/n15 ), .S(\C78/DATA15_1 ) );
  ADDFX1M \intadd_7/U4  ( .A(\intadd_7/A[0] ), .B(\intadd_7/B[0] ), .CI(
        \intadd_7/CI ), .CO(\intadd_7/n3 ), .S(\intadd_7/SUM[0] ) );
  ADDFX1M \DP_OP_178J1_127_4204/U19  ( .A(\DP_OP_178J1_127_4204/n27 ), .B(
        REG0_wire[2]), .CI(\DP_OP_178J1_127_4204/n15 ), .CO(
        \DP_OP_178J1_127_4204/n14 ), .S(\C78/DATA15_2 ) );
  ADDFX1M \intadd_7/U3  ( .A(\intadd_7/A[1] ), .B(\intadd_7/B[1] ), .CI(
        \intadd_7/n3 ), .CO(\intadd_7/n2 ), .S(\intadd_7/SUM[1] ) );
  ADDFX1M \DP_OP_178J1_127_4204/U18  ( .A(\DP_OP_178J1_127_4204/n26 ), .B(
        REG0_wire[3]), .CI(\DP_OP_178J1_127_4204/n14 ), .CO(
        \DP_OP_178J1_127_4204/n13 ), .S(\C78/DATA15_3 ) );
  ADDFX1M \intadd_0/U6  ( .A(\intadd_0/A[0] ), .B(n2049), .CI(n2037), .CO(
        \intadd_0/n5 ), .S(\intadd_0/SUM[0] ) );
  ADDFX1M \intadd_0/U5  ( .A(\intadd_0/A[1] ), .B(n2045), .CI(\intadd_0/n5 ), 
        .CO(\intadd_0/n4 ), .S(\intadd_0/SUM[1] ) );
  ADDFX1M \intadd_3/U4  ( .A(n2039), .B(n2043), .CI(\intadd_3/n4 ), .CO(
        \intadd_3/n3 ), .S(\intadd_1/B[2] ) );
  ADDFX1M \intadd_3/U3  ( .A(\intadd_3/A[2] ), .B(\intadd_3/B[2] ), .CI(
        \intadd_3/n3 ), .CO(\intadd_3/n2 ), .S(\intadd_3/SUM[2] ) );
  ADDFX1M \intadd_4/U3  ( .A(\intadd_0/SUM[0] ), .B(\intadd_4/B[1] ), .CI(
        \intadd_4/n3 ), .CO(\intadd_4/n2 ), .S(\intadd_1/A[2] ) );
  ADDFX1M \intadd_5/U4  ( .A(n2035), .B(n2041), .CI(n2050), .CO(\intadd_5/n3 ), 
        .S(\intadd_0/A[2] ) );
  ADDFX1M \intadd_0/U4  ( .A(\intadd_0/A[2] ), .B(\intadd_0/B[2] ), .CI(
        \intadd_0/n4 ), .CO(\intadd_0/n3 ), .S(\intadd_0/SUM[2] ) );
  ADDFX1M \intadd_6/U4  ( .A(\intadd_6/A[0] ), .B(\intadd_6/B[0] ), .CI(n2042), 
        .CO(\intadd_6/n3 ), .S(\intadd_6/SUM[0] ) );
  ADDFX1M \intadd_1/U6  ( .A(\intadd_1/A[0] ), .B(n2048), .CI(n2036), .CO(
        \intadd_1/n5 ), .S(\intadd_1/SUM[0] ) );
  ADDFX1M \intadd_1/U5  ( .A(\intadd_1/A[1] ), .B(n2044), .CI(\intadd_1/n5 ), 
        .CO(\intadd_1/n4 ), .S(\intadd_1/SUM[1] ) );
  ADDFX1M \intadd_6/U2  ( .A(\intadd_6/A[2] ), .B(\intadd_6/B[2] ), .CI(
        \intadd_6/n2 ), .CO(\intadd_6/n1 ), .S(\intadd_6/SUM[2] ) );
  ADDFX1M \intadd_1/U3  ( .A(\intadd_1/A[3] ), .B(\intadd_1/B[3] ), .CI(
        \intadd_1/n3 ), .CO(\intadd_1/n2 ), .S(\intadd_1/SUM[3] ) );
  ADDFX1M \intadd_2/U5  ( .A(n2051), .B(n2040), .CI(n2034), .CO(\intadd_2/n4 ), 
        .S(\intadd_2/SUM[0] ) );
  ADDFX1M \intadd_5/U3  ( .A(\intadd_2/SUM[0] ), .B(\intadd_5/B[1] ), .CI(
        \intadd_5/n3 ), .CO(\intadd_5/n2 ), .S(\intadd_0/B[3] ) );
  ADDFX1M \intadd_0/U3  ( .A(\intadd_0/A[3] ), .B(\intadd_0/B[3] ), .CI(
        \intadd_0/n3 ), .CO(\intadd_0/n2 ), .S(\intadd_0/SUM[3] ) );
  ADDFX1M \intadd_2/U4  ( .A(\intadd_2/A[1] ), .B(n2052), .CI(\intadd_2/n4 ), 
        .CO(\intadd_2/n3 ), .S(\intadd_2/SUM[1] ) );
  ADDFX1M \intadd_5/U2  ( .A(\intadd_5/A[2] ), .B(\intadd_2/SUM[1] ), .CI(
        \intadd_5/n2 ), .CO(\intadd_5/n1 ), .S(\intadd_0/B[4] ) );
  ADDFX1M \intadd_0/U2  ( .A(\intadd_0/A[4] ), .B(\intadd_0/B[4] ), .CI(
        \intadd_0/n2 ), .CO(\intadd_0/n1 ), .S(\intadd_0/SUM[4] ) );
  ADDFX1M \intadd_2/U3  ( .A(\intadd_2/A[2] ), .B(\intadd_2/B[2] ), .CI(
        \intadd_2/n3 ), .CO(\intadd_2/n2 ), .S(\intadd_2/SUM[2] ) );
  ADDFX1M \intadd_2/U2  ( .A(\intadd_2/A[3] ), .B(\intadd_2/B[3] ), .CI(
        \intadd_2/n2 ), .CO(\intadd_2/n1 ), .S(\intadd_2/SUM[3] ) );
  ADDFX1M \DP_OP_178J1_127_4204/U17  ( .A(\DP_OP_178J1_127_4204/n25 ), .B(
        REG0_wire[4]), .CI(\DP_OP_178J1_127_4204/n13 ), .CO(
        \DP_OP_178J1_127_4204/n12 ), .S(\C78/DATA15_4 ) );
  ADDFX1M \DP_OP_178J1_127_4204/U16  ( .A(\DP_OP_178J1_127_4204/n24 ), .B(
        REG0_wire[5]), .CI(\DP_OP_178J1_127_4204/n12 ), .CO(
        \DP_OP_178J1_127_4204/n11 ), .S(\C78/DATA15_5 ) );
  ADDFX1M \DP_OP_178J1_127_4204/U15  ( .A(\DP_OP_178J1_127_4204/n23 ), .B(
        REG0_wire[6]), .CI(\DP_OP_178J1_127_4204/n11 ), .CO(
        \DP_OP_178J1_127_4204/n10 ), .S(\C78/DATA15_6 ) );
  ADDFX1M \DP_OP_178J1_127_4204/U14  ( .A(\DP_OP_178J1_127_4204/n22 ), .B(
        REG0_wire[7]), .CI(\DP_OP_178J1_127_4204/n10 ), .CO(
        \DP_OP_178J1_127_4204/n9 ), .S(\C78/DATA15_7 ) );
  DFFRX1M \ALU_inst/OUT_VALID_reg  ( .D(n933), .CK(GATED_CLK_wire), .RN(n2055), 
        .Q(OUT_Valid_wire), .QN(n2060) );
  DFFSX1M \UART_TOP_inst/UART_RX_INST/FSM_inst/data_valid_reg  ( .D(n2059), 
        .CK(RX_CLK), .SN(n940), .QN(RX_OUT_V_wire) );
  DFFRQX2M \UART_TOP_inst/UART_RX_INST/parity_check_inst/par_err_reg  ( .D(
        n683), .CK(RX_CLK), .RN(n940), .Q(PARITY_ERROR) );
  DFFRQX2M \UART_TOP_inst/UART_RX_INST/stop_check_inst/stp_err_reg  ( .D(n890), 
        .CK(RX_CLK), .RN(n939), .Q(STOP_ERROR) );
  NOR4XLM U987 ( .A(REG2_wire[6]), .B(REG2_wire[4]), .C(n1562), .D(n1491), .Y(
        prescale_out_wire[2]) );
  NOR3X1M U988 ( .A(\ASYNC_FIFO_inst/w_addr [1]), .B(n1878), .C(n1884), .Y(
        n1879) );
  NOR3X1M U989 ( .A(\ASYNC_FIFO_inst/w_addr [2]), .B(n1880), .C(n1884), .Y(
        n1881) );
  NOR3X1M U990 ( .A(\ASYNC_FIFO_inst/w_addr [2]), .B(
        \ASYNC_FIFO_inst/w_addr [1]), .C(n1884), .Y(n1893) );
  CLKINVX1M U991 ( .A(RST_2), .Y(n938) );
  CLKINVX2M U992 ( .A(n938), .Y(n939) );
  CLKINVX2M U993 ( .A(n938), .Y(n940) );
  OAI2BB2X4M U994 ( .B0(n1810), .B1(n1039), .A0N(
        \UART_TOP_inst/UART_TX_INST/ser_data ), .A1N(n1812), .Y(TX_OUT) );
  NOR3X1M U995 ( .A(\ASYNC_FIFO_inst/w_addr [2]), .B(
        \ASYNC_FIFO_inst/w_addr [1]), .C(n1882), .Y(n1883) );
  OA21XLM U996 ( .A0(n1342), .A1(n1320), .B0(n1319), .Y(n941) );
  OAI21XLM U997 ( .A0(n1303), .A1(n1270), .B0(n1269), .Y(n1271) );
  NOR2XLM U998 ( .A(n1196), .B(n1195), .Y(n1197) );
  NOR2XLM U999 ( .A(n1130), .B(n1195), .Y(n1131) );
  CLKINVX1M U1000 ( .A(n1169), .Y(n1162) );
  NOR3XLM U1001 ( .A(n1195), .B(n1016), .C(REG1_wire[3]), .Y(n1169) );
  CLKINVX1M U1002 ( .A(n1739), .Y(n1743) );
  AOI211XLM U1003 ( .A0(n1743), .A1(n1742), .B0(n1741), .C0(n1740), .Y(n1747)
         );
  AOI31XLM U1004 ( .A0(n1747), .A1(n1746), .A2(n1745), .B0(n1744), .Y(n1750)
         );
  CLKINVX1M U1005 ( .A(n1210), .Y(n1211) );
  CLKINVX1M U1006 ( .A(n1362), .Y(n1364) );
  CLKINVX1M U1007 ( .A(n1251), .Y(n1261) );
  NOR2XLM U1008 ( .A(n1368), .B(n1986), .Y(n1362) );
  NAND2XLM U1009 ( .A(n1352), .B(n1351), .Y(n1353) );
  NOR2XLM U1010 ( .A(n1732), .B(n1648), .Y(n1650) );
  NOR2XLM U1011 ( .A(n1124), .B(n1131), .Y(n1186) );
  NAND2XLM U1012 ( .A(n1230), .B(n1229), .Y(n1233) );
  NAND4XLM U1013 ( .A(n1567), .B(n1590), .C(n1795), .D(n1651), .Y(n1409) );
  NOR2XLM U1014 ( .A(n1656), .B(n2000), .Y(n1721) );
  CLKINVX1M U1015 ( .A(n1644), .Y(n1726) );
  NOR2XLM U1016 ( .A(n1742), .B(n1986), .Y(n1736) );
  NAND2XLM U1017 ( .A(n1125), .B(n1738), .Y(n1126) );
  NAND2XLM U1018 ( .A(n1216), .B(n1958), .Y(n1191) );
  NAND2XLM U1019 ( .A(n1241), .B(n1944), .Y(n1252) );
  NOR2XLM U1020 ( .A(n1311), .B(n1986), .Y(n1266) );
  NOR4XLM U1021 ( .A(n1398), .B(n1410), .C(n1397), .D(n1396), .Y(n1773) );
  AOI22XLM U1022 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .A1(n1560), 
        .B0(n960), .B1(n1051), .Y(n959) );
  NOR3XLM U1023 ( .A(n1566), .B(n1564), .C(n1494), .Y(n1042) );
  NAND2XLM U1024 ( .A(n1717), .B(n1719), .Y(n1022) );
  OAI22XLM U1025 ( .A0(n1621), .A1(n1728), .B0(n1726), .B1(n1620), .Y(n1723)
         );
  CLKINVX1M U1026 ( .A(\intadd_6/SUM[1] ), .Y(n1633) );
  OAI21XLM U1027 ( .A0(n1134), .A1(n1180), .B0(n1181), .Y(n1137) );
  NOR2XLM U1028 ( .A(REG1_wire[5]), .B(n1220), .Y(n1221) );
  NOR2XLM U1029 ( .A(n1304), .B(n1266), .Y(n1264) );
  NAND2XLM U1030 ( .A(n1376), .B(n2000), .Y(n1380) );
  CLKINVX1M U1031 ( .A(REG3_wire[1]), .Y(n1853) );
  NAND2XLM U1032 ( .A(n1492), .B(n1566), .Y(n1094) );
  AOI21XLM U1033 ( .A0(n1049), .A1(n1095), .B0(n1046), .Y(n1047) );
  AOI22XLM U1034 ( .A0(REG2_wire[0]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][0] ), .Y(n2015) );
  AOI22XLM U1035 ( .A0(n2024), .A1(\regfile_inst/regfile[14][5] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][5] ), .Y(n1984) );
  AOI22XLM U1036 ( .A0(n2024), .A1(\regfile_inst/regfile[14][3] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][3] ), .Y(n1956) );
  CLKINVX1M U1037 ( .A(n1928), .Y(n2018) );
  CLKINVX1M U1038 ( .A(n1896), .Y(n1904) );
  OAI21XLM U1039 ( .A0(n1720), .A1(n1722), .B0(n1610), .Y(\intadd_5/A[2] ) );
  AOI22XLM U1040 ( .A0(\intadd_1/SUM[2] ), .A1(\intadd_6/n1 ), .B0(n1628), 
        .B1(n1627), .Y(n1578) );
  AOI211XLM U1041 ( .A0(n1154), .A1(n1585), .B0(n1153), .C0(n1152), .Y(n1155)
         );
  AOI21XLM U1042 ( .A0(n1194), .A1(n1201), .B0(n1193), .Y(n1196) );
  NOR2XLM U1043 ( .A(n1144), .B(n1143), .Y(n1784) );
  NAND2XLM U1044 ( .A(n1142), .B(n1141), .Y(n1145) );
  NOR2XLM U1045 ( .A(n1375), .B(n1357), .Y(n1370) );
  AOI21XLM U1046 ( .A0(n1550), .A1(n1545), .B0(n1689), .Y(n951) );
  AOI22XLM U1047 ( .A0(n1690), .A1(n1689), .B0(n2033), .B1(RdData_Valid), .Y(
        n1693) );
  CLKINVX1M U1048 ( .A(n1050), .Y(n1059) );
  AOI21XLM U1049 ( .A0(n2015), .A1(n2014), .B0(n2013), .Y(n2030) );
  OAI211XLM U1050 ( .A0(n1900), .A1(n1468), .B0(n1467), .C0(n1466), .Y(n1472)
         );
  OAI21XLM U1051 ( .A0(n1714), .A1(n1716), .B0(n1023), .Y(n1025) );
  XNOR2XLM U1052 ( .A(\DP_OP_178J1_127_4204/n9 ), .B(n1163), .Y(n1167) );
  NOR2XLM U1053 ( .A(n1139), .B(n1195), .Y(n1187) );
  OAI21XLM U1054 ( .A0(n1224), .A1(n1223), .B0(n1222), .Y(n1225) );
  AOI31XLM U1055 ( .A0(n2017), .A1(n1742), .A2(n1585), .B0(n1414), .Y(n1417)
         );
  NOR3XLM U1056 ( .A(n1515), .B(n1522), .C(n1523), .Y(n1534) );
  OAI22XLM U1057 ( .A0(n1548), .A1(n1547), .B0(n1554), .B1(n1546), .Y(n1549)
         );
  OAI31XLM U1058 ( .A0(REG2_wire[4]), .A1(n958), .A2(n957), .B0(n956), .Y(n970) );
  NAND2XLM U1059 ( .A(n1033), .B(n1032), .Y(n1035) );
  AOI211XLM U1060 ( .A0(n1073), .A1(n1072), .B0(n1075), .C0(n1071), .Y(n1074)
         );
  CLKINVX1M U1061 ( .A(REG1_wire[2]), .Y(n1944) );
  CLKINVX1M U1062 ( .A(REG0_wire[3]), .Y(n1668) );
  CLKINVX1M U1063 ( .A(n1114), .Y(n998) );
  CLKINVX1M U1064 ( .A(REG2_wire[7]), .Y(n1560) );
  AOI32XLM U1065 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][2] ), .A1(
        n1472), .A2(n1907), .B0(n1471), .B1(n1472), .Y(n1911) );
  OAI21XLM U1066 ( .A0(\intadd_5/n1 ), .A1(n1020), .B0(n1019), .Y(n1021) );
  NAND2XLM U1067 ( .A(\C78/DATA15_6 ), .B(n1674), .Y(n1573) );
  CLKINVX1M U1068 ( .A(n1790), .Y(n1677) );
  NOR2XLM U1069 ( .A(n1878), .B(n1115), .Y(n1876) );
  NOR2XLM U1070 ( .A(n1110), .B(n1108), .Y(n1506) );
  NOR3XLM U1071 ( .A(n1799), .B(n1528), .C(n1527), .Y(n1817) );
  NOR2XLM U1072 ( .A(n2025), .B(n1834), .Y(n1831) );
  CLKINVX1M U1073 ( .A(n1875), .Y(n1707) );
  CLKINVX1M U1074 ( .A(REG2_wire[1]), .Y(n1852) );
  NOR2XLM U1075 ( .A(n2013), .B(n1822), .Y(n1813) );
  CLKINVX1M U1076 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [1]), .Y(n1425) );
  NAND2BXLM U1077 ( .AN(n1066), .B(n1804), .Y(n1499) );
  OAI211XLM U1078 ( .A0(n1078), .A1(n1079), .B0(n1080), .C0(n1081), .Y(n2059)
         );
  OAI21XLM U1079 ( .A0(n1007), .A1(n1958), .B0(n1006), .Y(n902) );
  AOI22XLM U1080 ( .A0(n1114), .A1(n1886), .B0(n1899), .B1(n998), .Y(n724) );
  AOI22XLM U1081 ( .A0(n1114), .A1(n1888), .B0(n1460), .B1(n998), .Y(n722) );
  AOI22XLM U1082 ( .A0(n1114), .A1(n1890), .B0(n1435), .B1(n998), .Y(n720) );
  AOI22XLM U1083 ( .A0(n1114), .A1(n1892), .B0(n1452), .B1(n998), .Y(n718) );
  AOI22XLM U1084 ( .A0(n986), .A1(n1885), .B0(n1446), .B1(n985), .Y(n741) );
  OAI21XLM U1085 ( .A0(n1922), .A1(n1910), .B0(n1457), .Y(n691) );
  OAI211XLM U1086 ( .A0(n1589), .A1(n1677), .B0(n1588), .C0(n1587), .Y(
        \ALU_inst/ALU_OUT_Comb [7]) );
  OAI22XLM U1087 ( .A0(n1117), .A1(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [2]), .B0(n1116), 
        .B1(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [2]) );
  OAI2BB1XLM U1088 ( .A0N(RX_IN), .A1N(n1110), .B0(n1109), .Y(n870) );
  OAI21XLM U1089 ( .A0(n1007), .A1(n2017), .B0(n1002), .Y(n905) );
  AOI22XLM U1090 ( .A0(n1539), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1869), .Y(\DATA_SYNC_inst/N10 ) );
  AOI22XLM U1091 ( .A0(n1500), .A1(n1540), .B0(n1538), .B1(n1499), .Y(n878) );
  OAI32XLM U1092 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [1]), .A1(n1428), .A2(n1427), .B0(n1426), .B1(n1425), .Y(n757) );
  CLKINVX1M U1093 ( .A(\ASYNC_FIFO_inst/w_ptr [0]), .Y(n944) );
  CLKINVX1M U1094 ( .A(\ASYNC_FIFO_inst/w_ptr [1]), .Y(n943) );
  OAI22XLM U1095 ( .A0(n944), .A1(\ASYNC_FIFO_inst/wq2_rptr [0]), .B0(n943), 
        .B1(\ASYNC_FIFO_inst/wq2_rptr [1]), .Y(n942) );
  AOI221XLM U1096 ( .A0(n944), .A1(\ASYNC_FIFO_inst/wq2_rptr [0]), .B0(
        \ASYNC_FIFO_inst/wq2_rptr [1]), .B1(n943), .C0(n942), .Y(n947) );
  OAI22XLM U1097 ( .A0(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ), .A1(
        \ASYNC_FIFO_inst/wq2_rptr [3]), .B0(\ASYNC_FIFO_inst/w_ptr [2]), .B1(
        \ASYNC_FIFO_inst/wq2_rptr [2]), .Y(n945) );
  AOI221XLM U1098 ( .A0(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ), 
        .A1(\ASYNC_FIFO_inst/wq2_rptr [3]), .B0(\ASYNC_FIFO_inst/wq2_rptr [2]), 
        .B1(\ASYNC_FIFO_inst/w_ptr [2]), .C0(n945), .Y(n946) );
  NAND2XLM U1099 ( .A(n947), .B(n946), .Y(n1686) );
  NAND3XLM U1100 ( .A(\SYS_CTRL_inst/current_state [3]), .B(
        \SYS_CTRL_inst/current_state [1]), .C(n1686), .Y(n983) );
  CLKINVX1M U1101 ( .A(n1686), .Y(n949) );
  CLKINVX1M U1102 ( .A(\SYS_CTRL_inst/current_state [0]), .Y(n1694) );
  NOR2XLM U1103 ( .A(n949), .B(n1694), .Y(n976) );
  CLKINVX1M U1104 ( .A(\SYS_CTRL_inst/current_state [1]), .Y(n979) );
  CLKINVX1M U1105 ( .A(\SYS_CTRL_inst/current_state [3]), .Y(n1008) );
  NAND2XLM U1106 ( .A(n979), .B(n1008), .Y(n1700) );
  CLKINVX1M U1107 ( .A(n1700), .Y(n1550) );
  NAND3XLM U1108 ( .A(\SYS_CTRL_inst/current_state [2]), .B(n976), .C(n1550), 
        .Y(n981) );
  OAI21XLM U1109 ( .A0(\SYS_CTRL_inst/current_state [2]), .A1(n983), .B0(n981), 
        .Y(n955) );
  CLKINVX1M U1110 ( .A(\ASYNC_FIFO_inst/w_addr [0]), .Y(n948) );
  NAND2XLM U1111 ( .A(n948), .B(n955), .Y(n1884) );
  OAI21XLM U1112 ( .A0(n955), .A1(n948), .B0(n1884), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [0]) );
  CLKINVX1M U1113 ( .A(RX_D_VLD_wire), .Y(n1554) );
  NOR3XLM U1114 ( .A(\SYS_CTRL_inst/current_state [3]), .B(n979), .C(n1554), 
        .Y(n1689) );
  NOR2XLM U1115 ( .A(\SYS_CTRL_inst/current_state [2]), .B(
        \SYS_CTRL_inst/current_state [0]), .Y(n982) );
  NOR2BXLM U1116 ( .AN(n1689), .B(n982), .Y(n1837) );
  CLKINVX1M U1117 ( .A(\SYS_CTRL_inst/current_state [2]), .Y(n1552) );
  NOR3XLM U1118 ( .A(\SYS_CTRL_inst/current_state [1]), .B(
        \SYS_CTRL_inst/current_state [0]), .C(n1552), .Y(n1009) );
  NAND2XLM U1119 ( .A(n1009), .B(n1008), .Y(n1867) );
  OAI2BB1XLM U1120 ( .A0N(n1837), .A1N(RdData_Valid), .B0(n1867), .Y(n918) );
  NOR2XLM U1121 ( .A(\SYS_CTRL_inst/current_state [3]), .B(n979), .Y(n1553) );
  AOI22XLM U1122 ( .A0(n1550), .A1(n949), .B0(n1553), .B1(n1554), .Y(n1695) );
  CLKINVX1M U1123 ( .A(RX_P_DATA_wire[2]), .Y(n1873) );
  CLKINVX1M U1124 ( .A(RX_P_DATA_wire[6]), .Y(n1870) );
  NOR4XLM U1125 ( .A(RX_P_DATA_wire[1]), .B(RX_P_DATA_wire[5]), .C(n1873), .D(
        n1870), .Y(n950) );
  NAND4XLM U1126 ( .A(RX_D_VLD_wire), .B(RX_P_DATA_wire[3]), .C(
        RX_P_DATA_wire[7]), .D(n950), .Y(n975) );
  NOR3XLM U1127 ( .A(RX_P_DATA_wire[0]), .B(RX_P_DATA_wire[4]), .C(n975), .Y(
        n1545) );
  OAI21XLM U1128 ( .A0(\SYS_CTRL_inst/current_state [3]), .A1(n1552), .B0(n951), .Y(n952) );
  AOI22XLM U1129 ( .A0(n1009), .A1(n2060), .B0(n1694), .B1(n952), .Y(n954) );
  OR2X1M U1130 ( .A(\SYS_CTRL_inst/current_state [1]), .B(
        \SYS_CTRL_inst/current_state [2]), .Y(n953) );
  NAND2XLM U1131 ( .A(\SYS_CTRL_inst/current_state [3]), .B(RX_D_VLD_wire), 
        .Y(n1685) );
  NOR2XLM U1132 ( .A(n953), .B(n1685), .Y(n1875) );
  OAI211XLM U1133 ( .A0(n1695), .A1(n1552), .B0(n954), .C0(n1707), .Y(n927) );
  CLKINVX1M U1134 ( .A(\ASYNC_FIFO_inst/w_addr [1]), .Y(n1880) );
  NAND2XLM U1135 ( .A(\ASYNC_FIFO_inst/w_addr [0]), .B(n955), .Y(n1882) );
  NOR2XLM U1136 ( .A(n1880), .B(n1882), .Y(n997) );
  AOI21XLM U1137 ( .A0(n1880), .A1(n1882), .B0(n997), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [1]) );
  CLKINVX1M U1138 ( .A(REG2_wire[5]), .Y(n1562) );
  NOR2XLM U1139 ( .A(REG2_wire[3]), .B(REG2_wire[2]), .Y(n960) );
  NAND2XLM U1140 ( .A(n960), .B(n1560), .Y(n1491) );
  CLKINVX1M U1141 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [3]), .Y(n1518) );
  AOI22XLM U1142 ( .A0(REG2_wire[5]), .A1(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [3]), .B0(n1518), .B1(n1562), .Y(
        n958) );
  CLKINVX1M U1143 ( .A(n960), .Y(n957) );
  OAI21XLM U1144 ( .A0(REG2_wire[4]), .A1(n957), .B0(n958), .Y(n956) );
  CLKINVX1M U1145 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [1]), .Y(n1522) );
  CLKINVX1M U1146 ( .A(REG2_wire[3]), .Y(n1566) );
  AOI22XLM U1147 ( .A0(REG2_wire[3]), .A1(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [1]), .B0(n1522), .B1(n1566), .Y(
        n1043) );
  CLKINVX1M U1148 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [0]), .Y(n1515) );
  CLKINVX1M U1149 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [2]), .Y(n1523) );
  CLKINVX1M U1150 ( .A(REG2_wire[4]), .Y(n1563) );
  AOI22XLM U1151 ( .A0(REG2_wire[4]), .A1(n1523), .B0(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [2]), .B1(n1563), .Y(n1051) );
  OAI21XLM U1152 ( .A0(n960), .A1(n1051), .B0(n959), .Y(n961) );
  AOI221XLM U1153 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [0]), .A1(
        REG2_wire[2]), .B0(n1043), .B1(n1515), .C0(n961), .Y(n962) );
  OAI21XLM U1154 ( .A0(n1043), .A1(REG2_wire[2]), .B0(n962), .Y(n969) );
  NAND2XLM U1155 ( .A(n1562), .B(n1563), .Y(n1493) );
  NOR3XLM U1156 ( .A(REG2_wire[3]), .B(REG2_wire[2]), .C(n1493), .Y(n963) );
  NOR2BXLM U1157 ( .AN(n963), .B(REG2_wire[6]), .Y(n966) );
  AOI2B1XLM U1158 ( .A1N(n963), .A0(REG2_wire[6]), .B0(n966), .Y(n967) );
  CLKINVX1M U1159 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .Y(n1536) );
  NAND2XLM U1160 ( .A(REG2_wire[7]), .B(n1536), .Y(n965) );
  CLKINVX1M U1161 ( .A(REG2_wire[6]), .Y(n1564) );
  AOI32XLM U1162 ( .A0(n1564), .A1(n963), .A2(n965), .B0(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [4]), .B1(n967), .Y(n964) );
  OAI221XLM U1163 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [4]), .A1(n967), 
        .B0(n966), .B1(n965), .C0(n964), .Y(n968) );
  NOR3XLM U1164 ( .A(n970), .B(n969), .C(n968), .Y(n1802) );
  CLKINVX1M U1165 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [2]), 
        .Y(n1510) );
  NOR3XLM U1166 ( .A(RX_IN), .B(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]), .C(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), .Y(n1508) );
  OAI21XLM U1167 ( .A0(n1802), .A1(n1510), .B0(n1508), .Y(n1517) );
  CLKINVX1M U1168 ( .A(n1517), .Y(n971) );
  CLKINVX1M U1169 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [1]), .Y(n1819) );
  CLKINVX1M U1170 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [2]), .Y(n1532) );
  NAND2XLM U1171 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [3]), .B(n1532), .Y(
        n1076) );
  CLKINVX1M U1172 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [0]), .Y(n1528) );
  OAI31XLM U1173 ( .A0(n1819), .A1(n1076), .A2(n1528), .B0(
        \UART_TOP_inst/UART_RX_INST/edge_bit_counter_inst/count ), .Y(n1516)
         );
  NOR2XLM U1174 ( .A(n971), .B(n1516), .Y(n1526) );
  NAND2XLM U1175 ( .A(n1526), .B(n1802), .Y(n972) );
  CLKINVX1M U1176 ( .A(n1802), .Y(n1799) );
  OAI31XLM U1177 ( .A0(n1799), .A1(n1528), .A2(n1516), .B0(n1517), .Y(n1818)
         );
  AOI21XLM U1178 ( .A0(n972), .A1(n1528), .B0(n1818), .Y(n882) );
  NAND2XLM U1179 ( .A(n1799), .B(n1526), .Y(n1533) );
  CLKINVX1M U1180 ( .A(n1533), .Y(n1535) );
  NAND2XLM U1181 ( .A(n1535), .B(n1515), .Y(n973) );
  OAI2B11XLM U1182 ( .A1N(n1516), .A0(n1515), .B0(n1517), .C0(n973), .Y(n888)
         );
  NAND2XLM U1183 ( .A(n1517), .B(n1516), .Y(n925) );
  NAND2XLM U1184 ( .A(n1552), .B(\SYS_CTRL_inst/current_state [0]), .Y(n1546)
         );
  NOR2XLM U1185 ( .A(n1554), .B(n1546), .Y(n974) );
  AOI22XLM U1186 ( .A0(n1689), .A1(n982), .B0(n1550), .B1(n974), .Y(n1113) );
  CLKINVX1M U1187 ( .A(\SYS_CTRL_inst/address_internal [2]), .Y(n1844) );
  CLKINVX1M U1188 ( .A(n1113), .Y(n1112) );
  AOI22XLM U1189 ( .A0(n1113), .A1(n1844), .B0(n1873), .B1(n1112), .Y(n915) );
  CLKINVX1M U1190 ( .A(\SYS_CTRL_inst/address_internal [0]), .Y(n1854) );
  CLKINVX1M U1191 ( .A(RX_P_DATA_wire[0]), .Y(n1843) );
  AOI22XLM U1192 ( .A0(n1113), .A1(n1854), .B0(n1843), .B1(n1112), .Y(n917) );
  CLKINVX1M U1193 ( .A(RX_P_DATA_wire[4]), .Y(n1868) );
  NOR3XLM U1194 ( .A(n1843), .B(n1868), .C(n975), .Y(n1683) );
  OR2X1M U1195 ( .A(n976), .B(\SYS_CTRL_inst/current_state [2]), .Y(n1557) );
  NOR2XLM U1196 ( .A(n1552), .B(n1694), .Y(n977) );
  AOI211XLM U1197 ( .A0(n1557), .A1(\SYS_CTRL_inst/current_state [1]), .B0(
        n1008), .C0(n977), .Y(n978) );
  AOI31XLM U1198 ( .A0(n982), .A1(n1683), .A2(n979), .B0(n978), .Y(n980) );
  NAND3XLM U1199 ( .A(\SYS_CTRL_inst/current_state [2]), .B(
        \SYS_CTRL_inst/current_state [0]), .C(n1689), .Y(n987) );
  NAND2XLM U1200 ( .A(n980), .B(n987), .Y(n926) );
  CLKINVX1M U1201 ( .A(\ASYNC_FIFO_inst/w_addr [2]), .Y(n1878) );
  NOR3XLM U1202 ( .A(\ASYNC_FIFO_inst/w_addr [1]), .B(n1878), .C(n1882), .Y(
        n986) );
  CLKINVX1M U1203 ( .A(n981), .Y(n984) );
  CLKINVX1M U1204 ( .A(n982), .Y(n1547) );
  NOR2XLM U1205 ( .A(n983), .B(n1547), .Y(n1691) );
  CLKINVX1M U1206 ( .A(n1546), .Y(n1698) );
  AOI222XLM U1207 ( .A0(n984), .A1(RdData_wire[2]), .B0(n1691), .B1(
        ALU_OUT_wire[2]), .C0(n1698), .C1(ALU_OUT_wire[10]), .Y(n1891) );
  CLKINVX1M U1208 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][2] ), .Y(
        n1470) );
  CLKINVX1M U1209 ( .A(n986), .Y(n985) );
  AOI22XLM U1210 ( .A0(n986), .A1(n1891), .B0(n1470), .B1(n985), .Y(n735) );
  AOI222XLM U1211 ( .A0(n984), .A1(RdData_wire[4]), .B0(n1691), .B1(
        ALU_OUT_wire[4]), .C0(n1698), .C1(ALU_OUT_wire[12]), .Y(n1889) );
  CLKINVX1M U1212 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][4] ), .Y(
        n1486) );
  AOI22XLM U1213 ( .A0(n986), .A1(n1889), .B0(n1486), .B1(n985), .Y(n737) );
  AOI222XLM U1214 ( .A0(n984), .A1(RdData_wire[0]), .B0(n1691), .B1(
        ALU_OUT_wire[0]), .C0(n1698), .C1(ALU_OUT_wire[8]), .Y(n1885) );
  CLKINVX1M U1215 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][0] ), .Y(
        n1446) );
  AOI222XLM U1216 ( .A0(n984), .A1(RdData_wire[3]), .B0(n1691), .B1(
        ALU_OUT_wire[3]), .C0(n1698), .C1(ALU_OUT_wire[11]), .Y(n1890) );
  CLKINVX1M U1217 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][3] ), .Y(
        n1437) );
  AOI22XLM U1218 ( .A0(n986), .A1(n1890), .B0(n1437), .B1(n985), .Y(n736) );
  AOI222XLM U1219 ( .A0(n984), .A1(RdData_wire[1]), .B0(n1691), .B1(
        ALU_OUT_wire[1]), .C0(n1698), .C1(ALU_OUT_wire[9]), .Y(n1892) );
  CLKINVX1M U1220 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][1] ), .Y(
        n1454) );
  AOI22XLM U1221 ( .A0(n986), .A1(n1892), .B0(n1454), .B1(n985), .Y(n734) );
  AOI222XLM U1222 ( .A0(RdData_wire[7]), .A1(n984), .B0(n1698), .B1(
        ALU_OUT_wire[15]), .C0(n1691), .C1(ALU_OUT_wire[7]), .Y(n1886) );
  CLKINVX1M U1223 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][7] ), .Y(
        n1905) );
  AOI22XLM U1224 ( .A0(n986), .A1(n1886), .B0(n1905), .B1(n985), .Y(n740) );
  AOI222XLM U1225 ( .A0(n1698), .A1(ALU_OUT_wire[13]), .B0(RdData_wire[5]), 
        .B1(n984), .C0(n1691), .C1(ALU_OUT_wire[5]), .Y(n1888) );
  CLKINVX1M U1226 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][5] ), .Y(
        n1462) );
  AOI22XLM U1227 ( .A0(n986), .A1(n1888), .B0(n1462), .B1(n985), .Y(n738) );
  AOI222XLM U1228 ( .A0(n1698), .A1(ALU_OUT_wire[14]), .B0(RdData_wire[6]), 
        .B1(n984), .C0(n1691), .C1(ALU_OUT_wire[6]), .Y(n1887) );
  CLKINVX1M U1229 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[5][6] ), .Y(
        n1478) );
  AOI22XLM U1230 ( .A0(n986), .A1(n1887), .B0(n1478), .B1(n985), .Y(n739) );
  NAND2XLM U1231 ( .A(n1867), .B(n1546), .Y(n1830) );
  CLKINVX1M U1232 ( .A(n1830), .Y(n1824) );
  OAI21XLM U1233 ( .A0(n1824), .A1(n1854), .B0(n987), .Y(n1820) );
  CLKINVX1M U1234 ( .A(n1820), .Y(n1559) );
  NAND2XLM U1235 ( .A(n1830), .B(\SYS_CTRL_inst/address_internal [1]), .Y(
        n1558) );
  NAND2XLM U1236 ( .A(n1559), .B(n1558), .Y(n2025) );
  OAI21X1M U1237 ( .A0(\SYS_CTRL_inst/address_internal [2]), .A1(
        \SYS_CTRL_inst/address_internal [3]), .B0(n1830), .Y(n2022) );
  NAND2XLM U1238 ( .A(n2022), .B(n1837), .Y(n1822) );
  NOR2XLM U1239 ( .A(n2025), .B(n1822), .Y(n996) );
  CLKINVX1M U1240 ( .A(REG0_wire[2]), .Y(n1780) );
  NAND2XLM U1241 ( .A(n996), .B(RX_P_DATA_wire[2]), .Y(n988) );
  OAI21XLM U1242 ( .A0(n996), .A1(n1780), .B0(n988), .Y(n911) );
  CLKINVX1M U1243 ( .A(REG0_wire[5]), .Y(n1647) );
  NAND2XLM U1244 ( .A(n996), .B(RX_P_DATA_wire[5]), .Y(n989) );
  OAI21XLM U1245 ( .A0(n996), .A1(n1647), .B0(n989), .Y(n908) );
  NAND2XLM U1246 ( .A(n996), .B(RX_P_DATA_wire[3]), .Y(n990) );
  OAI21XLM U1247 ( .A0(n996), .A1(n1668), .B0(n990), .Y(n910) );
  CLKINVX1M U1248 ( .A(REG0_wire[6]), .Y(n1618) );
  NAND2XLM U1249 ( .A(n996), .B(RX_P_DATA_wire[6]), .Y(n991) );
  OAI21XLM U1250 ( .A0(n996), .A1(n1618), .B0(n991), .Y(n907) );
  CLKINVX1M U1251 ( .A(REG0_wire[7]), .Y(n1931) );
  NAND2XLM U1252 ( .A(n996), .B(RX_P_DATA_wire[7]), .Y(n992) );
  OAI21XLM U1253 ( .A0(n996), .A1(n1931), .B0(n992), .Y(n923) );
  CLKINVX1M U1254 ( .A(REG0_wire[0]), .Y(n1742) );
  NAND2XLM U1255 ( .A(n996), .B(RX_P_DATA_wire[0]), .Y(n993) );
  OAI21XLM U1256 ( .A0(n996), .A1(n1742), .B0(n993), .Y(n913) );
  CLKINVX1M U1257 ( .A(REG0_wire[1]), .Y(n1855) );
  NAND2XLM U1258 ( .A(n996), .B(RX_P_DATA_wire[1]), .Y(n994) );
  OAI21XLM U1259 ( .A0(n996), .A1(n1855), .B0(n994), .Y(n912) );
  CLKINVX1M U1260 ( .A(REG0_wire[4]), .Y(n1656) );
  NAND2XLM U1261 ( .A(n996), .B(RX_P_DATA_wire[4]), .Y(n995) );
  OAI21XLM U1262 ( .A0(n996), .A1(n1656), .B0(n995), .Y(n909) );
  CLKINVX1M U1263 ( .A(n997), .Y(n1115) );
  NOR2XLM U1264 ( .A(n1115), .B(\ASYNC_FIFO_inst/w_addr [2]), .Y(n1114) );
  CLKINVX1M U1265 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][3] ), .Y(
        n1435) );
  CLKINVX1M U1266 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][2] ), .Y(
        n1468) );
  AOI22XLM U1267 ( .A0(n1114), .A1(n1891), .B0(n1468), .B1(n998), .Y(n719) );
  CLKINVX1M U1268 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][4] ), .Y(
        n1484) );
  AOI22XLM U1269 ( .A0(n1114), .A1(n1889), .B0(n1484), .B1(n998), .Y(n721) );
  CLKINVX1M U1270 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][0] ), .Y(
        n1444) );
  AOI22XLM U1271 ( .A0(n1114), .A1(n1885), .B0(n1444), .B1(n998), .Y(n725) );
  CLKINVX1M U1272 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][1] ), .Y(
        n1452) );
  CLKINVX1M U1273 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][6] ), .Y(
        n1476) );
  AOI22XLM U1274 ( .A0(n1114), .A1(n1887), .B0(n1476), .B1(n998), .Y(n723) );
  CLKINVX1M U1275 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][5] ), .Y(
        n1460) );
  CLKINVX1M U1276 ( .A(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[3][7] ), .Y(
        n1899) );
  NAND2XLM U1277 ( .A(n1820), .B(n1558), .Y(n1928) );
  NOR2XLM U1278 ( .A(n1928), .B(n1822), .Y(n1007) );
  CLKINVX1M U1279 ( .A(REG1_wire[6]), .Y(n2000) );
  NAND2XLM U1280 ( .A(n1007), .B(RX_P_DATA_wire[6]), .Y(n999) );
  OAI21XLM U1281 ( .A0(n1007), .A1(n2000), .B0(n999), .Y(n899) );
  CLKINVX1M U1282 ( .A(REG1_wire[7]), .Y(n1927) );
  NAND2XLM U1283 ( .A(n1007), .B(RX_P_DATA_wire[7]), .Y(n1000) );
  OAI21XLM U1284 ( .A0(n1007), .A1(n1927), .B0(n1000), .Y(n906) );
  CLKINVX1M U1285 ( .A(REG1_wire[1]), .Y(n1738) );
  NAND2XLM U1286 ( .A(n1007), .B(RX_P_DATA_wire[1]), .Y(n1001) );
  OAI21XLM U1287 ( .A0(n1007), .A1(n1738), .B0(n1001), .Y(n904) );
  CLKINVX1M U1288 ( .A(REG1_wire[0]), .Y(n2017) );
  NAND2XLM U1289 ( .A(n1007), .B(RX_P_DATA_wire[0]), .Y(n1002) );
  CLKINVX1M U1290 ( .A(REG1_wire[4]), .Y(n1972) );
  NAND2XLM U1291 ( .A(n1007), .B(RX_P_DATA_wire[4]), .Y(n1003) );
  OAI21XLM U1292 ( .A0(n1007), .A1(n1972), .B0(n1003), .Y(n901) );
  CLKINVX1M U1293 ( .A(REG1_wire[5]), .Y(n1986) );
  NAND2XLM U1294 ( .A(n1007), .B(RX_P_DATA_wire[5]), .Y(n1004) );
  OAI21XLM U1295 ( .A0(n1007), .A1(n1986), .B0(n1004), .Y(n900) );
  NAND2XLM U1296 ( .A(n1007), .B(RX_P_DATA_wire[2]), .Y(n1005) );
  OAI21XLM U1297 ( .A0(n1007), .A1(n1944), .B0(n1005), .Y(n903) );
  CLKINVX1M U1298 ( .A(REG1_wire[3]), .Y(n1958) );
  NAND2XLM U1299 ( .A(n1007), .B(RX_P_DATA_wire[3]), .Y(n1006) );
  NOR2BXLM U1300 ( .AN(n1009), .B(n1008), .Y(n1551) );
  AOI2BB2XLM U1301 ( .B0(n1551), .B1(\SYS_CTRL_inst/FUN_internal [2]), .A0N(
        n1707), .A1N(n1873), .Y(n1397) );
  CLKINVX1M U1302 ( .A(RX_P_DATA_wire[1]), .Y(n1874) );
  NAND2XLM U1303 ( .A(n1551), .B(\SYS_CTRL_inst/FUN_internal [1]), .Y(n1010)
         );
  OAI21XLM U1304 ( .A0(n1707), .A1(n1874), .B0(n1010), .Y(n1396) );
  CLKINVX1M U1305 ( .A(n1396), .Y(n1142) );
  NAND2XLM U1306 ( .A(n1397), .B(n1142), .Y(n1120) );
  CLKINVX1M U1307 ( .A(RX_P_DATA_wire[3]), .Y(n1872) );
  NAND2XLM U1308 ( .A(n1551), .B(\SYS_CTRL_inst/FUN_internal [3]), .Y(n1011)
         );
  OAI21XLM U1309 ( .A0(n1707), .A1(n1872), .B0(n1011), .Y(n1764) );
  NOR2XLM U1310 ( .A(n1120), .B(n1764), .Y(n1787) );
  NOR2BXLM U1311 ( .AN(n1875), .B(n1843), .Y(n1706) );
  AO21XLM U1312 ( .A0(n1551), .A1(\SYS_CTRL_inst/FUN_internal [0]), .B0(n1706), 
        .Y(n1119) );
  CLKINVX1M U1313 ( .A(n1119), .Y(n1766) );
  NOR2BXLM U1314 ( .AN(n1787), .B(n1766), .Y(\DP_OP_178J1_127_4204/n43 ) );
  CLKINVX1M U1315 ( .A(\DP_OP_178J1_127_4204/n43 ), .Y(n1163) );
  OR2X1M U1316 ( .A(\DP_OP_178J1_127_4204/n9 ), .B(n1163), .Y(n1160) );
  CLKINVX1M U1317 ( .A(n1160), .Y(n1171) );
  CLKINVX1M U1318 ( .A(\intadd_1/n1 ), .Y(n1613) );
  CLKINVX1M U1319 ( .A(\intadd_0/SUM[3] ), .Y(n1612) );
  AOI22XLM U1320 ( .A0(\intadd_0/SUM[3] ), .A1(\intadd_1/n1 ), .B0(n1613), 
        .B1(n1612), .Y(n1014) );
  NAND2XLM U1321 ( .A(n1397), .B(n1396), .Y(n1765) );
  NOR2XLM U1322 ( .A(n1764), .B(n1119), .Y(n1012) );
  NAND2BXLM U1323 ( .AN(n1765), .B(n1012), .Y(n1769) );
  AOI21XLM U1324 ( .A0(\intadd_3/n1 ), .A1(n1014), .B0(n1769), .Y(n1013) );
  OAI21XLM U1325 ( .A0(\intadd_3/n1 ), .A1(n1014), .B0(n1013), .Y(n1018) );
  NAND2BXLM U1326 ( .AN(n1764), .B(n1119), .Y(n1015) );
  NOR2XLM U1327 ( .A(n1765), .B(n1015), .Y(n1790) );
  NAND4XLM U1328 ( .A(n1927), .B(n2000), .C(n1986), .D(n1972), .Y(n1195) );
  NAND3XLM U1329 ( .A(n1944), .B(n1738), .C(n2017), .Y(n1016) );
  NOR2XLM U1330 ( .A(n1397), .B(n1764), .Y(n1141) );
  CLKINVX1M U1331 ( .A(n1141), .Y(n1017) );
  NAND3BXLM U1332 ( .AN(n1396), .B(n1119), .C(n1764), .Y(n1118) );
  NAND2BXLM U1333 ( .AN(n1118), .B(n1397), .Y(n1140) );
  OAI21XLM U1334 ( .A0(n1142), .A1(n1017), .B0(n1140), .Y(n1585) );
  AOI21XLM U1335 ( .A0(n1790), .A1(n1169), .B0(n1585), .Y(n1170) );
  NAND3BXLM U1336 ( .AN(n1171), .B(n1018), .C(n1170), .Y(
        \ALU_inst/ALU_OUT_Comb [10]) );
  CLKINVX1M U1337 ( .A(\intadd_0/n1 ), .Y(n1605) );
  CLKINVX1M U1338 ( .A(\intadd_2/SUM[2] ), .Y(n1604) );
  AOI22XLM U1339 ( .A0(\intadd_2/SUM[2] ), .A1(\intadd_0/n1 ), .B0(n1605), 
        .B1(n1604), .Y(n1020) );
  AOI21XLM U1340 ( .A0(\intadd_5/n1 ), .A1(n1020), .B0(n1769), .Y(n1019) );
  NAND3BXLM U1341 ( .AN(n1171), .B(n1021), .C(n1170), .Y(
        \ALU_inst/ALU_OUT_Comb [12]) );
  NAND2XLM U1342 ( .A(REG0_wire[7]), .B(REG1_wire[5]), .Y(n1717) );
  NAND2XLM U1343 ( .A(REG0_wire[6]), .B(REG1_wire[6]), .Y(n1719) );
  AND2X1M U1344 ( .A(REG0_wire[5]), .B(REG1_wire[7]), .Y(n1718) );
  AOI2BB2XLM U1345 ( .B0(n1022), .B1(n1718), .A0N(n1719), .A1N(n1717), .Y(
        n1714) );
  NAND2XLM U1346 ( .A(REG0_wire[6]), .B(REG1_wire[7]), .Y(n1716) );
  NOR2XLM U1347 ( .A(n1931), .B(n2000), .Y(n1715) );
  OAI2BB1XLM U1348 ( .A0N(n1716), .A1N(n1714), .B0(n1715), .Y(n1023) );
  NOR2XLM U1349 ( .A(\intadd_2/n1 ), .B(n1025), .Y(n1602) );
  NAND2XLM U1350 ( .A(REG0_wire[7]), .B(REG1_wire[7]), .Y(n1601) );
  XOR2XLM U1351 ( .A(n1602), .B(n1601), .Y(n1024) );
  AOI21XLM U1352 ( .A0(\intadd_2/n1 ), .A1(n1025), .B0(n1024), .Y(n1026) );
  OAI211XLM U1353 ( .A0(n1026), .A1(n1769), .B0(n1170), .C0(n1160), .Y(
        \ALU_inst/ALU_OUT_Comb [14]) );
  BUFX2M U1354 ( .A(RST_1), .Y(n2057) );
  BUFX2M U1355 ( .A(RST_1), .Y(n2058) );
  BUFX2M U1356 ( .A(RST_1), .Y(n2056) );
  BUFX2M U1357 ( .A(RST_1), .Y(n2054) );
  BUFX2M U1358 ( .A(RST_1), .Y(n2055) );
  CLKBUFX1M U1359 ( .A(RST_1), .Y(n2053) );
  CLKINVX1M U1360 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [0]), 
        .Y(n1037) );
  CLKINVX1M U1361 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/PAR_reg ), .Y(
        n1421) );
  NAND2XLM U1362 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ), 
        .B(n1421), .Y(n1811) );
  CLKINVX1M U1363 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [2]), 
        .Y(n1808) );
  NAND2XLM U1364 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [1]), 
        .B(n1808), .Y(n1038) );
  AOI21XLM U1365 ( .A0(n1037), .A1(n1811), .B0(n1038), .Y(
        \UART_TOP_inst/UART_TX_INST/FSM_inst/next_state[2] ) );
  NAND2XLM U1366 ( .A(\ASYNC_FIFO_inst/r_addr [1]), .B(
        \ASYNC_FIFO_inst/r_addr [0]), .Y(n1900) );
  CLKINVX1M U1367 ( .A(\ASYNC_FIFO_inst/r_ptr [1]), .Y(n1029) );
  CLKINVX1M U1368 ( .A(\ASYNC_FIFO_inst/r_ptr [2]), .Y(n1028) );
  OAI22XLM U1369 ( .A0(n1029), .A1(\ASYNC_FIFO_inst/rq2_wptr [1]), .B0(n1028), 
        .B1(\ASYNC_FIFO_inst/rq2_wptr [2]), .Y(n1027) );
  AOI221XLM U1370 ( .A0(n1029), .A1(\ASYNC_FIFO_inst/rq2_wptr [1]), .B0(
        \ASYNC_FIFO_inst/rq2_wptr [2]), .B1(n1028), .C0(n1027), .Y(n1033) );
  CLKINVX1M U1371 ( .A(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary[3] ), .Y(
        n1798) );
  CLKINVX1M U1372 ( .A(\ASYNC_FIFO_inst/r_ptr [0]), .Y(n1031) );
  OAI22XLM U1373 ( .A0(\ASYNC_FIFO_inst/rq2_wptr [3]), .A1(n1798), .B0(n1031), 
        .B1(\ASYNC_FIFO_inst/rq2_wptr [0]), .Y(n1030) );
  AOI221XLM U1374 ( .A0(n1798), .A1(\ASYNC_FIFO_inst/rq2_wptr [3]), .B0(n1031), 
        .B1(\ASYNC_FIFO_inst/rq2_wptr [0]), .C0(n1030), .Y(n1032) );
  NAND3BXLM U1375 ( .AN(\PULSE_GEN_inst/FF2 ), .B(\PULSE_GEN_inst/FF1 ), .C(
        n1035), .Y(n1424) );
  NOR2XLM U1376 ( .A(n1900), .B(n1424), .Y(n1034) );
  NAND2XLM U1377 ( .A(\ASYNC_FIFO_inst/r_addr [2]), .B(n1034), .Y(n1797) );
  OA21XLM U1378 ( .A0(\ASYNC_FIFO_inst/r_addr [2]), .A1(n1034), .B0(n1797), 
        .Y(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [2]) );
  CLKINVX1M U1379 ( .A(\ASYNC_FIFO_inst/r_addr [0]), .Y(n1432) );
  NOR2XLM U1380 ( .A(n1432), .B(n1424), .Y(n1423) );
  AOI2BB2XLM U1381 ( .B0(\ASYNC_FIFO_inst/r_addr [1]), .B1(n1423), .A0N(n1423), 
        .A1N(\ASYNC_FIFO_inst/r_addr [1]), .Y(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [1]) );
  NOR2XLM U1382 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [1]), 
        .B(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [0]), .Y(n1809)
         );
  NAND2XLM U1383 ( .A(n1809), .B(n1035), .Y(n1922) );
  CLKINVX1M U1384 ( .A(n1922), .Y(n1422) );
  NOR2XLM U1385 ( .A(n1422), .B(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ), .Y(n1489) );
  CLKINVX1M U1386 ( .A(n1489), .Y(n1428) );
  CLKINVX1M U1387 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [0]), .Y(n1427) );
  OAI31XLM U1388 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ), .A1(n1425), .A2(n1427), .B0(n1922), .Y(n1431) );
  OAI21XLM U1389 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [2]), .A1(n1428), .B0(n1431), .Y(n1036) );
  NAND3XLM U1390 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [1]), 
        .B(n1489), .C(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [0]), 
        .Y(n1430) );
  CLKINVX1M U1391 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [2]), .Y(n1429) );
  NOR3XLM U1392 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [3]), 
        .B(n1430), .C(n1429), .Y(n1682) );
  AO21XLM U1393 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [3]), 
        .A1(n1036), .B0(n1682), .Y(n921) );
  AO22XLM U1394 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [0]), .B0(n1428), 
        .B1(\UART_TOP_inst/UART_TX_INST/ser_data ), .Y(n675) );
  NOR3XLM U1395 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [1]), 
        .B(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [2]), .C(n1037), 
        .Y(n1810) );
  AOI21XLM U1396 ( .A0(\UART_TOP_inst/UART_TX_INST/par_bit ), .A1(
        \UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [0]), .B0(n1038), 
        .Y(n1039) );
  NOR2XLM U1397 ( .A(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [0]), 
        .B(n1038), .Y(n1812) );
  NOR4XLM U1398 ( .A(REG2_wire[5]), .B(REG2_wire[6]), .C(n1563), .D(n1491), 
        .Y(prescale_out_wire[3]) );
  NAND2XLM U1399 ( .A(REG2_wire[5]), .B(REG2_wire[4]), .Y(n1494) );
  OR2X1M U1400 ( .A(n1494), .B(n1566), .Y(n1049) );
  AOI22XLM U1401 ( .A0(REG2_wire[6]), .A1(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [3]), .B0(n1518), .B1(n1564), .Y(
        n1095) );
  CLKINVX1M U1402 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [4]), .Y(n1815) );
  AOI22XLM U1403 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [4]), .A1(
        REG2_wire[7]), .B0(n1560), .B1(n1815), .Y(n1054) );
  OAI211XLM U1404 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .A1(n1560), 
        .B0(n1042), .C0(n1054), .Y(n1040) );
  OAI21BXLM U1405 ( .A0(n1536), .A1(REG2_wire[7]), .B0N(n1040), .Y(n1041) );
  OAI31XLM U1406 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .A1(n1042), 
        .A2(n1054), .B0(n1041), .Y(n1048) );
  AOI22XLM U1407 ( .A0(REG2_wire[5]), .A1(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [2]), .B0(n1523), .B1(n1562), .Y(
        n1087) );
  NAND2XLM U1408 ( .A(REG2_wire[3]), .B(REG2_wire[4]), .Y(n1045) );
  OAI22XLM U1409 ( .A0(n1566), .A1(n1515), .B0(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [0]), .B1(REG2_wire[3]), .Y(n1050) );
  AOI2BB2XLM U1410 ( .B0(REG2_wire[4]), .B1(n1043), .A0N(n1043), .A1N(
        REG2_wire[4]), .Y(n1085) );
  AOI211XLM U1411 ( .A0(n1087), .A1(n1045), .B0(n1050), .C0(n1085), .Y(n1044)
         );
  OAI21XLM U1412 ( .A0(n1087), .A1(n1045), .B0(n1044), .Y(n1046) );
  OAI211XLM U1413 ( .A0(n1049), .A1(n1095), .B0(n1048), .C0(n1047), .Y(n1062)
         );
  CLKINVX1M U1414 ( .A(prescale_out_wire[3]), .Y(n1084) );
  NOR2XLM U1415 ( .A(n1062), .B(n1084), .Y(n1078) );
  AOI2BB2XLM U1416 ( .B0(n1051), .B1(n1562), .A0N(n1562), .A1N(n1051), .Y(
        n1097) );
  NOR2XLM U1417 ( .A(n1564), .B(n1494), .Y(n1055) );
  OAI211XLM U1418 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .A1(n1560), 
        .B0(n1055), .C0(n1054), .Y(n1052) );
  OAI21BXLM U1419 ( .A0(n1536), .A1(REG2_wire[7]), .B0N(n1052), .Y(n1053) );
  OAI31XLM U1420 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .A1(n1055), 
        .A2(n1054), .B0(n1053), .Y(n1057) );
  AOI22XLM U1421 ( .A0(REG2_wire[4]), .A1(n1522), .B0(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [1]), .B1(n1563), .Y(n1060) );
  AOI21XLM U1422 ( .A0(n1494), .A1(n1095), .B0(n1060), .Y(n1056) );
  OAI211XLM U1423 ( .A0(n1494), .A1(n1095), .B0(n1057), .C0(n1056), .Y(n1058)
         );
  NOR3XLM U1424 ( .A(n1059), .B(n1097), .C(n1058), .Y(n1079) );
  NOR3XLM U1425 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]), 
        .B(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), .C(n1510), 
        .Y(n1080) );
  AOI21XLM U1426 ( .A0(REG2_wire[0]), .A1(PARITY_ERROR), .B0(STOP_ERROR), .Y(
        n1081) );
  AOI222XLM U1427 ( .A0(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [0]), .A1(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [2]), .B0(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [0]), .B1(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [1]), .C0(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [2]), .C1(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [1]), .Y(n1503)
         );
  AOI21XLM U1428 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [4]), .A1(n1560), 
        .B0(n1059), .Y(n1103) );
  NOR2XLM U1429 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [4]), .B(n1560), .Y(
        n1099) );
  NOR4XLM U1430 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .B(n1095), .C(
        n1099), .D(n1087), .Y(n1061) );
  NAND3XLM U1431 ( .A(n1103), .B(n1061), .C(n1060), .Y(n1106) );
  AOI22XLM U1432 ( .A0(prescale_out_wire[3]), .A1(n1106), .B0(n1062), .B1(
        n1084), .Y(n1065) );
  NAND2XLM U1433 ( .A(n1080), .B(n1065), .Y(n1064) );
  NAND2XLM U1434 ( .A(n1064), .B(STOP_ERROR), .Y(n1063) );
  OAI2B1XLM U1435 ( .A1N(n1503), .A0(n1064), .B0(n1063), .Y(n890) );
  NAND2XLM U1436 ( .A(n1510), .B(n1065), .Y(n1066) );
  CLKINVX1M U1437 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), 
        .Y(n1801) );
  NOR2XLM U1438 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]), 
        .B(n1801), .Y(n1804) );
  CLKINVX1M U1439 ( .A(n1499), .Y(n1500) );
  CLKINVX1M U1440 ( .A(RX_OUT_P_wire[7]), .Y(n1540) );
  AOI22XLM U1441 ( .A0(n1500), .A1(n1503), .B0(n1540), .B1(n1499), .Y(n879) );
  CLKINVX1M U1442 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]), 
        .Y(n1077) );
  NOR2XLM U1443 ( .A(n1077), .B(n1066), .Y(n1501) );
  NAND2XLM U1444 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), 
        .B(n1501), .Y(n1075) );
  CLKINVX1M U1445 ( .A(RX_OUT_P_wire[2]), .Y(n1497) );
  CLKINVX1M U1446 ( .A(RX_OUT_P_wire[3]), .Y(n1498) );
  AOI22XLM U1447 ( .A0(RX_OUT_P_wire[3]), .A1(RX_OUT_P_wire[2]), .B0(n1497), 
        .B1(n1498), .Y(n1073) );
  CLKINVX1M U1448 ( .A(RX_OUT_P_wire[1]), .Y(n1496) );
  AOI22XLM U1449 ( .A0(RX_OUT_P_wire[1]), .A1(REG2_wire[1]), .B0(n1852), .B1(
        n1496), .Y(n1070) );
  CLKINVX1M U1450 ( .A(RX_OUT_P_wire[4]), .Y(n1541) );
  CLKINVX1M U1451 ( .A(RX_OUT_P_wire[5]), .Y(n1539) );
  AOI22XLM U1452 ( .A0(RX_OUT_P_wire[5]), .A1(RX_OUT_P_wire[4]), .B0(n1541), 
        .B1(n1539), .Y(n1068) );
  CLKINVX1M U1453 ( .A(RX_OUT_P_wire[6]), .Y(n1538) );
  AOI22XLM U1454 ( .A0(RX_OUT_P_wire[7]), .A1(n1538), .B0(RX_OUT_P_wire[6]), 
        .B1(n1540), .Y(n1067) );
  XOR3XLM U1455 ( .A(n1068), .B(n1503), .C(n1067), .Y(n1069) );
  XOR3XLM U1456 ( .A(RX_OUT_P_wire[0]), .B(n1070), .C(n1069), .Y(n1072) );
  NOR2XLM U1457 ( .A(n1073), .B(n1072), .Y(n1071) );
  AO21XLM U1458 ( .A0(n1075), .A1(PARITY_ERROR), .B0(n1074), .Y(n683) );
  NOR4XLM U1459 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [1]), .B(
        \UART_TOP_inst/UART_RX_INST/bit_cnt [0]), .C(n1799), .D(n1076), .Y(
        n1509) );
  CLKINVX1M U1460 ( .A(REG2_wire[0]), .Y(n1561) );
  NAND2XLM U1461 ( .A(n1509), .B(n1561), .Y(n1803) );
  OAI2BB1XLM U1462 ( .A0N(n1077), .A1N(n1803), .B0(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), .Y(n1082) );
  AOI21XLM U1463 ( .A0(n1079), .A1(n1084), .B0(n1078), .Y(n1507) );
  OAI21XLM U1464 ( .A0(n1507), .A1(n1081), .B0(n1080), .Y(n1514) );
  OAI32XLM U1465 ( .A0(n1799), .A1(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [2]), .A2(n1082), 
        .B0(n1802), .B1(n1514), .Y(n931) );
  NAND4XLM U1466 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [0]), .B(n1815), 
        .C(n1518), .D(n1522), .Y(n1083) );
  NOR4XLM U1467 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .B(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [2]), .C(n1084), .D(n1083), .Y(
        n1110) );
  NOR2XLM U1468 ( .A(REG2_wire[6]), .B(n1493), .Y(n1492) );
  NAND2XLM U1469 ( .A(n1566), .B(n1563), .Y(n1088) );
  OAI211XLM U1470 ( .A0(n1088), .A1(n1087), .B0(n1085), .C0(n1536), .Y(n1086)
         );
  AOI21XLM U1471 ( .A0(n1088), .A1(n1087), .B0(n1086), .Y(n1093) );
  OAI31XLM U1472 ( .A0(REG2_wire[3]), .A1(REG2_wire[6]), .A2(n1493), .B0(n1815), .Y(n1091) );
  OR2X1M U1473 ( .A(n1493), .B(REG2_wire[3]), .Y(n1090) );
  OAI22XLM U1474 ( .A0(n1095), .A1(n1090), .B0(n1560), .B1(n1091), .Y(n1089)
         );
  AOI221XLM U1475 ( .A0(n1091), .A1(n1560), .B0(n1090), .B1(n1095), .C0(n1089), 
        .Y(n1092) );
  OAI211XLM U1476 ( .A0(n1815), .A1(n1094), .B0(n1093), .C0(n1092), .Y(n1105)
         );
  CLKINVX1M U1477 ( .A(n1492), .Y(n1100) );
  AOI2BB2XLM U1478 ( .B0(n1095), .B1(n1493), .A0N(n1493), .A1N(n1095), .Y(
        n1096) );
  OAI211XLM U1479 ( .A0(n1100), .A1(n1099), .B0(n1097), .C0(n1096), .Y(n1098)
         );
  AOI21XLM U1480 ( .A0(n1100), .A1(n1099), .B0(n1098), .Y(n1102) );
  NAND2XLM U1481 ( .A(n1563), .B(n1522), .Y(n1101) );
  NAND4XLM U1482 ( .A(n1103), .B(n1102), .C(n1536), .D(n1101), .Y(n1104) );
  AOI31XLM U1483 ( .A0(n1106), .A1(n1105), .A2(n1104), .B0(
        prescale_out_wire[3]), .Y(n1108) );
  AOI22XLM U1484 ( .A0(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [0]), .A1(n1506), .B0(\UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [1]), .B1(n1108), 
        .Y(n1107) );
  OAI2BB1XLM U1485 ( .A0N(RX_IN), .A1N(n1110), .B0(n1107), .Y(n869) );
  AOI22XLM U1486 ( .A0(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [2]), .A1(n1108), .B0(\UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [1]), .B1(n1506), 
        .Y(n1109) );
  OAI21XLM U1487 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [0]), .A1(n1533), 
        .B0(n925), .Y(n1521) );
  AOI32XLM U1488 ( .A0(n1522), .A1(\UART_TOP_inst/UART_RX_INST/edge_cnt [0]), 
        .A2(n1535), .B0(n1521), .B1(\UART_TOP_inst/UART_RX_INST/edge_cnt [1]), 
        .Y(n1111) );
  CLKINVX1M U1489 ( .A(n1111), .Y(n887) );
  NAND2BXLM U1490 ( .AN(\DATA_SYNC_inst/Pulse_Gen_inst/Pulse_Gen_reg ), .B(
        \DATA_SYNC_inst/Multi_FF_wire ), .Y(n1542) );
  CLKINVX1M U1491 ( .A(n1542), .Y(\DATA_SYNC_inst/Pulse_Gen_wire ) );
  AOI22XLM U1492 ( .A0(n1497), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1873), .Y(\DATA_SYNC_inst/N7 ) );
  AOI22XLM U1493 ( .A0(n1498), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1872), .Y(\DATA_SYNC_inst/N8 ) );
  AOI22XLM U1494 ( .A0(n1496), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1874), .Y(\DATA_SYNC_inst/N6 ) );
  CLKINVX1M U1495 ( .A(\SYS_CTRL_inst/address_internal [1]), .Y(n1862) );
  AOI22XLM U1496 ( .A0(n1113), .A1(n1862), .B0(n1874), .B1(n1112), .Y(n914) );
  CLKINVX1M U1497 ( .A(\SYS_CTRL_inst/address_internal [3]), .Y(n1863) );
  AOI22XLM U1498 ( .A0(n1113), .A1(n1863), .B0(n1872), .B1(n1112), .Y(n916) );
  AOI21XLM U1499 ( .A0(n1115), .A1(\ASYNC_FIFO_inst/w_addr [2]), .B0(n1114), 
        .Y(n1116) );
  CLKINVX1M U1500 ( .A(n1116), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [2]) );
  AOI2BB2XLM U1501 ( .B0(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ), 
        .B1(n1876), .A0N(n1876), .A1N(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary[3] ), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [3]) );
  CLKINVX1M U1502 ( .A(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [3]), 
        .Y(n1117) );
  NAND2BXLM U1503 ( .AN(n1551), .B(n1707), .Y(n933) );
  NOR2XLM U1504 ( .A(n1118), .B(n1397), .Y(n1387) );
  NAND2BXLM U1505 ( .AN(n1119), .B(n1764), .Y(n1410) );
  NOR2XLM U1506 ( .A(n1120), .B(n1410), .Y(n1664) );
  NAND2XLM U1507 ( .A(n1986), .B(REG0_wire[5]), .Y(n1751) );
  NAND2BXLM U1508 ( .AN(REG0_wire[5]), .B(REG1_wire[5]), .Y(n1392) );
  NAND2XLM U1509 ( .A(n1751), .B(n1392), .Y(n1406) );
  AOI22XLM U1510 ( .A0(REG0_wire[6]), .A1(n1387), .B0(n1664), .B1(n1406), .Y(
        n1159) );
  NOR3XLM U1511 ( .A(n1410), .B(n1142), .C(n1397), .Y(n1776) );
  NAND3XLM U1512 ( .A(n1766), .B(n1141), .C(n1396), .Y(n1399) );
  CLKINVX1M U1513 ( .A(n1399), .Y(n1775) );
  NAND2XLM U1514 ( .A(REG0_wire[5]), .B(REG1_wire[5]), .Y(n1722) );
  AOI22XLM U1515 ( .A0(n1776), .A1(REG0_wire[4]), .B0(n1775), .B1(n1722), .Y(
        n1158) );
  NOR2XLM U1516 ( .A(REG1_wire[2]), .B(REG1_wire[3]), .Y(n1128) );
  AND2X1M U1517 ( .A(REG0_wire[7]), .B(n1738), .Y(n1121) );
  AOI21XLM U1518 ( .A0(n1128), .A1(n1121), .B0(n1169), .Y(n1122) );
  NOR2XLM U1519 ( .A(n1122), .B(n1195), .Y(n1123) );
  CLKINVX1M U1520 ( .A(n1123), .Y(n1589) );
  NAND2XLM U1521 ( .A(n1589), .B(REG0_wire[7]), .Y(n1124) );
  NAND2BXLM U1522 ( .AN(REG0_wire[6]), .B(REG1_wire[0]), .Y(n1125) );
  CLKINVX1M U1523 ( .A(n1125), .Y(n1127) );
  OAI21XLM U1524 ( .A0(n1124), .A1(n1127), .B0(n1126), .Y(n1129) );
  NAND2XLM U1525 ( .A(n1129), .B(n1128), .Y(n1130) );
  CLKINVX1M U1526 ( .A(n1131), .Y(n1575) );
  NOR2XLM U1527 ( .A(n1186), .B(n1944), .Y(n1132) );
  NOR2XLM U1528 ( .A(n1132), .B(REG1_wire[3]), .Y(n1138) );
  NAND2XLM U1529 ( .A(n1131), .B(REG1_wire[0]), .Y(n1133) );
  NAND2XLM U1530 ( .A(n1133), .B(REG0_wire[6]), .Y(n1134) );
  CLKINVX1M U1531 ( .A(n1134), .Y(n1184) );
  NAND2BXLM U1532 ( .AN(REG0_wire[5]), .B(REG1_wire[0]), .Y(n1173) );
  NOR2XLM U1533 ( .A(n1173), .B(n1738), .Y(n1180) );
  NAND2XLM U1534 ( .A(n1173), .B(n1738), .Y(n1181) );
  NAND2XLM U1535 ( .A(n1186), .B(n1944), .Y(n1135) );
  NOR2XLM U1536 ( .A(REG1_wire[3]), .B(n1135), .Y(n1136) );
  AOI21XLM U1537 ( .A0(n1138), .A1(n1137), .B0(n1136), .Y(n1139) );
  NAND2XLM U1538 ( .A(n1787), .B(n933), .Y(n1418) );
  CLKINVX1M U1539 ( .A(n1418), .Y(n1674) );
  NOR2XLM U1540 ( .A(REG0_wire[5]), .B(REG1_wire[5]), .Y(n1154) );
  CLKINVX1M U1541 ( .A(n1140), .Y(n1144) );
  CLKINVX1M U1542 ( .A(n1145), .Y(n1143) );
  NOR2XLM U1543 ( .A(n1784), .B(n1722), .Y(n1153) );
  NOR2XLM U1544 ( .A(n1145), .B(n1766), .Y(n1665) );
  CLKINVX1M U1545 ( .A(n1665), .Y(n1794) );
  NAND2XLM U1546 ( .A(REG0_wire[1]), .B(REG1_wire[2]), .Y(n1702) );
  NOR2XLM U1547 ( .A(n1742), .B(n1958), .Y(n1704) );
  NAND2XLM U1548 ( .A(REG0_wire[0]), .B(REG1_wire[1]), .Y(n1771) );
  NOR2XLM U1549 ( .A(n1771), .B(n1702), .Y(n1703) );
  AOI2B1XLM U1550 ( .A1N(n1702), .A0(n1704), .B0(n1703), .Y(n1708) );
  NAND2XLM U1551 ( .A(REG0_wire[1]), .B(REG1_wire[3]), .Y(n1710) );
  NOR2XLM U1552 ( .A(n1708), .B(n1710), .Y(n1148) );
  NAND2XLM U1553 ( .A(REG0_wire[2]), .B(REG1_wire[0]), .Y(n1679) );
  NAND2XLM U1554 ( .A(REG0_wire[3]), .B(REG1_wire[1]), .Y(n1638) );
  NOR2XLM U1555 ( .A(n1679), .B(n1638), .Y(n1709) );
  CLKINVX1M U1556 ( .A(n1710), .Y(n1147) );
  CLKINVX1M U1557 ( .A(n1708), .Y(n1146) );
  OAI22XLM U1558 ( .A0(n1148), .A1(n1709), .B0(n1147), .B1(n1146), .Y(n1635)
         );
  CLKINVX1M U1559 ( .A(\intadd_7/n1 ), .Y(n1634) );
  AOI22XLM U1560 ( .A0(\intadd_6/SUM[1] ), .A1(n1634), .B0(\intadd_7/n1 ), 
        .B1(n1633), .Y(n1150) );
  AOI21XLM U1561 ( .A0(n1635), .A1(n1150), .B0(n1769), .Y(n1149) );
  OAI21XLM U1562 ( .A0(n1635), .A1(n1150), .B0(n1149), .Y(n1151) );
  OAI21XLM U1563 ( .A0(n1794), .A1(n1154), .B0(n1151), .Y(n1152) );
  OAI2BB1XLM U1564 ( .A0N(n1674), .A1N(\C78/DATA15_5 ), .B0(n1155), .Y(n1156)
         );
  AOI21XLM U1565 ( .A0(n1187), .A1(n1790), .B0(n1156), .Y(n1157) );
  NAND3XLM U1566 ( .A(n1159), .B(n1158), .C(n1157), .Y(
        \ALU_inst/ALU_OUT_Comb [5]) );
  CLKINVX1M U1567 ( .A(n1769), .Y(n1673) );
  AOI21XLM U1568 ( .A0(\intadd_1/SUM[4] ), .A1(n1673), .B0(n1585), .Y(n1161)
         );
  OAI211XLM U1569 ( .A0(n1162), .A1(n1677), .B0(n1161), .C0(n1160), .Y(
        \ALU_inst/ALU_OUT_Comb [9]) );
  CLKINVX1M U1570 ( .A(n1776), .Y(n1165) );
  NAND2XLM U1571 ( .A(\intadd_1/SUM[3] ), .B(n1673), .Y(n1164) );
  CLKINVX1M U1572 ( .A(n1585), .Y(n1782) );
  OAI211XLM U1573 ( .A0(n1931), .A1(n1165), .B0(n1164), .C0(n1782), .Y(n1166)
         );
  AOI21XLM U1574 ( .A0(n1167), .A1(n1674), .B0(n1166), .Y(n1168) );
  OAI2BB1XLM U1575 ( .A0N(n1790), .A1N(n1169), .B0(n1168), .Y(
        \ALU_inst/ALU_OUT_Comb [8]) );
  NAND2BXLM U1576 ( .AN(n1171), .B(n1170), .Y(n1599) );
  AO21XLM U1577 ( .A0(\intadd_0/SUM[4] ), .A1(n1673), .B0(n1599), .Y(
        \ALU_inst/ALU_OUT_Comb [11]) );
  NOR2XLM U1578 ( .A(n2017), .B(n1738), .Y(n1741) );
  CLKINVX1M U1579 ( .A(n1741), .Y(n1619) );
  NOR3XLM U1580 ( .A(n1668), .B(n1619), .C(n1656), .Y(\intadd_1/A[0] ) );
  NOR3XLM U1581 ( .A(n1647), .B(n1619), .C(n1656), .Y(\intadd_4/A[0] ) );
  NOR3XLM U1582 ( .A(n1618), .B(n1619), .C(n1647), .Y(\intadd_0/A[0] ) );
  NOR3XLM U1583 ( .A(n1742), .B(n1619), .C(n1855), .Y(\intadd_7/A[0] ) );
  NAND2XLM U1584 ( .A(n1187), .B(REG1_wire[0]), .Y(n1172) );
  NAND2XLM U1585 ( .A(n1172), .B(REG0_wire[5]), .Y(n1176) );
  CLKINVX1M U1586 ( .A(n1173), .Y(n1174) );
  NAND2XLM U1587 ( .A(n1187), .B(n1174), .Y(n1175) );
  NAND2XLM U1588 ( .A(n1176), .B(n1175), .Y(n1179) );
  CLKINVX1M U1589 ( .A(n1179), .Y(n1199) );
  NAND2BXLM U1590 ( .AN(REG0_wire[4]), .B(REG1_wire[0]), .Y(n1210) );
  NOR2XLM U1591 ( .A(n1210), .B(n1738), .Y(n1190) );
  CLKINVX1M U1592 ( .A(n1190), .Y(n1177) );
  NAND2XLM U1593 ( .A(n1210), .B(n1738), .Y(n1189) );
  NAND2XLM U1594 ( .A(n1177), .B(n1189), .Y(n1178) );
  XOR2XLM U1595 ( .A(n1179), .B(n1178), .Y(n1198) );
  CLKINVX1M U1596 ( .A(n1180), .Y(n1182) );
  NAND2XLM U1597 ( .A(n1182), .B(n1181), .Y(n1183) );
  XOR2XLM U1598 ( .A(n1184), .B(n1183), .Y(n1185) );
  MXI2XLM U1599 ( .A(n1134), .B(n1185), .S0(n1187), .Y(n1200) );
  NOR2XLM U1600 ( .A(n1200), .B(n1944), .Y(n1202) );
  CLKINVX1M U1601 ( .A(n1186), .Y(n1188) );
  NOR2XLM U1602 ( .A(n1188), .B(n1187), .Y(n1216) );
  NOR2XLM U1603 ( .A(n1216), .B(n1958), .Y(n1192) );
  NOR2XLM U1604 ( .A(n1202), .B(n1192), .Y(n1194) );
  OAI21XLM U1605 ( .A0(n1199), .A1(n1190), .B0(n1189), .Y(n1201) );
  NAND2XLM U1606 ( .A(n1200), .B(n1944), .Y(n1203) );
  OAI21XLM U1607 ( .A0(n1192), .A1(n1203), .B0(n1191), .Y(n1193) );
  CLKINVX1M U1608 ( .A(n1197), .Y(n1598) );
  MXI2XLM U1609 ( .A(n1199), .B(n1198), .S0(n1197), .Y(n1241) );
  NOR2XLM U1610 ( .A(n1241), .B(n1944), .Y(n1253) );
  CLKINVX1M U1611 ( .A(n1200), .Y(n1208) );
  CLKINVX1M U1612 ( .A(n1201), .Y(n1206) );
  CLKINVX1M U1613 ( .A(n1202), .Y(n1204) );
  NAND2XLM U1614 ( .A(n1204), .B(n1203), .Y(n1205) );
  XNOR2XLM U1615 ( .A(n1206), .B(n1205), .Y(n1207) );
  MXI2XLM U1616 ( .A(n1208), .B(n1207), .S0(n1197), .Y(n1251) );
  NOR2XLM U1617 ( .A(n1251), .B(n1958), .Y(n1255) );
  NOR2XLM U1618 ( .A(n1253), .B(n1255), .Y(n1215) );
  NAND2XLM U1619 ( .A(n1197), .B(REG1_wire[0]), .Y(n1209) );
  NAND2XLM U1620 ( .A(n1209), .B(REG0_wire[4]), .Y(n1213) );
  NAND2XLM U1621 ( .A(n1197), .B(n1211), .Y(n1212) );
  NAND2XLM U1622 ( .A(n1213), .B(n1212), .Y(n1238) );
  CLKINVX1M U1623 ( .A(n1238), .Y(n1240) );
  NAND2BXLM U1624 ( .AN(REG0_wire[3]), .B(REG1_wire[0]), .Y(n1227) );
  NOR2XLM U1625 ( .A(n1227), .B(n1738), .Y(n1234) );
  NAND2XLM U1626 ( .A(n1227), .B(n1738), .Y(n1235) );
  OAI21XLM U1627 ( .A0(n1240), .A1(n1234), .B0(n1235), .Y(n1242) );
  NAND2XLM U1628 ( .A(n1251), .B(n1958), .Y(n1256) );
  OAI21XLM U1629 ( .A0(n1255), .A1(n1252), .B0(n1256), .Y(n1214) );
  AOI21XLM U1630 ( .A0(n1215), .A1(n1242), .B0(n1214), .Y(n1224) );
  CLKINVX1M U1631 ( .A(n1216), .Y(n1217) );
  NOR2XLM U1632 ( .A(n1217), .B(n1197), .Y(n1262) );
  NOR2XLM U1633 ( .A(n1262), .B(n1972), .Y(n1218) );
  NOR2XLM U1634 ( .A(n1218), .B(REG1_wire[5]), .Y(n1219) );
  NOR2XLM U1635 ( .A(REG1_wire[6]), .B(REG1_wire[7]), .Y(n1267) );
  NAND2XLM U1636 ( .A(n1219), .B(n1267), .Y(n1223) );
  NAND2XLM U1637 ( .A(n1262), .B(n1972), .Y(n1220) );
  NAND2XLM U1638 ( .A(n1221), .B(n1267), .Y(n1222) );
  CLKINVX1M U1639 ( .A(n1225), .Y(n1661) );
  NAND2XLM U1640 ( .A(n1225), .B(REG1_wire[0]), .Y(n1226) );
  NAND2XLM U1641 ( .A(n1226), .B(REG0_wire[3]), .Y(n1230) );
  CLKINVX1M U1642 ( .A(n1227), .Y(n1228) );
  NAND2XLM U1643 ( .A(n1225), .B(n1228), .Y(n1229) );
  CLKINVX1M U1644 ( .A(n1233), .Y(n1273) );
  NAND2BXLM U1645 ( .AN(REG0_wire[2]), .B(REG1_wire[0]), .Y(n1275) );
  NOR2XLM U1646 ( .A(n1275), .B(n1738), .Y(n1248) );
  CLKINVX1M U1647 ( .A(n1248), .Y(n1231) );
  NAND2XLM U1648 ( .A(n1275), .B(n1738), .Y(n1247) );
  NAND2XLM U1649 ( .A(n1231), .B(n1247), .Y(n1232) );
  XOR2XLM U1650 ( .A(n1233), .B(n1232), .Y(n1272) );
  CLKINVX1M U1651 ( .A(n1234), .Y(n1236) );
  NAND2XLM U1652 ( .A(n1236), .B(n1235), .Y(n1237) );
  XOR2XLM U1653 ( .A(n1238), .B(n1237), .Y(n1239) );
  MXI2XLM U1654 ( .A(n1240), .B(n1239), .S0(n1225), .Y(n1282) );
  NOR2XLM U1655 ( .A(n1282), .B(n1944), .Y(n1293) );
  CLKINVX1M U1656 ( .A(n1241), .Y(n1246) );
  CLKINVX1M U1657 ( .A(n1242), .Y(n1254) );
  CLKINVX1M U1658 ( .A(n1253), .Y(n1243) );
  NAND2XLM U1659 ( .A(n1243), .B(n1252), .Y(n1244) );
  XNOR2XLM U1660 ( .A(n1254), .B(n1244), .Y(n1245) );
  MXI2XLM U1661 ( .A(n1246), .B(n1245), .S0(n1225), .Y(n1291) );
  NOR2XLM U1662 ( .A(n1291), .B(n1958), .Y(n1295) );
  NOR2XLM U1663 ( .A(n1293), .B(n1295), .Y(n1250) );
  OAI21XLM U1664 ( .A0(n1273), .A1(n1248), .B0(n1247), .Y(n1283) );
  NAND2XLM U1665 ( .A(n1282), .B(n1944), .Y(n1292) );
  NAND2XLM U1666 ( .A(n1291), .B(n1958), .Y(n1296) );
  OAI21XLM U1667 ( .A0(n1295), .A1(n1292), .B0(n1296), .Y(n1249) );
  AOI21XLM U1668 ( .A0(n1250), .A1(n1283), .B0(n1249), .Y(n1303) );
  OAI21XLM U1669 ( .A0(n1254), .A1(n1253), .B0(n1252), .Y(n1259) );
  CLKINVX1M U1670 ( .A(n1255), .Y(n1257) );
  NAND2XLM U1671 ( .A(n1257), .B(n1256), .Y(n1258) );
  XOR2XLM U1672 ( .A(n1259), .B(n1258), .Y(n1260) );
  MXI2XLM U1673 ( .A(n1261), .B(n1260), .S0(n1225), .Y(n1302) );
  NOR2XLM U1674 ( .A(n1302), .B(n1972), .Y(n1304) );
  CLKINVX1M U1675 ( .A(n1262), .Y(n1263) );
  NOR2XLM U1676 ( .A(n1263), .B(n1225), .Y(n1311) );
  NAND2XLM U1677 ( .A(n1264), .B(n1267), .Y(n1270) );
  NAND2XLM U1678 ( .A(n1302), .B(n1972), .Y(n1305) );
  NAND2XLM U1679 ( .A(n1311), .B(n1986), .Y(n1265) );
  OAI21XLM U1680 ( .A0(n1266), .A1(n1305), .B0(n1265), .Y(n1268) );
  NAND2XLM U1681 ( .A(n1268), .B(n1267), .Y(n1269) );
  CLKINVX1M U1682 ( .A(n1271), .Y(n1678) );
  MXI2XLM U1683 ( .A(n1273), .B(n1272), .S0(n1271), .Y(n1322) );
  NAND2XLM U1684 ( .A(n1271), .B(REG1_wire[0]), .Y(n1274) );
  NAND2XLM U1685 ( .A(n1274), .B(REG0_wire[2]), .Y(n1278) );
  CLKINVX1M U1686 ( .A(n1275), .Y(n1276) );
  NAND2XLM U1687 ( .A(n1271), .B(n1276), .Y(n1277) );
  NAND2XLM U1688 ( .A(n1278), .B(n1277), .Y(n1328) );
  CLKINVX1M U1689 ( .A(n1328), .Y(n1279) );
  NAND2XLM U1690 ( .A(n1855), .B(REG1_wire[0]), .Y(n1745) );
  NOR2XLM U1691 ( .A(n1745), .B(n1738), .Y(n1323) );
  NAND2XLM U1692 ( .A(n1745), .B(n1738), .Y(n1324) );
  OAI21XLM U1693 ( .A0(n1279), .A1(n1323), .B0(n1324), .Y(n1289) );
  CLKINVX1M U1694 ( .A(n1289), .Y(n1349) );
  NOR2XLM U1695 ( .A(n1322), .B(n1944), .Y(n1348) );
  CLKINVX1M U1696 ( .A(n1348), .Y(n1280) );
  NAND2XLM U1697 ( .A(n1322), .B(n1944), .Y(n1347) );
  NAND2XLM U1698 ( .A(n1280), .B(n1347), .Y(n1281) );
  XOR2XLM U1699 ( .A(n1349), .B(n1281), .Y(n1321) );
  CLKINVX1M U1700 ( .A(n1282), .Y(n1287) );
  CLKINVX1M U1701 ( .A(n1283), .Y(n1294) );
  CLKINVX1M U1702 ( .A(n1293), .Y(n1284) );
  NAND2XLM U1703 ( .A(n1284), .B(n1292), .Y(n1285) );
  XNOR2XLM U1704 ( .A(n1294), .B(n1285), .Y(n1286) );
  MXI2XLM U1705 ( .A(n1287), .B(n1286), .S0(n1271), .Y(n1356) );
  NOR2XLM U1706 ( .A(n1356), .B(n1958), .Y(n1350) );
  NOR2XLM U1707 ( .A(n1348), .B(n1350), .Y(n1290) );
  NAND2XLM U1708 ( .A(n1356), .B(n1958), .Y(n1351) );
  OAI21XLM U1709 ( .A0(n1350), .A1(n1347), .B0(n1351), .Y(n1288) );
  AOI21XLM U1710 ( .A0(n1290), .A1(n1289), .B0(n1288), .Y(n1342) );
  CLKINVX1M U1711 ( .A(n1291), .Y(n1301) );
  OAI21XLM U1712 ( .A0(n1294), .A1(n1293), .B0(n1292), .Y(n1299) );
  CLKINVX1M U1713 ( .A(n1295), .Y(n1297) );
  NAND2XLM U1714 ( .A(n1297), .B(n1296), .Y(n1298) );
  XOR2XLM U1715 ( .A(n1299), .B(n1298), .Y(n1300) );
  MXI2XLM U1716 ( .A(n1301), .B(n1300), .S0(n1271), .Y(n1346) );
  NOR2XLM U1717 ( .A(n1346), .B(n1972), .Y(n1343) );
  CLKINVX1M U1718 ( .A(n1302), .Y(n1310) );
  CLKINVX1M U1719 ( .A(n1303), .Y(n1308) );
  CLKINVX1M U1720 ( .A(n1304), .Y(n1306) );
  NAND2XLM U1721 ( .A(n1306), .B(n1305), .Y(n1307) );
  XOR2XLM U1722 ( .A(n1308), .B(n1307), .Y(n1309) );
  MXI2XLM U1723 ( .A(n1310), .B(n1309), .S0(n1271), .Y(n1368) );
  NOR2XLM U1724 ( .A(n1343), .B(n1362), .Y(n1314) );
  CLKINVX1M U1725 ( .A(n1311), .Y(n1312) );
  NOR2BXLM U1726 ( .AN(n1678), .B(n1312), .Y(n1377) );
  NOR2XLM U1727 ( .A(n1377), .B(n2000), .Y(n1313) );
  NOR2XLM U1728 ( .A(n1313), .B(REG1_wire[7]), .Y(n1318) );
  NAND2XLM U1729 ( .A(n1314), .B(n1318), .Y(n1320) );
  NAND2XLM U1730 ( .A(n1346), .B(n1972), .Y(n1358) );
  NAND2XLM U1731 ( .A(n1368), .B(n1986), .Y(n1363) );
  OAI21XLM U1732 ( .A0(n1362), .A1(n1358), .B0(n1363), .Y(n1317) );
  NAND2XLM U1733 ( .A(n1377), .B(n2000), .Y(n1315) );
  NOR2XLM U1734 ( .A(REG1_wire[7]), .B(n1315), .Y(n1316) );
  AOI21XLM U1735 ( .A0(n1318), .A1(n1317), .B0(n1316), .Y(n1319) );
  CLKINVX1M U1736 ( .A(n941), .Y(n1789) );
  MX2XLM U1737 ( .A(n1322), .B(n1321), .S0(n1789), .Y(n1335) );
  NOR2XLM U1738 ( .A(n1335), .B(n1958), .Y(n1338) );
  CLKINVX1M U1739 ( .A(n1323), .Y(n1325) );
  NAND2XLM U1740 ( .A(n1325), .B(n1324), .Y(n1326) );
  XNOR2XLM U1741 ( .A(n1328), .B(n1326), .Y(n1327) );
  MX2XLM U1742 ( .A(n1328), .B(n1327), .S0(n1789), .Y(n1334) );
  NOR2XLM U1743 ( .A(n1334), .B(n1944), .Y(n1329) );
  NOR2XLM U1744 ( .A(n1338), .B(n1329), .Y(n1341) );
  AOI21XLM U1745 ( .A0(n1789), .A1(REG1_wire[0]), .B0(n1855), .Y(n1330) );
  AOI2BB1XLM U1746 ( .A0N(n1745), .A1N(n941), .B0(n1330), .Y(n1333) );
  NAND2XLM U1747 ( .A(n1742), .B(REG1_wire[0]), .Y(n1388) );
  NOR2XLM U1748 ( .A(n1388), .B(n1738), .Y(n1332) );
  NAND2XLM U1749 ( .A(n1388), .B(n1738), .Y(n1331) );
  OAI21XLM U1750 ( .A0(n1333), .A1(n1332), .B0(n1331), .Y(n1340) );
  NAND2XLM U1751 ( .A(n1334), .B(n1944), .Y(n1337) );
  NAND2XLM U1752 ( .A(n1335), .B(n1958), .Y(n1336) );
  OAI21XLM U1753 ( .A0(n1338), .A1(n1337), .B0(n1336), .Y(n1339) );
  AOI21XLM U1754 ( .A0(n1341), .A1(n1340), .B0(n1339), .Y(n1386) );
  CLKINVX1M U1755 ( .A(n1342), .Y(n1361) );
  CLKINVX1M U1756 ( .A(n1343), .Y(n1360) );
  NAND2XLM U1757 ( .A(n1360), .B(n1358), .Y(n1344) );
  XNOR2XLM U1758 ( .A(n1361), .B(n1344), .Y(n1345) );
  MX2XLM U1759 ( .A(n1346), .B(n1345), .S0(n1789), .Y(n1372) );
  NOR2XLM U1760 ( .A(n1372), .B(n1986), .Y(n1375) );
  OAI21XLM U1761 ( .A0(n1349), .A1(n1348), .B0(n1347), .Y(n1354) );
  CLKINVX1M U1762 ( .A(n1350), .Y(n1352) );
  XNOR2XLM U1763 ( .A(n1354), .B(n1353), .Y(n1355) );
  MX2XLM U1764 ( .A(n1356), .B(n1355), .S0(n1789), .Y(n1371) );
  NOR2XLM U1765 ( .A(n1371), .B(n1972), .Y(n1357) );
  CLKINVX1M U1766 ( .A(n1358), .Y(n1359) );
  AOI21XLM U1767 ( .A0(n1361), .A1(n1360), .B0(n1359), .Y(n1366) );
  NAND2XLM U1768 ( .A(n1364), .B(n1363), .Y(n1365) );
  XOR2XLM U1769 ( .A(n1366), .B(n1365), .Y(n1367) );
  MX2XLM U1770 ( .A(n1368), .B(n1367), .S0(n1789), .Y(n1376) );
  NOR2XLM U1771 ( .A(n1376), .B(n2000), .Y(n1369) );
  NOR2XLM U1772 ( .A(REG0_wire[7]), .B(n1927), .Y(n1404) );
  NOR2XLM U1773 ( .A(n1369), .B(n1404), .Y(n1382) );
  NAND2XLM U1774 ( .A(n1370), .B(n1382), .Y(n1385) );
  NAND2XLM U1775 ( .A(n1371), .B(n1972), .Y(n1374) );
  NAND2XLM U1776 ( .A(n1372), .B(n1986), .Y(n1373) );
  OAI21XLM U1777 ( .A0(n1375), .A1(n1374), .B0(n1373), .Y(n1383) );
  NOR2BXLM U1778 ( .AN(n1377), .B(n1789), .Y(n1378) );
  NAND2XLM U1779 ( .A(n1378), .B(n1927), .Y(n1379) );
  OAI21XLM U1780 ( .A0(n1404), .A1(n1380), .B0(n1379), .Y(n1381) );
  AOI21XLM U1781 ( .A0(n1383), .A1(n1382), .B0(n1381), .Y(n1384) );
  OAI21XLM U1782 ( .A0(n1386), .A1(n1385), .B0(n1384), .Y(n1420) );
  CLKINVX1M U1783 ( .A(n1387), .Y(n1779) );
  OAI21XLM U1784 ( .A0(REG1_wire[0]), .A1(n1742), .B0(n1388), .Y(n1407) );
  NOR2XLM U1785 ( .A(REG1_wire[1]), .B(n1855), .Y(n1739) );
  NOR2XLM U1786 ( .A(REG0_wire[1]), .B(n1738), .Y(n1740) );
  AOI2BB1XLM U1787 ( .A0N(n1739), .A1N(n1388), .B0(n1740), .Y(n1389) );
  NOR2XLM U1788 ( .A(REG1_wire[2]), .B(n1780), .Y(n1744) );
  NAND2XLM U1789 ( .A(n1780), .B(REG1_wire[2]), .Y(n1746) );
  OAI21XLM U1790 ( .A0(n1389), .A1(n1744), .B0(n1746), .Y(n1390) );
  NAND2XLM U1791 ( .A(n1958), .B(REG0_wire[3]), .Y(n1748) );
  NOR2XLM U1792 ( .A(REG0_wire[3]), .B(n1958), .Y(n1749) );
  AOI21XLM U1793 ( .A0(n1390), .A1(n1748), .B0(n1749), .Y(n1391) );
  NOR2XLM U1794 ( .A(REG1_wire[4]), .B(n1656), .Y(n1752) );
  NAND2XLM U1795 ( .A(n1656), .B(REG1_wire[4]), .Y(n1754) );
  OAI21XLM U1796 ( .A0(n1391), .A1(n1752), .B0(n1754), .Y(n1393) );
  CLKINVX1M U1797 ( .A(n1392), .Y(n1756) );
  AOI21XLM U1798 ( .A0(n1393), .A1(n1751), .B0(n1756), .Y(n1394) );
  NOR2XLM U1799 ( .A(REG1_wire[6]), .B(n1618), .Y(n1761) );
  NAND2XLM U1800 ( .A(n1618), .B(REG1_wire[6]), .Y(n1401) );
  OAI21XLM U1801 ( .A0(n1394), .A1(n1761), .B0(n1401), .Y(n1395) );
  NAND2XLM U1802 ( .A(n1927), .B(REG0_wire[7]), .Y(n1759) );
  AOI21XLM U1803 ( .A0(n1395), .A1(n1759), .B0(n1404), .Y(n1398) );
  AOI21XLM U1804 ( .A0(REG1_wire[0]), .A1(REG0_wire[0]), .B0(n1399), .Y(n1400)
         );
  AOI211XLM U1805 ( .A0(n1664), .A1(n1407), .B0(n1773), .C0(n1400), .Y(n1413)
         );
  CLKINVX1M U1806 ( .A(n1401), .Y(n1757) );
  NOR2XLM U1807 ( .A(n1757), .B(n1761), .Y(n1567) );
  CLKINVX1M U1808 ( .A(n1754), .Y(n1402) );
  NOR2XLM U1809 ( .A(n1402), .B(n1752), .Y(n1590) );
  NOR2XLM U1810 ( .A(n1740), .B(n1739), .Y(n1795) );
  CLKINVX1M U1811 ( .A(n1748), .Y(n1403) );
  NOR2XLM U1812 ( .A(n1749), .B(n1403), .Y(n1651) );
  CLKINVX1M U1813 ( .A(n1404), .Y(n1760) );
  NAND2XLM U1814 ( .A(n1759), .B(n1760), .Y(n1579) );
  CLKINVX1M U1815 ( .A(n1744), .Y(n1405) );
  NAND2XLM U1816 ( .A(n1746), .B(n1405), .Y(n1663) );
  OR4X1M U1817 ( .A(n1407), .B(n1579), .C(n1406), .D(n1663), .Y(n1408) );
  NOR4XLM U1818 ( .A(n1765), .B(n1410), .C(n1409), .D(n1408), .Y(n1411) );
  AOI21XLM U1819 ( .A0(REG1_wire[0]), .A1(n1665), .B0(n1411), .Y(n1412) );
  OAI211XLM U1820 ( .A0(n1855), .A1(n1779), .B0(n1413), .C0(n1412), .Y(n1414)
         );
  AOI21XLM U1821 ( .A0(n1784), .A1(n1769), .B0(n2017), .Y(n1415) );
  OAI21XLM U1822 ( .A0(n1415), .A1(n1665), .B0(REG0_wire[0]), .Y(n1416) );
  OAI2B11XLM U1823 ( .A1N(\C78/DATA15_0 ), .A0(n1418), .B0(n1417), .C0(n1416), 
        .Y(n1419) );
  AO21XLM U1824 ( .A0(n1420), .A1(n1790), .B0(n1419), .Y(
        \ALU_inst/ALU_OUT_Comb [0]) );
  AOI22XLM U1825 ( .A0(n1422), .A1(n1561), .B0(n1421), .B1(n1922), .Y(n919) );
  AOI21XLM U1826 ( .A0(n1432), .A1(n1424), .B0(n1423), .Y(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [0]) );
  NAND2XLM U1827 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ), 
        .B(n1922), .Y(n1440) );
  AOI22XLM U1828 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [0]), .A1(n1440), .B0(n1428), .B1(n1427), .Y(n759) );
  OAI21XLM U1829 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ), .A1(n1427), .B0(n1922), .Y(n1426) );
  AOI22XLM U1830 ( .A0(\UART_TOP_inst/UART_TX_INST/serializer_inst/counter [2]), .A1(n1431), .B0(n1430), .B1(n1429), .Y(n758) );
  NOR2XLM U1831 ( .A(\ASYNC_FIFO_inst/r_addr [1]), .B(n1432), .Y(n1896) );
  AOI21XLM U1832 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][3] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1434) );
  NOR2XLM U1833 ( .A(\ASYNC_FIFO_inst/r_addr [1]), .B(
        \ASYNC_FIFO_inst/r_addr [0]), .Y(n1907) );
  NOR2BXLM U1834 ( .AN(\ASYNC_FIFO_inst/r_addr [1]), .B(
        \ASYNC_FIFO_inst/r_addr [0]), .Y(n1902) );
  AOI22XLM U1835 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][3] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][3] ), .Y(n1433) );
  OAI211XLM U1836 ( .A0(n1900), .A1(n1435), .B0(n1434), .C0(n1433), .Y(n1439)
         );
  CLKINVX1M U1837 ( .A(n1900), .Y(n1901) );
  AOI22XLM U1838 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][3] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][3] ), .Y(n1436) );
  OAI211XLM U1839 ( .A0(n1437), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1436), .Y(n1438) );
  AOI32XLM U1840 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][3] ), .A1(
        n1439), .A2(n1907), .B0(n1438), .B1(n1439), .Y(n1913) );
  CLKINVX1M U1841 ( .A(n1440), .Y(n1920) );
  AOI22XLM U1842 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [4]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [3]), .Y(
        n1441) );
  OAI21XLM U1843 ( .A0(n1922), .A1(n1913), .B0(n1441), .Y(n689) );
  AOI21XLM U1844 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][0] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1443) );
  AOI22XLM U1845 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][0] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][0] ), .Y(n1442) );
  OAI211XLM U1846 ( .A0(n1900), .A1(n1444), .B0(n1443), .C0(n1442), .Y(n1448)
         );
  AOI22XLM U1847 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][0] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][0] ), .Y(n1445) );
  OAI211XLM U1848 ( .A0(n1446), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1445), .Y(n1447) );
  AOI32XLM U1849 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][0] ), .A1(
        n1448), .A2(n1907), .B0(n1447), .B1(n1448), .Y(n1909) );
  AOI22XLM U1850 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [1]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [0]), .Y(
        n1449) );
  OAI21XLM U1851 ( .A0(n1922), .A1(n1909), .B0(n1449), .Y(n692) );
  AOI21XLM U1852 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][1] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1451) );
  AOI22XLM U1853 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][1] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][1] ), .Y(n1450) );
  OAI211XLM U1854 ( .A0(n1900), .A1(n1452), .B0(n1451), .C0(n1450), .Y(n1456)
         );
  AOI22XLM U1855 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][1] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][1] ), .Y(n1453) );
  OAI211XLM U1856 ( .A0(n1454), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1453), .Y(n1455) );
  AOI32XLM U1857 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][1] ), .A1(
        n1456), .A2(n1907), .B0(n1455), .B1(n1456), .Y(n1910) );
  AOI22XLM U1858 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [2]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [1]), .Y(
        n1457) );
  AOI21XLM U1859 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][5] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1459) );
  AOI22XLM U1860 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][5] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][5] ), .Y(n1458) );
  OAI211XLM U1861 ( .A0(n1900), .A1(n1460), .B0(n1459), .C0(n1458), .Y(n1464)
         );
  AOI22XLM U1862 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][5] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][5] ), .Y(n1461) );
  OAI211XLM U1863 ( .A0(n1462), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1461), .Y(n1463) );
  AOI32XLM U1864 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][5] ), .A1(
        n1464), .A2(n1907), .B0(n1463), .B1(n1464), .Y(n1894) );
  AOI22XLM U1865 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [6]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [5]), .Y(
        n1465) );
  OAI21XLM U1866 ( .A0(n1922), .A1(n1894), .B0(n1465), .Y(n687) );
  AOI21XLM U1867 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][2] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1467) );
  AOI22XLM U1868 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][2] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][2] ), .Y(n1466) );
  AOI22XLM U1869 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][2] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][2] ), .Y(n1469) );
  OAI211XLM U1870 ( .A0(n1470), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1469), .Y(n1471) );
  AOI22XLM U1871 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [3]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [2]), .Y(
        n1473) );
  OAI21XLM U1872 ( .A0(n1922), .A1(n1911), .B0(n1473), .Y(n690) );
  AOI21XLM U1873 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][6] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1475) );
  AOI22XLM U1874 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][6] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][6] ), .Y(n1474) );
  OAI211XLM U1875 ( .A0(n1900), .A1(n1476), .B0(n1475), .C0(n1474), .Y(n1480)
         );
  AOI22XLM U1876 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][6] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][6] ), .Y(n1477) );
  OAI211XLM U1877 ( .A0(n1478), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1477), .Y(n1479) );
  AOI32XLM U1878 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][6] ), .A1(
        n1480), .A2(n1907), .B0(n1479), .B1(n1480), .Y(n1895) );
  AOI22XLM U1879 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [7]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [6]), .Y(
        n1481) );
  OAI21XLM U1880 ( .A0(n1922), .A1(n1895), .B0(n1481), .Y(n686) );
  AOI21XLM U1881 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][4] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1483) );
  AOI22XLM U1882 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][4] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][4] ), .Y(n1482) );
  OAI211XLM U1883 ( .A0(n1900), .A1(n1484), .B0(n1483), .C0(n1482), .Y(n1488)
         );
  AOI22XLM U1884 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][4] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][4] ), .Y(n1485) );
  OAI211XLM U1885 ( .A0(n1486), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1485), .Y(n1487) );
  AOI32XLM U1886 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][4] ), .A1(
        n1488), .A2(n1907), .B0(n1487), .B1(n1488), .Y(n1914) );
  AOI22XLM U1887 ( .A0(n1489), .A1(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [5]), .B0(n1920), 
        .B1(\UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [4]), .Y(
        n1490) );
  OAI21XLM U1888 ( .A0(n1922), .A1(n1914), .B0(n1490), .Y(n688) );
  NOR3XLM U1889 ( .A(n1493), .B(n1564), .C(n1491), .Y(prescale_out_wire[1]) );
  AOI211XLM U1890 ( .A0(REG2_wire[6]), .A1(n1493), .B0(n1492), .C0(n1491), .Y(
        n1495) );
  NAND2XLM U1891 ( .A(n1495), .B(n1494), .Y(prescale_out_wire[0]) );
  AOI22XLM U1892 ( .A0(n1500), .A1(n1497), .B0(n1496), .B1(n1499), .Y(n873) );
  AOI22XLM U1893 ( .A0(n1500), .A1(n1541), .B0(n1498), .B1(n1499), .Y(n875) );
  CLKINVX1M U1894 ( .A(RX_OUT_P_wire[0]), .Y(n1543) );
  AOI22XLM U1895 ( .A0(n1500), .A1(n1496), .B0(n1543), .B1(n1499), .Y(n872) );
  AOI22XLM U1896 ( .A0(n1500), .A1(n1538), .B0(n1539), .B1(n1499), .Y(n877) );
  AOI22XLM U1897 ( .A0(n1500), .A1(n1498), .B0(n1497), .B1(n1499), .Y(n874) );
  AOI22XLM U1898 ( .A0(n1500), .A1(n1539), .B0(n1541), .B1(n1499), .Y(n876) );
  NAND2XLM U1899 ( .A(n1501), .B(n1801), .Y(n1504) );
  NAND2XLM U1900 ( .A(n1504), .B(\UART_TOP_inst/UART_RX_INST/strt_glitch ), 
        .Y(n1502) );
  OAI21XLM U1901 ( .A0(n1504), .A1(n1503), .B0(n1502), .Y(n889) );
  NAND2XLM U1902 ( .A(n1506), .B(
        \UART_TOP_inst/UART_RX_INST/data_sampling_inst/samples [2]), .Y(n1505)
         );
  OAI2B1XLM U1903 ( .A1N(RX_IN), .A0(n1506), .B0(n1505), .Y(n871) );
  NAND2BXLM U1904 ( .AN(n1507), .B(\UART_TOP_inst/UART_RX_INST/strt_glitch ), 
        .Y(n1800) );
  OAI211XLM U1905 ( .A0(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), .A1(n1800), .B0(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]), 
        .C0(n1799), .Y(n1512) );
  AOI31XLM U1906 ( .A0(REG2_wire[0]), .A1(n1804), .A2(n1509), .B0(n1508), .Y(
        n1511) );
  OAI2BB1XLM U1907 ( .A0N(n1512), .A1N(n1511), .B0(n1510), .Y(n1513) );
  OAI31XLM U1908 ( .A0(RX_IN), .A1(n1799), .A2(n1514), .B0(n1513), .Y(n930) );
  CLKINVX1M U1909 ( .A(n1534), .Y(n1520) );
  AOI32XLM U1910 ( .A0(n1799), .A1(n1517), .A2(n1520), .B0(n1516), .B1(n1517), 
        .Y(n1519) );
  OAI32XLM U1911 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [3]), .A1(n1533), 
        .A2(n1520), .B0(n1519), .B1(n1518), .Y(n885) );
  NAND2XLM U1912 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [0]), .B(
        \UART_TOP_inst/UART_RX_INST/edge_cnt [1]), .Y(n1525) );
  AOI21XLM U1913 ( .A0(n1535), .A1(n1522), .B0(n1521), .Y(n1524) );
  OAI32XLM U1914 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [2]), .A1(n1533), 
        .A2(n1525), .B0(n1524), .B1(n1523), .Y(n886) );
  AOI21BXLM U1915 ( .A0(n1526), .A1(n1819), .B0N(n1818), .Y(n1530) );
  CLKINVX1M U1916 ( .A(n1526), .Y(n1527) );
  NAND2XLM U1917 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [1]), .B(n1817), .Y(
        n1531) );
  AOI22XLM U1918 ( .A0(\UART_TOP_inst/UART_RX_INST/bit_cnt [2]), .A1(n1530), 
        .B0(n1531), .B1(n1532), .Y(n880) );
  CLKINVX1M U1919 ( .A(\UART_TOP_inst/UART_RX_INST/bit_cnt [3]), .Y(n1529) );
  OAI32XLM U1920 ( .A0(\UART_TOP_inst/UART_RX_INST/bit_cnt [3]), .A1(n1532), 
        .A2(n1531), .B0(n1530), .B1(n1529), .Y(n924) );
  NAND3XLM U1921 ( .A(\UART_TOP_inst/UART_RX_INST/edge_cnt [3]), .B(n1535), 
        .C(n1534), .Y(n1816) );
  AOI32XLM U1922 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [3]), .A1(n925), 
        .A2(n1534), .B0(n1533), .B1(n925), .Y(n1814) );
  AOI21XLM U1923 ( .A0(n1535), .A1(n1815), .B0(n1814), .Y(n1537) );
  OAI32XLM U1924 ( .A0(\UART_TOP_inst/UART_RX_INST/edge_cnt [5]), .A1(n1815), 
        .A2(n1816), .B0(n1537), .B1(n1536), .Y(n883) );
  AOI22XLM U1925 ( .A0(n1538), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1870), .Y(\DATA_SYNC_inst/N11 ) );
  CLKINVX1M U1926 ( .A(RX_P_DATA_wire[5]), .Y(n1869) );
  CLKINVX1M U1927 ( .A(RX_P_DATA_wire[7]), .Y(n1842) );
  AOI22XLM U1928 ( .A0(n1540), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1842), .Y(\DATA_SYNC_inst/N12 ) );
  AOI22XLM U1929 ( .A0(n1541), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1868), .Y(\DATA_SYNC_inst/N9 ) );
  AOI22XLM U1930 ( .A0(n1543), .A1(\DATA_SYNC_inst/Pulse_Gen_wire ), .B0(n1542), .B1(n1843), .Y(\DATA_SYNC_inst/N5 ) );
  NAND2XLM U1931 ( .A(\SYS_CTRL_inst/current_state [1]), .B(
        \SYS_CTRL_inst/current_state [3]), .Y(n1687) );
  NAND4XLM U1932 ( .A(RX_P_DATA_wire[1]), .B(RX_P_DATA_wire[5]), .C(n1873), 
        .D(n1870), .Y(n1544) );
  NOR4XLM U1933 ( .A(n1554), .B(n1872), .C(n1842), .D(n1544), .Y(n1684) );
  AOI31XLM U1934 ( .A0(RX_P_DATA_wire[4]), .A1(RX_P_DATA_wire[0]), .A2(n1684), 
        .B0(n1545), .Y(n1548) );
  AOI22XLM U1935 ( .A0(n1551), .A1(OUT_Valid_wire), .B0(n1550), .B1(n1549), 
        .Y(n1556) );
  NOR2XLM U1936 ( .A(\SYS_CTRL_inst/current_state [0]), .B(n1552), .Y(n1690)
         );
  OAI21XLM U1937 ( .A0(n1690), .A1(n1554), .B0(n1553), .Y(n1555) );
  OAI211XLM U1938 ( .A0(n1687), .A1(n1557), .B0(n1556), .C0(n1555), .Y(n928)
         );
  CLKINVX1M U1939 ( .A(n1558), .Y(n1821) );
  NAND2XLM U1940 ( .A(n1559), .B(n1821), .Y(n2013) );
  CLKINVX1M U1941 ( .A(n1813), .Y(n1565) );
  AOI22XLM U1942 ( .A0(n1813), .A1(n1842), .B0(n1560), .B1(n1565), .Y(n898) );
  AOI22XLM U1943 ( .A0(n1813), .A1(n1843), .B0(n1561), .B1(n1565), .Y(n897) );
  AOI22XLM U1944 ( .A0(n1813), .A1(n1869), .B0(n1562), .B1(n1565), .Y(n892) );
  AOI22XLM U1945 ( .A0(n1813), .A1(n1868), .B0(n1563), .B1(n1565), .Y(n893) );
  AOI22XLM U1946 ( .A0(n1813), .A1(n1874), .B0(n1852), .B1(n1565), .Y(n896) );
  AOI22XLM U1947 ( .A0(n1813), .A1(n1870), .B0(n1564), .B1(n1565), .Y(n891) );
  AOI22XLM U1948 ( .A0(n1813), .A1(n1872), .B0(n1566), .B1(n1565), .Y(n894) );
  CLKINVX1M U1949 ( .A(n1664), .Y(n1796) );
  AOI2BB2XLM U1950 ( .B0(n1776), .B1(REG0_wire[5]), .A0N(n1796), .A1N(n1567), 
        .Y(n1569) );
  NAND2XLM U1951 ( .A(n1618), .B(n2000), .Y(n1570) );
  AOI22XLM U1952 ( .A0(n1665), .A1(n1570), .B0(n1775), .B1(n1719), .Y(n1568)
         );
  OAI211XLM U1953 ( .A0(n1931), .A1(n1779), .B0(n1569), .C0(n1568), .Y(n1572)
         );
  OAI22XLM U1954 ( .A0(n1784), .A1(n1719), .B0(n1782), .B1(n1570), .Y(n1571)
         );
  AOI211XLM U1955 ( .A0(\intadd_6/SUM[2] ), .A1(n1673), .B0(n1572), .C0(n1571), 
        .Y(n1574) );
  OAI211XLM U1956 ( .A0(n1575), .A1(n1677), .B0(n1574), .C0(n1573), .Y(
        \ALU_inst/ALU_OUT_Comb [6]) );
  NAND2XLM U1957 ( .A(n1931), .B(n1927), .Y(n1580) );
  CLKINVX1M U1958 ( .A(n1580), .Y(n1586) );
  OAI21XLM U1959 ( .A0(\intadd_1/SUM[1] ), .A1(\intadd_4/SUM[0] ), .B0(
        \intadd_3/SUM[0] ), .Y(n1576) );
  OAI2BB1XLM U1960 ( .A0N(\intadd_1/SUM[1] ), .A1N(\intadd_4/SUM[0] ), .B0(
        n1576), .Y(n1625) );
  CLKINVX1M U1961 ( .A(\intadd_6/n1 ), .Y(n1628) );
  CLKINVX1M U1962 ( .A(\intadd_1/SUM[2] ), .Y(n1627) );
  OAI21XLM U1963 ( .A0(n1625), .A1(n1578), .B0(n1673), .Y(n1577) );
  AOI21XLM U1964 ( .A0(n1625), .A1(n1578), .B0(n1577), .Y(n1584) );
  AOI22XLM U1965 ( .A0(n1776), .A1(REG0_wire[6]), .B0(n1664), .B1(n1579), .Y(
        n1582) );
  AOI22XLM U1966 ( .A0(n1665), .A1(n1580), .B0(n1775), .B1(n1601), .Y(n1581)
         );
  OAI211XLM U1967 ( .A0(n1784), .A1(n1601), .B0(n1582), .C0(n1581), .Y(n1583)
         );
  AOI211XLM U1968 ( .A0(n1586), .A1(n1585), .B0(n1584), .C0(n1583), .Y(n1588)
         );
  NAND2XLM U1969 ( .A(\C78/DATA15_7 ), .B(n1674), .Y(n1587) );
  AOI2BB2XLM U1970 ( .B0(n1776), .B1(REG0_wire[3]), .A0N(n1796), .A1N(n1590), 
        .Y(n1592) );
  NAND2XLM U1971 ( .A(n1656), .B(n1972), .Y(n1593) );
  NAND2XLM U1972 ( .A(REG0_wire[4]), .B(REG1_wire[4]), .Y(n1616) );
  AOI22XLM U1973 ( .A0(n1665), .A1(n1593), .B0(n1775), .B1(n1616), .Y(n1591)
         );
  OAI211XLM U1974 ( .A0(n1647), .A1(n1779), .B0(n1592), .C0(n1591), .Y(n1595)
         );
  OAI22XLM U1975 ( .A0(n1784), .A1(n1616), .B0(n1782), .B1(n1593), .Y(n1594)
         );
  AOI211XLM U1976 ( .A0(\intadd_7/SUM[2] ), .A1(n1673), .B0(n1595), .C0(n1594), 
        .Y(n1597) );
  NAND2XLM U1977 ( .A(\C78/DATA15_4 ), .B(n1674), .Y(n1596) );
  OAI211XLM U1978 ( .A0(n1598), .A1(n1677), .B0(n1597), .C0(n1596), .Y(
        \ALU_inst/ALU_OUT_Comb [4]) );
  CLKINVX1M U1979 ( .A(n1599), .Y(n1600) );
  OAI2BB1XLM U1980 ( .A0N(n1673), .A1N(\intadd_2/SUM[3] ), .B0(n1600), .Y(
        \ALU_inst/ALU_OUT_Comb [13]) );
  OAI31XLM U1981 ( .A0(n1602), .A1(n1769), .A2(n1601), .B0(n1600), .Y(
        \ALU_inst/ALU_OUT_Comb [15]) );
  OAI21XLM U1982 ( .A0(\intadd_2/SUM[2] ), .A1(\intadd_0/n1 ), .B0(
        \intadd_5/n1 ), .Y(n1603) );
  OAI21XLM U1983 ( .A0(n1605), .A1(n1604), .B0(n1603), .Y(\intadd_2/A[3] ) );
  NAND2XLM U1984 ( .A(REG0_wire[6]), .B(REG1_wire[5]), .Y(n1713) );
  NOR2XLM U1985 ( .A(n1931), .B(n1972), .Y(n1712) );
  NOR2BXLM U1986 ( .AN(n1713), .B(n1712), .Y(n1607) );
  NAND2XLM U1987 ( .A(REG0_wire[4]), .B(REG1_wire[7]), .Y(n1711) );
  CLKINVX1M U1988 ( .A(n1712), .Y(n1606) );
  OAI22XLM U1989 ( .A0(n1607), .A1(n1711), .B0(n1606), .B1(n1713), .Y(
        \intadd_2/A[2] ) );
  NAND2XLM U1990 ( .A(REG0_wire[7]), .B(REG1_wire[2]), .Y(n1639) );
  NAND2XLM U1991 ( .A(REG0_wire[2]), .B(REG1_wire[7]), .Y(n1641) );
  NAND2XLM U1992 ( .A(REG0_wire[6]), .B(REG1_wire[1]), .Y(n1646) );
  NOR2XLM U1993 ( .A(n1639), .B(n1646), .Y(n1640) );
  OAI21BXLM U1994 ( .A0(n1639), .A1(n1641), .B0N(n1640), .Y(n1609) );
  CLKINVX1M U1995 ( .A(n1609), .Y(n1720) );
  CLKINVX1M U1996 ( .A(n1722), .Y(n1608) );
  OAI21XLM U1997 ( .A0(n1609), .A1(n1608), .B0(n1721), .Y(n1610) );
  OAI21XLM U1998 ( .A0(\intadd_0/SUM[3] ), .A1(\intadd_1/n1 ), .B0(
        \intadd_3/n1 ), .Y(n1611) );
  OAI21XLM U1999 ( .A0(n1613), .A1(n1612), .B0(n1611), .Y(\intadd_0/A[4] ) );
  NOR2XLM U2000 ( .A(n1647), .B(n1958), .Y(n1730) );
  CLKINVX1M U2001 ( .A(n1730), .Y(n1617) );
  CLKINVX1M U2002 ( .A(n1616), .Y(n1731) );
  AOI22XLM U2003 ( .A0(REG0_wire[7]), .A1(REG1_wire[1]), .B0(REG0_wire[6]), 
        .B1(REG1_wire[2]), .Y(n1614) );
  NOR2XLM U2004 ( .A(n1614), .B(n1640), .Y(n1729) );
  OAI21XLM U2005 ( .A0(n1731), .A1(n1730), .B0(n1729), .Y(n1615) );
  OAI21XLM U2006 ( .A0(n1617), .A1(n1616), .B0(n1615), .Y(n1724) );
  CLKINVX1M U2007 ( .A(n1724), .Y(n1624) );
  NOR3XLM U2008 ( .A(n1931), .B(n1619), .C(n1618), .Y(n1644) );
  NOR2XLM U2009 ( .A(n1855), .B(n1927), .Y(n1727) );
  NOR2XLM U2010 ( .A(n1644), .B(n1727), .Y(n1621) );
  NAND2XLM U2011 ( .A(REG0_wire[3]), .B(REG1_wire[5]), .Y(n1728) );
  CLKINVX1M U2012 ( .A(n1727), .Y(n1620) );
  CLKINVX1M U2013 ( .A(n1723), .Y(n1623) );
  NOR2XLM U2014 ( .A(n1656), .B(n1986), .Y(n1725) );
  OAI21XLM U2015 ( .A0(n1723), .A1(n1724), .B0(n1725), .Y(n1622) );
  OAI21XLM U2016 ( .A0(n1624), .A1(n1623), .B0(n1622), .Y(\intadd_0/A[3] ) );
  OAI21XLM U2017 ( .A0(\intadd_1/SUM[2] ), .A1(\intadd_6/n1 ), .B0(n1625), .Y(
        n1626) );
  OAI21XLM U2018 ( .A0(n1628), .A1(n1627), .B0(n1626), .Y(\intadd_1/A[3] ) );
  NOR2XLM U2019 ( .A(n1668), .B(n1944), .Y(n1737) );
  CLKINVX1M U2020 ( .A(n1737), .Y(n1632) );
  AOI22XLM U2021 ( .A0(REG0_wire[4]), .A1(REG1_wire[1]), .B0(REG0_wire[5]), 
        .B1(REG1_wire[0]), .Y(n1629) );
  NOR2XLM U2022 ( .A(\intadd_4/A[0] ), .B(n1629), .Y(n1735) );
  CLKINVX1M U2023 ( .A(n1735), .Y(n1631) );
  OAI21XLM U2024 ( .A0(n1735), .A1(n1737), .B0(n1736), .Y(n1630) );
  OAI21XLM U2025 ( .A0(n1632), .A1(n1631), .B0(n1630), .Y(\intadd_1/A[1] ) );
  NOR2XLM U2026 ( .A(\intadd_7/n1 ), .B(\intadd_6/SUM[1] ), .Y(n1636) );
  OAI22XLM U2027 ( .A0(n1636), .A1(n1635), .B0(n1634), .B1(n1633), .Y(
        \intadd_6/A[2] ) );
  NAND2XLM U2028 ( .A(REG0_wire[4]), .B(REG1_wire[0]), .Y(n1637) );
  AOI21XLM U2029 ( .A0(n1638), .A1(n1637), .B0(\intadd_1/A[0] ), .Y(
        \intadd_6/B[0] ) );
  NAND2XLM U2030 ( .A(REG0_wire[2]), .B(REG1_wire[2]), .Y(n1670) );
  CLKINVX1M U2031 ( .A(n1670), .Y(\intadd_6/A[0] ) );
  NOR2XLM U2032 ( .A(n1640), .B(n1639), .Y(n1642) );
  XNOR2XLM U2033 ( .A(n1642), .B(n1641), .Y(\intadd_0/B[2] ) );
  NAND2XLM U2034 ( .A(REG0_wire[3]), .B(REG1_wire[3]), .Y(n1652) );
  CLKINVX1M U2035 ( .A(n1652), .Y(\intadd_4/CI ) );
  AOI22XLM U2036 ( .A0(REG0_wire[5]), .A1(REG1_wire[1]), .B0(REG0_wire[6]), 
        .B1(REG1_wire[0]), .Y(n1643) );
  NOR2XLM U2037 ( .A(\intadd_0/A[0] ), .B(n1643), .Y(\intadd_3/B[0] ) );
  NAND2XLM U2038 ( .A(REG0_wire[7]), .B(REG1_wire[0]), .Y(n1645) );
  AOI21XLM U2039 ( .A0(n1646), .A1(n1645), .B0(n1644), .Y(n1732) );
  NOR2XLM U2040 ( .A(n1647), .B(n1944), .Y(n1648) );
  NAND2XLM U2041 ( .A(REG0_wire[0]), .B(REG1_wire[7]), .Y(n1734) );
  CLKINVX1M U2042 ( .A(n1732), .Y(n1649) );
  CLKINVX1M U2043 ( .A(n1648), .Y(n1733) );
  OAI22XLM U2044 ( .A0(n1650), .A1(n1734), .B0(n1649), .B1(n1733), .Y(
        \intadd_0/A[1] ) );
  NAND2XLM U2045 ( .A(n1668), .B(n1958), .Y(n1653) );
  OAI22XLM U2046 ( .A0(n1784), .A1(n1652), .B0(n1782), .B1(n1653), .Y(n1658)
         );
  AOI2BB2XLM U2047 ( .B0(n1776), .B1(REG0_wire[2]), .A0N(n1796), .A1N(n1651), 
        .Y(n1655) );
  AOI22XLM U2048 ( .A0(n1665), .A1(n1653), .B0(n1775), .B1(n1652), .Y(n1654)
         );
  OAI211XLM U2049 ( .A0(n1656), .A1(n1779), .B0(n1655), .C0(n1654), .Y(n1657)
         );
  AOI211XLM U2050 ( .A0(n1673), .A1(\intadd_7/SUM[1] ), .B0(n1658), .C0(n1657), 
        .Y(n1660) );
  NAND2XLM U2051 ( .A(\C78/DATA15_3 ), .B(n1674), .Y(n1659) );
  OAI211XLM U2052 ( .A0(n1661), .A1(n1677), .B0(n1660), .C0(n1659), .Y(
        \ALU_inst/ALU_OUT_Comb [3]) );
  AOI22XLM U2053 ( .A0(REG0_wire[2]), .A1(REG1_wire[1]), .B0(REG0_wire[3]), 
        .B1(REG1_wire[0]), .Y(n1662) );
  NOR2XLM U2054 ( .A(n1662), .B(n1709), .Y(\intadd_7/A[1] ) );
  AOI22XLM U2055 ( .A0(n1776), .A1(REG0_wire[1]), .B0(n1664), .B1(n1663), .Y(
        n1667) );
  NAND2XLM U2056 ( .A(n1780), .B(n1944), .Y(n1669) );
  AOI22XLM U2057 ( .A0(n1665), .A1(n1669), .B0(n1775), .B1(n1670), .Y(n1666)
         );
  OAI211XLM U2058 ( .A0(n1668), .A1(n1779), .B0(n1667), .C0(n1666), .Y(n1672)
         );
  OAI22XLM U2059 ( .A0(n1784), .A1(n1670), .B0(n1782), .B1(n1669), .Y(n1671)
         );
  AOI211XLM U2060 ( .A0(n1673), .A1(\intadd_7/SUM[0] ), .B0(n1672), .C0(n1671), 
        .Y(n1676) );
  NAND2XLM U2061 ( .A(\C78/DATA15_2 ), .B(n1674), .Y(n1675) );
  OAI211XLM U2062 ( .A0(n1678), .A1(n1677), .B0(n1676), .C0(n1675), .Y(
        \ALU_inst/ALU_OUT_Comb [2]) );
  CLKINVX1M U2063 ( .A(n1679), .Y(\intadd_7/CI ) );
  NAND2XLM U2064 ( .A(REG0_wire[1]), .B(REG1_wire[1]), .Y(n1783) );
  NAND2XLM U2065 ( .A(REG0_wire[0]), .B(REG1_wire[2]), .Y(n1680) );
  AOI21XLM U2066 ( .A0(n1783), .A1(n1680), .B0(n1703), .Y(\intadd_7/B[0] ) );
  XOR2XLM U2067 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[0]), .Y(
        \DP_OP_178J1_127_4204/n29 ) );
  NAND3XLM U2068 ( .A(\UART_TOP_inst/UART_TX_INST/serializer_inst/STOP_count ), 
        .B(\UART_TOP_inst/UART_TX_INST/FSM_inst/PAR_reg ), .C(n1812), .Y(n1681) );
  OAI21XLM U2069 ( .A0(\UART_TOP_inst/UART_TX_INST/FSM_inst/current_state [2]), 
        .A1(n1922), .B0(n1681), .Y(n934) );
  OR2X1M U2070 ( .A(n1682), .B(n1920), .Y(n920) );
  AOI31XLM U2071 ( .A0(n1684), .A1(n1843), .A2(n1868), .B0(n1683), .Y(n1701)
         );
  CLKINVX1M U2072 ( .A(n1685), .Y(n1688) );
  OAI22XLM U2073 ( .A0(\SYS_CTRL_inst/current_state [1]), .A1(n1688), .B0(
        n1687), .B1(n1686), .Y(n1697) );
  CLKINVX1M U2074 ( .A(n1867), .Y(n2033) );
  CLKINVX1M U2075 ( .A(n1691), .Y(n1692) );
  OAI211XLM U2076 ( .A0(n1695), .A1(n1694), .B0(n1693), .C0(n1692), .Y(n1696)
         );
  AOI21XLM U2077 ( .A0(n1698), .A1(n1697), .B0(n1696), .Y(n1699) );
  OAI31XLM U2078 ( .A0(\SYS_CTRL_inst/current_state [2]), .A1(n1701), .A2(
        n1700), .B0(n1699), .Y(n929) );
  NOR2XLM U2079 ( .A(n1703), .B(n1702), .Y(n1705) );
  XOR2XLM U2080 ( .A(n1705), .B(n1704), .Y(\intadd_7/B[1] ) );
  AND2X1M U2081 ( .A(REG0_wire[3]), .B(REG1_wire[7]), .Y(n2034) );
  AND2X1M U2082 ( .A(REG0_wire[6]), .B(REG1_wire[3]), .Y(n2035) );
  AND2X1M U2083 ( .A(REG0_wire[2]), .B(REG1_wire[3]), .Y(n2036) );
  AND2X1M U2084 ( .A(REG0_wire[4]), .B(REG1_wire[3]), .Y(n2037) );
  AND2X1M U2085 ( .A(REG0_wire[0]), .B(REG1_wire[6]), .Y(n2038) );
  AND2X1M U2086 ( .A(REG0_wire[2]), .B(REG1_wire[5]), .Y(n2039) );
  AND2X1M U2087 ( .A(REG0_wire[6]), .B(REG1_wire[4]), .Y(n2040) );
  AND2X1M U2088 ( .A(REG0_wire[5]), .B(REG1_wire[4]), .Y(n2041) );
  AND2X1M U2089 ( .A(REG0_wire[0]), .B(REG1_wire[4]), .Y(n2042) );
  AND2X1M U2090 ( .A(REG0_wire[3]), .B(REG1_wire[4]), .Y(n2043) );
  AND2X1M U2091 ( .A(REG0_wire[2]), .B(REG1_wire[4]), .Y(n2044) );
  AND2X1M U2092 ( .A(REG0_wire[2]), .B(REG1_wire[6]), .Y(n2045) );
  AND2X1M U2093 ( .A(REG0_wire[4]), .B(REG1_wire[2]), .Y(n2046) );
  AND2X1M U2094 ( .A(REG0_wire[1]), .B(REG1_wire[5]), .Y(n2047) );
  AND2X1M U2095 ( .A(REG0_wire[1]), .B(REG1_wire[4]), .Y(n2048) );
  AND2X1M U2096 ( .A(REG0_wire[1]), .B(REG1_wire[6]), .Y(n2049) );
  AND2X1M U2097 ( .A(REG0_wire[3]), .B(REG1_wire[6]), .Y(n2050) );
  AND2X1M U2098 ( .A(REG0_wire[7]), .B(REG1_wire[3]), .Y(n2051) );
  AND2X1M U2099 ( .A(REG0_wire[5]), .B(REG1_wire[6]), .Y(n2052) );
  XOR2XLM U2100 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[7]), .Y(
        \DP_OP_178J1_127_4204/n22 ) );
  XOR2XLM U2101 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[6]), .Y(
        \DP_OP_178J1_127_4204/n23 ) );
  XOR2XLM U2102 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[5]), .Y(
        \DP_OP_178J1_127_4204/n24 ) );
  XOR2XLM U2103 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[4]), .Y(
        \DP_OP_178J1_127_4204/n25 ) );
  XOR2XLM U2104 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[3]), .Y(
        \DP_OP_178J1_127_4204/n26 ) );
  XOR2XLM U2105 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[2]), .Y(
        \DP_OP_178J1_127_4204/n27 ) );
  XOR2XLM U2106 ( .A(\DP_OP_178J1_127_4204/n43 ), .B(REG1_wire[1]), .Y(
        \DP_OP_178J1_127_4204/n28 ) );
  AO21XLM U2107 ( .A0(\SYS_CTRL_inst/FUN_internal [0]), .A1(n1707), .B0(n1706), 
        .Y(n763) );
  XOR3XLM U2108 ( .A(n1710), .B(n1709), .C(n1708), .Y(\intadd_7/B[2] ) );
  XOR3XLM U2109 ( .A(n1713), .B(n1712), .C(n1711), .Y(\intadd_2/A[1] ) );
  XOR3XLM U2110 ( .A(n1716), .B(n1715), .C(n1714), .Y(\intadd_2/B[3] ) );
  XOR3XLM U2111 ( .A(n1719), .B(n1718), .C(n1717), .Y(\intadd_2/B[2] ) );
  XOR3XLM U2112 ( .A(n1722), .B(n1721), .C(n1720), .Y(\intadd_5/B[1] ) );
  XOR3XLM U2113 ( .A(n1725), .B(n1724), .C(n1723), .Y(\intadd_3/A[3] ) );
  XOR3XLM U2114 ( .A(n1728), .B(n1727), .C(n1726), .Y(\intadd_3/A[2] ) );
  XOR3XLM U2115 ( .A(n1731), .B(n1730), .C(n1729), .Y(\intadd_3/B[2] ) );
  XOR3XLM U2116 ( .A(n1734), .B(n1733), .C(n1732), .Y(\intadd_4/B[1] ) );
  XOR3XLM U2117 ( .A(\intadd_4/SUM[0] ), .B(\intadd_3/SUM[0] ), .C(
        \intadd_1/SUM[1] ), .Y(\intadd_6/B[2] ) );
  XOR3XLM U2118 ( .A(n1737), .B(n1736), .C(n1735), .Y(\intadd_6/B[1] ) );
  NAND2XLM U2119 ( .A(n1855), .B(n1738), .Y(n1781) );
  CLKINVX1M U2120 ( .A(n1781), .Y(n1793) );
  OAI21XLM U2121 ( .A0(n1750), .A1(n1749), .B0(n1748), .Y(n1755) );
  CLKINVX1M U2122 ( .A(n1751), .Y(n1753) );
  AOI211XLM U2123 ( .A0(n1755), .A1(n1754), .B0(n1753), .C0(n1752), .Y(n1758)
         );
  NOR3XLM U2124 ( .A(n1758), .B(n1757), .C(n1756), .Y(n1763) );
  CLKINVX1M U2125 ( .A(n1759), .Y(n1762) );
  OAI31XLM U2126 ( .A0(n1763), .A1(n1762), .A2(n1761), .B0(n1760), .Y(n1768)
         );
  CLKINVX1M U2127 ( .A(n1764), .Y(n1767) );
  NOR4XLM U2128 ( .A(n1768), .B(n1767), .C(n1766), .D(n1765), .Y(n1774) );
  NAND2XLM U2129 ( .A(REG0_wire[1]), .B(REG1_wire[0]), .Y(n1770) );
  AOI211XLM U2130 ( .A0(n1771), .A1(n1770), .B0(n1769), .C0(\intadd_7/A[0] ), 
        .Y(n1772) );
  NOR3XLM U2131 ( .A(n1774), .B(n1773), .C(n1772), .Y(n1778) );
  AOI22XLM U2132 ( .A0(n1776), .A1(REG0_wire[0]), .B0(n1775), .B1(n1783), .Y(
        n1777) );
  OAI211XLM U2133 ( .A0(n1780), .A1(n1779), .B0(n1778), .C0(n1777), .Y(n1786)
         );
  OAI22XLM U2134 ( .A0(n1784), .A1(n1783), .B0(n1782), .B1(n1781), .Y(n1785)
         );
  AOI211XLM U2135 ( .A0(n1787), .A1(\C78/DATA15_1 ), .B0(n1786), .C0(n1785), 
        .Y(n1788) );
  AOI21BXLM U2136 ( .A0(n1790), .A1(n1789), .B0N(n1788), .Y(n1792) );
  CLKINVX1M U2137 ( .A(n933), .Y(n1791) );
  OAI222XLM U2138 ( .A0(n1796), .A1(n1795), .B0(n1794), .B1(n1793), .C0(n1792), 
        .C1(n1791), .Y(\ALU_inst/ALU_OUT_Comb [1]) );
  AOI2BB2XLM U2139 ( .B0(\ASYNC_FIFO_inst/w_addr [1]), .B1(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [0]), .A0N(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [0]), .A1N(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [1]), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [0]) );
  AOI2BB2XLM U2140 ( .B0(\ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [1]), .B1(\ASYNC_FIFO_inst/w_addr [2]), .A0N(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [2]), .A1N(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_binary_wire [1]), .Y(
        \ASYNC_FIFO_inst/FIFO_WR_inst/counter_gray_wire [1]) );
  AOI2BB2XLM U2141 ( .B0(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [0]), .B1(\ASYNC_FIFO_inst/r_addr [1]), .A0N(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [1]), .A1N(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [0]), .Y(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [0]) );
  AOI2BB2XLM U2142 ( .B0(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [2]), .B1(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [1]), .A0N(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [1]), .A1N(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [2]), .Y(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [1]) );
  MXI2XLM U2143 ( .A(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary[3] ), .B(
        n1798), .S0(n1797), .Y(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [3]) );
  AOI2BB2XLM U2144 ( .B0(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [2]), .B1(\ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary[3] ), .A0N(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [3]), .A1N(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_binary_wire [2]), .Y(
        \ASYNC_FIFO_inst/FIFO_RD_inst/counter_gray_wire [2]) );
  NAND2XLM U2145 ( .A(n1799), .B(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [1]), .Y(n1807) );
  NAND4XLM U2146 ( .A(\UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [0]), 
        .B(n1802), .C(n1801), .D(n1800), .Y(n1806) );
  NAND2XLM U2147 ( .A(n1804), .B(n1803), .Y(n1805) );
  AOI31XLM U2148 ( .A0(n1807), .A1(n1806), .A2(n1805), .B0(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/current_state [2]), .Y(
        \UART_TOP_inst/UART_RX_INST/FSM_inst/next_state[1] ) );
  AOI2BB2XLM U2150 ( .B0(n1809), .B1(n1808), .A0N(n1808), .A1N(n1809), .Y(n936) );
  AO21XLM U2151 ( .A0(n1812), .A1(n1811), .B0(n1810), .Y(n935) );
  AOI2BB2XLM U2152 ( .B0(n1876), .B1(n1886), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][7] ), .A1N(n1876), .Y(
        n922) );
  AOI2BB2XLM U2153 ( .B0(n1813), .B1(n1873), .A0N(REG2_wire[2]), .A1N(n1813), 
        .Y(n895) );
  AOI2BB2XLM U2154 ( .B0(n1816), .B1(n1815), .A0N(n1815), .A1N(n1814), .Y(n884) );
  OAI2BB2XLM U2155 ( .B0(n1819), .B1(n1818), .A0N(n1819), .A1N(n1817), .Y(n881) );
  NAND2XLM U2156 ( .A(n1821), .B(n1820), .Y(n2010) );
  NOR2XLM U2157 ( .A(n2010), .B(n1822), .Y(n1823) );
  AOI2BB2XLM U2158 ( .B0(n1823), .B1(n1842), .A0N(REG3_wire[7]), .A1N(n1823), 
        .Y(n868) );
  AOI2BB2XLM U2159 ( .B0(n1823), .B1(n1843), .A0N(REG3_wire[0]), .A1N(n1823), 
        .Y(n867) );
  AOI2BB2XLM U2160 ( .B0(n1823), .B1(n1874), .A0N(REG3_wire[1]), .A1N(n1823), 
        .Y(n866) );
  AOI2BB2XLM U2161 ( .B0(n1823), .B1(n1873), .A0N(REG3_wire[2]), .A1N(n1823), 
        .Y(n865) );
  AOI2BB2XLM U2162 ( .B0(n1823), .B1(n1872), .A0N(REG3_wire[3]), .A1N(n1823), 
        .Y(n864) );
  AOI2BB2XLM U2163 ( .B0(n1823), .B1(n1868), .A0N(REG3_wire[4]), .A1N(n1823), 
        .Y(n863) );
  AOI2BB2XLM U2164 ( .B0(n1823), .B1(n1869), .A0N(REG3_wire[5]), .A1N(n1823), 
        .Y(n862) );
  AOI2BB2XLM U2165 ( .B0(n1823), .B1(n1870), .A0N(REG3_wire[6]), .A1N(n1823), 
        .Y(n861) );
  NOR3X2M U2166 ( .A(n1824), .B(\SYS_CTRL_inst/address_internal [3]), .C(n1844), .Y(n2021) );
  NAND2XLM U2167 ( .A(n2021), .B(n1837), .Y(n1828) );
  NOR2XLM U2168 ( .A(n2025), .B(n1828), .Y(n1825) );
  AOI2BB2XLM U2169 ( .B0(n1825), .B1(n1842), .A0N(\regfile_inst/regfile[4][7] ), .A1N(n1825), .Y(n860) );
  AOI2BB2XLM U2170 ( .B0(n1825), .B1(n1843), .A0N(\regfile_inst/regfile[4][0] ), .A1N(n1825), .Y(n859) );
  AOI2BB2XLM U2171 ( .B0(n1825), .B1(n1874), .A0N(\regfile_inst/regfile[4][1] ), .A1N(n1825), .Y(n858) );
  AOI2BB2XLM U2172 ( .B0(n1825), .B1(n1873), .A0N(\regfile_inst/regfile[4][2] ), .A1N(n1825), .Y(n857) );
  AOI2BB2XLM U2173 ( .B0(n1825), .B1(n1872), .A0N(\regfile_inst/regfile[4][3] ), .A1N(n1825), .Y(n856) );
  AOI2BB2XLM U2174 ( .B0(n1825), .B1(n1868), .A0N(\regfile_inst/regfile[4][4] ), .A1N(n1825), .Y(n855) );
  AOI2BB2XLM U2175 ( .B0(n1825), .B1(n1869), .A0N(\regfile_inst/regfile[4][5] ), .A1N(n1825), .Y(n854) );
  AOI2BB2XLM U2176 ( .B0(n1825), .B1(n1870), .A0N(\regfile_inst/regfile[4][6] ), .A1N(n1825), .Y(n853) );
  NOR2XLM U2177 ( .A(n1928), .B(n1828), .Y(n1826) );
  AOI2BB2XLM U2178 ( .B0(n1826), .B1(n1842), .A0N(\regfile_inst/regfile[5][7] ), .A1N(n1826), .Y(n852) );
  AOI2BB2XLM U2179 ( .B0(n1826), .B1(n1843), .A0N(\regfile_inst/regfile[5][0] ), .A1N(n1826), .Y(n851) );
  AOI2BB2XLM U2180 ( .B0(n1826), .B1(n1874), .A0N(\regfile_inst/regfile[5][1] ), .A1N(n1826), .Y(n850) );
  AOI2BB2XLM U2181 ( .B0(n1826), .B1(n1873), .A0N(\regfile_inst/regfile[5][2] ), .A1N(n1826), .Y(n849) );
  AOI2BB2XLM U2182 ( .B0(n1826), .B1(n1872), .A0N(\regfile_inst/regfile[5][3] ), .A1N(n1826), .Y(n848) );
  AOI2BB2XLM U2183 ( .B0(n1826), .B1(n1868), .A0N(\regfile_inst/regfile[5][4] ), .A1N(n1826), .Y(n847) );
  AOI2BB2XLM U2184 ( .B0(n1826), .B1(n1869), .A0N(\regfile_inst/regfile[5][5] ), .A1N(n1826), .Y(n846) );
  AOI2BB2XLM U2185 ( .B0(n1826), .B1(n1870), .A0N(\regfile_inst/regfile[5][6] ), .A1N(n1826), .Y(n845) );
  NOR2XLM U2186 ( .A(n2013), .B(n1828), .Y(n1827) );
  AOI2BB2XLM U2187 ( .B0(n1827), .B1(n1842), .A0N(\regfile_inst/regfile[6][7] ), .A1N(n1827), .Y(n844) );
  AOI2BB2XLM U2188 ( .B0(n1827), .B1(n1843), .A0N(\regfile_inst/regfile[6][0] ), .A1N(n1827), .Y(n843) );
  AOI2BB2XLM U2189 ( .B0(n1827), .B1(n1874), .A0N(\regfile_inst/regfile[6][1] ), .A1N(n1827), .Y(n842) );
  AOI2BB2XLM U2190 ( .B0(n1827), .B1(n1873), .A0N(\regfile_inst/regfile[6][2] ), .A1N(n1827), .Y(n841) );
  AOI2BB2XLM U2191 ( .B0(n1827), .B1(n1872), .A0N(\regfile_inst/regfile[6][3] ), .A1N(n1827), .Y(n840) );
  AOI2BB2XLM U2192 ( .B0(n1827), .B1(n1868), .A0N(\regfile_inst/regfile[6][4] ), .A1N(n1827), .Y(n839) );
  AOI2BB2XLM U2193 ( .B0(n1827), .B1(n1869), .A0N(\regfile_inst/regfile[6][5] ), .A1N(n1827), .Y(n838) );
  AOI2BB2XLM U2194 ( .B0(n1827), .B1(n1870), .A0N(\regfile_inst/regfile[6][6] ), .A1N(n1827), .Y(n837) );
  NOR2XLM U2195 ( .A(n2010), .B(n1828), .Y(n1829) );
  AOI2BB2XLM U2196 ( .B0(n1829), .B1(n1842), .A0N(\regfile_inst/regfile[7][7] ), .A1N(n1829), .Y(n836) );
  AOI2BB2XLM U2197 ( .B0(n1829), .B1(n1843), .A0N(\regfile_inst/regfile[7][0] ), .A1N(n1829), .Y(n835) );
  AOI2BB2XLM U2198 ( .B0(n1829), .B1(n1874), .A0N(\regfile_inst/regfile[7][1] ), .A1N(n1829), .Y(n834) );
  AOI2BB2XLM U2199 ( .B0(n1829), .B1(n1873), .A0N(\regfile_inst/regfile[7][2] ), .A1N(n1829), .Y(n833) );
  AOI2BB2XLM U2200 ( .B0(n1829), .B1(n1872), .A0N(\regfile_inst/regfile[7][3] ), .A1N(n1829), .Y(n832) );
  AOI2BB2XLM U2201 ( .B0(n1829), .B1(n1868), .A0N(\regfile_inst/regfile[7][4] ), .A1N(n1829), .Y(n831) );
  AOI2BB2XLM U2202 ( .B0(n1829), .B1(n1869), .A0N(\regfile_inst/regfile[7][5] ), .A1N(n1829), .Y(n830) );
  AOI2BB2XLM U2203 ( .B0(n1829), .B1(n1870), .A0N(\regfile_inst/regfile[7][6] ), .A1N(n1829), .Y(n829) );
  NAND2XLM U2204 ( .A(\SYS_CTRL_inst/address_internal [3]), .B(n1830), .Y(
        n1836) );
  NOR2X1M U2205 ( .A(\SYS_CTRL_inst/address_internal [2]), .B(n1836), .Y(n2023) );
  NAND2XLM U2206 ( .A(n2023), .B(n1837), .Y(n1834) );
  AOI2BB2XLM U2207 ( .B0(n1831), .B1(n1842), .A0N(\regfile_inst/regfile[8][7] ), .A1N(n1831), .Y(n828) );
  AOI2BB2XLM U2208 ( .B0(n1831), .B1(n1843), .A0N(\regfile_inst/regfile[8][0] ), .A1N(n1831), .Y(n827) );
  AOI2BB2XLM U2209 ( .B0(n1831), .B1(n1874), .A0N(\regfile_inst/regfile[8][1] ), .A1N(n1831), .Y(n826) );
  AOI2BB2XLM U2210 ( .B0(n1831), .B1(n1873), .A0N(\regfile_inst/regfile[8][2] ), .A1N(n1831), .Y(n825) );
  AOI2BB2XLM U2211 ( .B0(n1831), .B1(n1872), .A0N(\regfile_inst/regfile[8][3] ), .A1N(n1831), .Y(n824) );
  AOI2BB2XLM U2212 ( .B0(n1831), .B1(n1868), .A0N(\regfile_inst/regfile[8][4] ), .A1N(n1831), .Y(n823) );
  AOI2BB2XLM U2213 ( .B0(n1831), .B1(n1869), .A0N(\regfile_inst/regfile[8][5] ), .A1N(n1831), .Y(n822) );
  AOI2BB2XLM U2214 ( .B0(n1831), .B1(n1870), .A0N(\regfile_inst/regfile[8][6] ), .A1N(n1831), .Y(n821) );
  NOR2XLM U2215 ( .A(n1928), .B(n1834), .Y(n1832) );
  AOI2BB2XLM U2216 ( .B0(n1832), .B1(n1842), .A0N(\regfile_inst/regfile[9][7] ), .A1N(n1832), .Y(n820) );
  AOI2BB2XLM U2217 ( .B0(n1832), .B1(n1843), .A0N(\regfile_inst/regfile[9][0] ), .A1N(n1832), .Y(n819) );
  AOI2BB2XLM U2218 ( .B0(n1832), .B1(n1874), .A0N(\regfile_inst/regfile[9][1] ), .A1N(n1832), .Y(n818) );
  AOI2BB2XLM U2219 ( .B0(n1832), .B1(n1873), .A0N(\regfile_inst/regfile[9][2] ), .A1N(n1832), .Y(n817) );
  AOI2BB2XLM U2220 ( .B0(n1832), .B1(n1872), .A0N(\regfile_inst/regfile[9][3] ), .A1N(n1832), .Y(n816) );
  AOI2BB2XLM U2221 ( .B0(n1832), .B1(n1868), .A0N(\regfile_inst/regfile[9][4] ), .A1N(n1832), .Y(n815) );
  AOI2BB2XLM U2222 ( .B0(n1832), .B1(n1869), .A0N(\regfile_inst/regfile[9][5] ), .A1N(n1832), .Y(n814) );
  AOI2BB2XLM U2223 ( .B0(n1832), .B1(n1870), .A0N(\regfile_inst/regfile[9][6] ), .A1N(n1832), .Y(n813) );
  NOR2XLM U2224 ( .A(n2013), .B(n1834), .Y(n1833) );
  AOI2BB2XLM U2225 ( .B0(n1833), .B1(n1842), .A0N(
        \regfile_inst/regfile[10][7] ), .A1N(n1833), .Y(n812) );
  AOI2BB2XLM U2226 ( .B0(n1833), .B1(n1843), .A0N(
        \regfile_inst/regfile[10][0] ), .A1N(n1833), .Y(n811) );
  AOI2BB2XLM U2227 ( .B0(n1833), .B1(n1874), .A0N(
        \regfile_inst/regfile[10][1] ), .A1N(n1833), .Y(n810) );
  AOI2BB2XLM U2228 ( .B0(n1833), .B1(n1873), .A0N(
        \regfile_inst/regfile[10][2] ), .A1N(n1833), .Y(n809) );
  AOI2BB2XLM U2229 ( .B0(n1833), .B1(n1872), .A0N(
        \regfile_inst/regfile[10][3] ), .A1N(n1833), .Y(n808) );
  AOI2BB2XLM U2230 ( .B0(n1833), .B1(n1868), .A0N(
        \regfile_inst/regfile[10][4] ), .A1N(n1833), .Y(n807) );
  AOI2BB2XLM U2231 ( .B0(n1833), .B1(n1869), .A0N(
        \regfile_inst/regfile[10][5] ), .A1N(n1833), .Y(n806) );
  AOI2BB2XLM U2232 ( .B0(n1833), .B1(n1870), .A0N(
        \regfile_inst/regfile[10][6] ), .A1N(n1833), .Y(n805) );
  NOR2XLM U2233 ( .A(n2010), .B(n1834), .Y(n1835) );
  AOI2BB2XLM U2234 ( .B0(n1835), .B1(n1842), .A0N(
        \regfile_inst/regfile[11][7] ), .A1N(n1835), .Y(n804) );
  AOI2BB2XLM U2235 ( .B0(n1835), .B1(n1843), .A0N(
        \regfile_inst/regfile[11][0] ), .A1N(n1835), .Y(n803) );
  AOI2BB2XLM U2236 ( .B0(n1835), .B1(n1874), .A0N(
        \regfile_inst/regfile[11][1] ), .A1N(n1835), .Y(n802) );
  AOI2BB2XLM U2237 ( .B0(n1835), .B1(n1873), .A0N(
        \regfile_inst/regfile[11][2] ), .A1N(n1835), .Y(n801) );
  AOI2BB2XLM U2238 ( .B0(n1835), .B1(n1872), .A0N(
        \regfile_inst/regfile[11][3] ), .A1N(n1835), .Y(n800) );
  AOI2BB2XLM U2239 ( .B0(n1835), .B1(n1868), .A0N(
        \regfile_inst/regfile[11][4] ), .A1N(n1835), .Y(n799) );
  AOI2BB2XLM U2240 ( .B0(n1835), .B1(n1869), .A0N(
        \regfile_inst/regfile[11][5] ), .A1N(n1835), .Y(n798) );
  AOI2BB2XLM U2241 ( .B0(n1835), .B1(n1870), .A0N(
        \regfile_inst/regfile[11][6] ), .A1N(n1835), .Y(n797) );
  NOR2BX1M U2242 ( .AN(\SYS_CTRL_inst/address_internal [2]), .B(n1836), .Y(
        n2024) );
  NAND2XLM U2243 ( .A(n2024), .B(n1837), .Y(n1841) );
  NOR2XLM U2244 ( .A(n2025), .B(n1841), .Y(n1838) );
  AOI2BB2XLM U2245 ( .B0(n1838), .B1(n1842), .A0N(
        \regfile_inst/regfile[12][7] ), .A1N(n1838), .Y(n796) );
  AOI2BB2XLM U2246 ( .B0(n1838), .B1(n1843), .A0N(
        \regfile_inst/regfile[12][0] ), .A1N(n1838), .Y(n795) );
  AOI2BB2XLM U2247 ( .B0(n1838), .B1(n1874), .A0N(
        \regfile_inst/regfile[12][1] ), .A1N(n1838), .Y(n794) );
  AOI2BB2XLM U2248 ( .B0(n1838), .B1(n1873), .A0N(
        \regfile_inst/regfile[12][2] ), .A1N(n1838), .Y(n793) );
  AOI2BB2XLM U2249 ( .B0(n1838), .B1(n1872), .A0N(
        \regfile_inst/regfile[12][3] ), .A1N(n1838), .Y(n792) );
  AOI2BB2XLM U2250 ( .B0(n1838), .B1(n1868), .A0N(
        \regfile_inst/regfile[12][4] ), .A1N(n1838), .Y(n791) );
  AOI2BB2XLM U2251 ( .B0(n1838), .B1(n1869), .A0N(
        \regfile_inst/regfile[12][5] ), .A1N(n1838), .Y(n790) );
  AOI2BB2XLM U2252 ( .B0(n1838), .B1(n1870), .A0N(
        \regfile_inst/regfile[12][6] ), .A1N(n1838), .Y(n789) );
  NOR2XLM U2253 ( .A(n1928), .B(n1841), .Y(n1839) );
  AOI2BB2XLM U2254 ( .B0(n1839), .B1(n1842), .A0N(
        \regfile_inst/regfile[13][7] ), .A1N(n1839), .Y(n788) );
  AOI2BB2XLM U2255 ( .B0(n1839), .B1(n1843), .A0N(
        \regfile_inst/regfile[13][0] ), .A1N(n1839), .Y(n787) );
  AOI2BB2XLM U2256 ( .B0(n1839), .B1(n1874), .A0N(
        \regfile_inst/regfile[13][1] ), .A1N(n1839), .Y(n786) );
  AOI2BB2XLM U2257 ( .B0(n1839), .B1(n1873), .A0N(
        \regfile_inst/regfile[13][2] ), .A1N(n1839), .Y(n785) );
  AOI2BB2XLM U2258 ( .B0(n1839), .B1(n1872), .A0N(
        \regfile_inst/regfile[13][3] ), .A1N(n1839), .Y(n784) );
  AOI2BB2XLM U2259 ( .B0(n1839), .B1(n1868), .A0N(
        \regfile_inst/regfile[13][4] ), .A1N(n1839), .Y(n783) );
  AOI2BB2XLM U2260 ( .B0(n1839), .B1(n1869), .A0N(
        \regfile_inst/regfile[13][5] ), .A1N(n1839), .Y(n782) );
  AOI2BB2XLM U2261 ( .B0(n1839), .B1(n1870), .A0N(
        \regfile_inst/regfile[13][6] ), .A1N(n1839), .Y(n781) );
  NOR2XLM U2262 ( .A(n2013), .B(n1841), .Y(n1840) );
  AOI2BB2XLM U2263 ( .B0(n1840), .B1(n1842), .A0N(
        \regfile_inst/regfile[14][7] ), .A1N(n1840), .Y(n780) );
  AOI2BB2XLM U2264 ( .B0(n1840), .B1(n1843), .A0N(
        \regfile_inst/regfile[14][0] ), .A1N(n1840), .Y(n779) );
  AOI2BB2XLM U2265 ( .B0(n1840), .B1(n1874), .A0N(
        \regfile_inst/regfile[14][1] ), .A1N(n1840), .Y(n778) );
  AOI2BB2XLM U2266 ( .B0(n1840), .B1(n1873), .A0N(
        \regfile_inst/regfile[14][2] ), .A1N(n1840), .Y(n777) );
  AOI2BB2XLM U2267 ( .B0(n1840), .B1(n1872), .A0N(
        \regfile_inst/regfile[14][3] ), .A1N(n1840), .Y(n776) );
  AOI2BB2XLM U2268 ( .B0(n1840), .B1(n1868), .A0N(
        \regfile_inst/regfile[14][4] ), .A1N(n1840), .Y(n775) );
  AOI2BB2XLM U2269 ( .B0(n1840), .B1(n1869), .A0N(
        \regfile_inst/regfile[14][5] ), .A1N(n1840), .Y(n774) );
  AOI2BB2XLM U2270 ( .B0(n1840), .B1(n1870), .A0N(
        \regfile_inst/regfile[14][6] ), .A1N(n1840), .Y(n773) );
  NOR2XLM U2271 ( .A(n2010), .B(n1841), .Y(n1871) );
  AOI2BB2XLM U2272 ( .B0(n1871), .B1(n1842), .A0N(
        \regfile_inst/regfile[15][7] ), .A1N(n1871), .Y(n772) );
  AOI2BB2XLM U2273 ( .B0(n1871), .B1(n1843), .A0N(
        \regfile_inst/regfile[15][0] ), .A1N(n1871), .Y(n771) );
  AOI2BB2XLM U2274 ( .B0(n1871), .B1(n1874), .A0N(
        \regfile_inst/regfile[15][1] ), .A1N(n1871), .Y(n770) );
  OAI221XLM U2275 ( .A0(n1844), .A1(\regfile_inst/regfile[15][1] ), .B0(
        \SYS_CTRL_inst/address_internal [2]), .B1(
        \regfile_inst/regfile[11][1] ), .C0(
        \SYS_CTRL_inst/address_internal [1]), .Y(n1849) );
  OAI221XLM U2276 ( .A0(n1844), .A1(\regfile_inst/regfile[13][1] ), .B0(
        \SYS_CTRL_inst/address_internal [2]), .B1(\regfile_inst/regfile[9][1] ), .C0(n1862), .Y(n1848) );
  AOI22XLM U2277 ( .A0(\SYS_CTRL_inst/address_internal [2]), .A1(
        \regfile_inst/regfile[14][1] ), .B0(\regfile_inst/regfile[10][1] ), 
        .B1(n1844), .Y(n1846) );
  AOI22XLM U2278 ( .A0(\SYS_CTRL_inst/address_internal [2]), .A1(
        \regfile_inst/regfile[12][1] ), .B0(\regfile_inst/regfile[8][1] ), 
        .B1(n1844), .Y(n1845) );
  AO22XLM U2279 ( .A0(\SYS_CTRL_inst/address_internal [1]), .A1(n1846), .B0(
        n1845), .B1(n1862), .Y(n1847) );
  AOI32XLM U2280 ( .A0(\SYS_CTRL_inst/address_internal [0]), .A1(n1849), .A2(
        n1848), .B0(n1854), .B1(n1847), .Y(n1850) );
  CLKINVX1M U2281 ( .A(n1850), .Y(n1865) );
  OAI221XLM U2282 ( .A0(n1854), .A1(\regfile_inst/regfile[7][1] ), .B0(
        \SYS_CTRL_inst/address_internal [0]), .B1(\regfile_inst/regfile[6][1] ), .C0(\SYS_CTRL_inst/address_internal [2]), .Y(n1851) );
  CLKINVX1M U2283 ( .A(n1851), .Y(n1861) );
  AOI221XLM U2284 ( .A0(\SYS_CTRL_inst/address_internal [0]), .A1(n1853), .B0(
        n1854), .B1(n1852), .C0(\SYS_CTRL_inst/address_internal [2]), .Y(n1860) );
  AOI22XLM U2285 ( .A0(\SYS_CTRL_inst/address_internal [0]), .A1(
        \regfile_inst/regfile[5][1] ), .B0(\regfile_inst/regfile[4][1] ), .B1(
        n1854), .Y(n1858) );
  NOR2XLM U2286 ( .A(n1855), .B(\SYS_CTRL_inst/address_internal [0]), .Y(n1856) );
  AOI211XLM U2287 ( .A0(\SYS_CTRL_inst/address_internal [0]), .A1(REG1_wire[1]), .B0(n1856), .C0(\SYS_CTRL_inst/address_internal [2]), .Y(n1857) );
  AOI21XLM U2288 ( .A0(\SYS_CTRL_inst/address_internal [2]), .A1(n1858), .B0(
        n1857), .Y(n1859) );
  OAI32XLM U2289 ( .A0(n1862), .A1(n1861), .A2(n1860), .B0(
        \SYS_CTRL_inst/address_internal [1]), .B1(n1859), .Y(n1864) );
  AOI221XLM U2290 ( .A0(n1865), .A1(\SYS_CTRL_inst/address_internal [3]), .B0(
        n1864), .B1(n1863), .C0(n1867), .Y(n1866) );
  AO21XLM U2291 ( .A0(RdData_wire[1]), .A1(n1867), .B0(n1866), .Y(n769) );
  AOI2BB2XLM U2292 ( .B0(n1871), .B1(n1873), .A0N(
        \regfile_inst/regfile[15][2] ), .A1N(n1871), .Y(n768) );
  AOI2BB2XLM U2293 ( .B0(n1871), .B1(n1872), .A0N(
        \regfile_inst/regfile[15][3] ), .A1N(n1871), .Y(n767) );
  AOI2BB2XLM U2294 ( .B0(n1871), .B1(n1868), .A0N(
        \regfile_inst/regfile[15][4] ), .A1N(n1871), .Y(n766) );
  AOI2BB2XLM U2295 ( .B0(n1871), .B1(n1869), .A0N(
        \regfile_inst/regfile[15][5] ), .A1N(n1871), .Y(n765) );
  AOI2BB2XLM U2296 ( .B0(n1871), .B1(n1870), .A0N(
        \regfile_inst/regfile[15][6] ), .A1N(n1871), .Y(n764) );
  AOI2BB2XLM U2297 ( .B0(n1875), .B1(n1872), .A0N(
        \SYS_CTRL_inst/FUN_internal [3]), .A1N(n1875), .Y(n762) );
  AOI2BB2XLM U2298 ( .B0(n1875), .B1(n1873), .A0N(
        \SYS_CTRL_inst/FUN_internal [2]), .A1N(n1875), .Y(n761) );
  AOI2BB2XLM U2299 ( .B0(n1875), .B1(n1874), .A0N(
        \SYS_CTRL_inst/FUN_internal [1]), .A1N(n1875), .Y(n760) );
  AOI2BB2XLM U2300 ( .B0(n1876), .B1(n1885), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][0] ), .A1N(n1876), .Y(
        n756) );
  AOI2BB2XLM U2301 ( .B0(n1876), .B1(n1887), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][6] ), .A1N(n1876), .Y(
        n755) );
  AOI2BB2XLM U2302 ( .B0(n1876), .B1(n1888), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][5] ), .A1N(n1876), .Y(
        n754) );
  AOI2BB2XLM U2303 ( .B0(n1876), .B1(n1889), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][4] ), .A1N(n1876), .Y(
        n753) );
  AOI2BB2XLM U2304 ( .B0(n1876), .B1(n1890), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][3] ), .A1N(n1876), .Y(
        n752) );
  AOI2BB2XLM U2305 ( .B0(n1876), .B1(n1891), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][2] ), .A1N(n1876), .Y(
        n751) );
  AOI2BB2XLM U2306 ( .B0(n1876), .B1(n1892), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][1] ), .A1N(n1876), .Y(
        n750) );
  NOR3X1M U2307 ( .A(n1878), .B(n1880), .C(n1884), .Y(n1877) );
  AOI2BB2XLM U2308 ( .B0(n1877), .B1(n1885), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][0] ), .A1N(n1877), .Y(
        n749) );
  AOI2BB2XLM U2309 ( .B0(n1877), .B1(n1886), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][7] ), .A1N(n1877), .Y(
        n748) );
  AOI2BB2XLM U2310 ( .B0(n1877), .B1(n1887), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][6] ), .A1N(n1877), .Y(
        n747) );
  AOI2BB2XLM U2311 ( .B0(n1877), .B1(n1888), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][5] ), .A1N(n1877), .Y(
        n746) );
  AOI2BB2XLM U2312 ( .B0(n1877), .B1(n1889), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][4] ), .A1N(n1877), .Y(
        n745) );
  AOI2BB2XLM U2313 ( .B0(n1877), .B1(n1890), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][3] ), .A1N(n1877), .Y(
        n744) );
  AOI2BB2XLM U2314 ( .B0(n1877), .B1(n1891), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][2] ), .A1N(n1877), .Y(
        n743) );
  AOI2BB2XLM U2315 ( .B0(n1877), .B1(n1892), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][1] ), .A1N(n1877), .Y(
        n742) );
  AOI2BB2XLM U2316 ( .B0(n1879), .B1(n1885), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][0] ), .A1N(n1879), .Y(
        n733) );
  AOI2BB2XLM U2317 ( .B0(n1879), .B1(n1886), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][7] ), .A1N(n1879), .Y(
        n732) );
  AOI2BB2XLM U2318 ( .B0(n1879), .B1(n1887), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][6] ), .A1N(n1879), .Y(
        n731) );
  AOI2BB2XLM U2319 ( .B0(n1879), .B1(n1888), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][5] ), .A1N(n1879), .Y(
        n730) );
  AOI2BB2XLM U2320 ( .B0(n1879), .B1(n1889), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][4] ), .A1N(n1879), .Y(
        n729) );
  AOI2BB2XLM U2321 ( .B0(n1879), .B1(n1890), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][3] ), .A1N(n1879), .Y(
        n728) );
  AOI2BB2XLM U2322 ( .B0(n1879), .B1(n1891), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][2] ), .A1N(n1879), .Y(
        n727) );
  AOI2BB2XLM U2323 ( .B0(n1879), .B1(n1892), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][1] ), .A1N(n1879), .Y(
        n726) );
  AOI2BB2XLM U2324 ( .B0(n1881), .B1(n1885), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][0] ), .A1N(n1881), .Y(
        n717) );
  AOI2BB2XLM U2325 ( .B0(n1881), .B1(n1886), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][7] ), .A1N(n1881), .Y(
        n716) );
  AOI2BB2XLM U2326 ( .B0(n1881), .B1(n1887), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][6] ), .A1N(n1881), .Y(
        n715) );
  AOI2BB2XLM U2327 ( .B0(n1881), .B1(n1888), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][5] ), .A1N(n1881), .Y(
        n714) );
  AOI2BB2XLM U2328 ( .B0(n1881), .B1(n1889), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][4] ), .A1N(n1881), .Y(
        n713) );
  AOI2BB2XLM U2329 ( .B0(n1881), .B1(n1890), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][3] ), .A1N(n1881), .Y(
        n712) );
  AOI2BB2XLM U2330 ( .B0(n1881), .B1(n1891), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][2] ), .A1N(n1881), .Y(
        n711) );
  AOI2BB2XLM U2331 ( .B0(n1881), .B1(n1892), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][1] ), .A1N(n1881), .Y(
        n710) );
  AOI2BB2XLM U2332 ( .B0(n1883), .B1(n1885), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][0] ), .A1N(n1883), .Y(
        n709) );
  AOI2BB2XLM U2333 ( .B0(n1883), .B1(n1886), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][7] ), .A1N(n1883), .Y(
        n708) );
  AOI2BB2XLM U2334 ( .B0(n1883), .B1(n1887), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][6] ), .A1N(n1883), .Y(
        n707) );
  AOI2BB2XLM U2335 ( .B0(n1883), .B1(n1888), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][5] ), .A1N(n1883), .Y(
        n706) );
  AOI2BB2XLM U2336 ( .B0(n1883), .B1(n1889), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][4] ), .A1N(n1883), .Y(
        n705) );
  AOI2BB2XLM U2337 ( .B0(n1883), .B1(n1890), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][3] ), .A1N(n1883), .Y(
        n704) );
  AOI2BB2XLM U2338 ( .B0(n1883), .B1(n1891), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][2] ), .A1N(n1883), .Y(
        n703) );
  AOI2BB2XLM U2339 ( .B0(n1883), .B1(n1892), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][1] ), .A1N(n1883), .Y(
        n702) );
  AOI2BB2XLM U2340 ( .B0(n1893), .B1(n1885), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][0] ), .A1N(n1893), .Y(
        n701) );
  AOI2BB2XLM U2341 ( .B0(n1893), .B1(n1886), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][7] ), .A1N(n1893), .Y(
        n700) );
  AOI2BB2XLM U2342 ( .B0(n1893), .B1(n1887), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][6] ), .A1N(n1893), .Y(
        n699) );
  AOI2BB2XLM U2343 ( .B0(n1893), .B1(n1888), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][5] ), .A1N(n1893), .Y(
        n698) );
  AOI2BB2XLM U2344 ( .B0(n1893), .B1(n1889), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][4] ), .A1N(n1893), .Y(
        n697) );
  AOI2BB2XLM U2345 ( .B0(n1893), .B1(n1890), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][3] ), .A1N(n1893), .Y(
        n696) );
  AOI2BB2XLM U2346 ( .B0(n1893), .B1(n1891), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][2] ), .A1N(n1893), .Y(
        n695) );
  AOI2BB2XLM U2347 ( .B0(n1893), .B1(n1892), .A0N(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][1] ), .A1N(n1893), .Y(
        n694) );
  XOR2XLM U2348 ( .A(n1895), .B(n1894), .Y(n1918) );
  AOI21XLM U2349 ( .A0(n1896), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[1][7] ), .B0(
        \ASYNC_FIFO_inst/r_addr [2]), .Y(n1898) );
  AOI22XLM U2350 ( .A0(n1907), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[0][7] ), .B0(n1902), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[2][7] ), .Y(n1897) );
  OAI211XLM U2351 ( .A0(n1900), .A1(n1899), .B0(n1898), .C0(n1897), .Y(n1908)
         );
  AOI22XLM U2352 ( .A0(n1902), .A1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[6][7] ), .B0(n1901), .B1(
        \ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[7][7] ), .Y(n1903) );
  OAI211XLM U2353 ( .A0(n1905), .A1(n1904), .B0(\ASYNC_FIFO_inst/r_addr [2]), 
        .C0(n1903), .Y(n1906) );
  AOI32XLM U2354 ( .A0(\ASYNC_FIFO_inst/FIFO_MEM_CNTRL_inst/FIFO[4][7] ), .A1(
        n1908), .A2(n1907), .B0(n1906), .B1(n1908), .Y(n1921) );
  XOR3XLM U2355 ( .A(REG2_wire[1]), .B(n1921), .C(n1909), .Y(n1912) );
  XOR3XLM U2356 ( .A(n1912), .B(n1911), .C(n1910), .Y(n1915) );
  XOR3XLM U2357 ( .A(n1915), .B(n1914), .C(n1913), .Y(n1917) );
  NOR2XLM U2358 ( .A(n1918), .B(n1917), .Y(n1916) );
  AOI211XLM U2359 ( .A0(n1918), .A1(n1917), .B0(n1922), .C0(n1916), .Y(n1919)
         );
  AO21XLM U2360 ( .A0(n1922), .A1(\UART_TOP_inst/UART_TX_INST/par_bit ), .B0(
        n1919), .Y(n693) );
  OAI2BB2XLM U2361 ( .B0(n1922), .B1(n1921), .A0N(n1920), .A1N(
        \UART_TOP_inst/UART_TX_INST/serializer_inst/DATA_reg [7]), .Y(n685) );
  AOI22XLM U2363 ( .A0(n2021), .A1(\regfile_inst/regfile[7][7] ), .B0(n2022), 
        .B1(REG3_wire[7]), .Y(n1924) );
  AOI22XLM U2364 ( .A0(n2024), .A1(\regfile_inst/regfile[15][7] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][7] ), .Y(n1923) );
  AOI21XLM U2365 ( .A0(n1924), .A1(n1923), .B0(n2010), .Y(n1938) );
  AOI22XLM U2366 ( .A0(REG2_wire[7]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][7] ), .Y(n1926) );
  AOI22XLM U2367 ( .A0(n2024), .A1(\regfile_inst/regfile[14][7] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][7] ), .Y(n1925) );
  AOI21XLM U2368 ( .A0(n1926), .A1(n1925), .B0(n2013), .Y(n1937) );
  CLKINVX1M U2369 ( .A(n2022), .Y(n2016) );
  AOI2BB2XLM U2370 ( .B0(n2021), .B1(\regfile_inst/regfile[5][7] ), .A0N(n1927), .A1N(n2016), .Y(n1930) );
  AOI22XLM U2371 ( .A0(n2024), .A1(\regfile_inst/regfile[13][7] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][7] ), .Y(n1929) );
  AOI21BXLM U2372 ( .A0(n1930), .A1(n1929), .B0N(n2018), .Y(n1936) );
  AOI2BB2XLM U2373 ( .B0(n2021), .B1(\regfile_inst/regfile[4][7] ), .A0N(n1931), .A1N(n2016), .Y(n1934) );
  AOI22XLM U2374 ( .A0(n2024), .A1(\regfile_inst/regfile[12][7] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][7] ), .Y(n1933) );
  CLKINVX1M U2375 ( .A(n2025), .Y(n1932) );
  AOI21BXLM U2376 ( .A0(n1934), .A1(n1933), .B0N(n1932), .Y(n1935) );
  NOR4XLM U2377 ( .A(n1938), .B(n1937), .C(n1936), .D(n1935), .Y(n1939) );
  AOI2BB2XLM U2378 ( .B0(n2033), .B1(n1939), .A0N(RdData_wire[7]), .A1N(n2033), 
        .Y(n682) );
  AOI22XLM U2379 ( .A0(n2021), .A1(\regfile_inst/regfile[7][2] ), .B0(n2022), 
        .B1(REG3_wire[2]), .Y(n1941) );
  AOI22XLM U2380 ( .A0(n2024), .A1(\regfile_inst/regfile[15][2] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][2] ), .Y(n1940) );
  AOI21XLM U2381 ( .A0(n1941), .A1(n1940), .B0(n2010), .Y(n1952) );
  AOI22XLM U2382 ( .A0(REG2_wire[2]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][2] ), .Y(n1943) );
  AOI22XLM U2383 ( .A0(n2024), .A1(\regfile_inst/regfile[14][2] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][2] ), .Y(n1942) );
  AOI21XLM U2384 ( .A0(n1943), .A1(n1942), .B0(n2013), .Y(n1951) );
  AOI2BB2XLM U2385 ( .B0(n2021), .B1(\regfile_inst/regfile[5][2] ), .A0N(n1944), .A1N(n2016), .Y(n1946) );
  AOI22XLM U2386 ( .A0(n2024), .A1(\regfile_inst/regfile[13][2] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][2] ), .Y(n1945) );
  AOI21BXLM U2387 ( .A0(n1946), .A1(n1945), .B0N(n2018), .Y(n1950) );
  AOI22XLM U2388 ( .A0(REG0_wire[2]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[4][2] ), .Y(n1948) );
  AOI22XLM U2389 ( .A0(n2024), .A1(\regfile_inst/regfile[12][2] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][2] ), .Y(n1947) );
  AOI21XLM U2390 ( .A0(n1948), .A1(n1947), .B0(n2025), .Y(n1949) );
  NOR4XLM U2391 ( .A(n1952), .B(n1951), .C(n1950), .D(n1949), .Y(n1953) );
  AOI2BB2XLM U2392 ( .B0(n2033), .B1(n1953), .A0N(RdData_wire[2]), .A1N(n2033), 
        .Y(n681) );
  AOI22XLM U2393 ( .A0(n2021), .A1(\regfile_inst/regfile[7][3] ), .B0(n2022), 
        .B1(REG3_wire[3]), .Y(n1955) );
  AOI22XLM U2394 ( .A0(n2024), .A1(\regfile_inst/regfile[15][3] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][3] ), .Y(n1954) );
  AOI21XLM U2395 ( .A0(n1955), .A1(n1954), .B0(n2010), .Y(n1966) );
  AOI22XLM U2396 ( .A0(REG2_wire[3]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][3] ), .Y(n1957) );
  AOI21XLM U2397 ( .A0(n1957), .A1(n1956), .B0(n2013), .Y(n1965) );
  AOI2BB2XLM U2398 ( .B0(n2021), .B1(\regfile_inst/regfile[5][3] ), .A0N(n1958), .A1N(n2016), .Y(n1960) );
  AOI22XLM U2399 ( .A0(n2024), .A1(\regfile_inst/regfile[13][3] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][3] ), .Y(n1959) );
  AOI21BXLM U2400 ( .A0(n1960), .A1(n1959), .B0N(n2018), .Y(n1964) );
  AOI22XLM U2401 ( .A0(REG0_wire[3]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[4][3] ), .Y(n1962) );
  AOI22XLM U2402 ( .A0(n2024), .A1(\regfile_inst/regfile[12][3] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][3] ), .Y(n1961) );
  AOI21XLM U2403 ( .A0(n1962), .A1(n1961), .B0(n2025), .Y(n1963) );
  NOR4XLM U2404 ( .A(n1966), .B(n1965), .C(n1964), .D(n1963), .Y(n1967) );
  AOI2BB2XLM U2405 ( .B0(n2033), .B1(n1967), .A0N(RdData_wire[3]), .A1N(n2033), 
        .Y(n680) );
  AOI22XLM U2406 ( .A0(n2021), .A1(\regfile_inst/regfile[7][4] ), .B0(n2022), 
        .B1(REG3_wire[4]), .Y(n1969) );
  AOI22XLM U2407 ( .A0(n2024), .A1(\regfile_inst/regfile[15][4] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][4] ), .Y(n1968) );
  AOI21XLM U2408 ( .A0(n1969), .A1(n1968), .B0(n2010), .Y(n1980) );
  AOI22XLM U2409 ( .A0(REG2_wire[4]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][4] ), .Y(n1971) );
  AOI22XLM U2410 ( .A0(n2024), .A1(\regfile_inst/regfile[14][4] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][4] ), .Y(n1970) );
  AOI21XLM U2411 ( .A0(n1971), .A1(n1970), .B0(n2013), .Y(n1979) );
  AOI2BB2XLM U2412 ( .B0(n2021), .B1(\regfile_inst/regfile[5][4] ), .A0N(n1972), .A1N(n2016), .Y(n1974) );
  AOI22XLM U2413 ( .A0(n2024), .A1(\regfile_inst/regfile[13][4] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][4] ), .Y(n1973) );
  AOI21BXLM U2414 ( .A0(n1974), .A1(n1973), .B0N(n2018), .Y(n1978) );
  AOI22XLM U2415 ( .A0(REG0_wire[4]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[4][4] ), .Y(n1976) );
  AOI22XLM U2416 ( .A0(n2024), .A1(\regfile_inst/regfile[12][4] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][4] ), .Y(n1975) );
  AOI21XLM U2417 ( .A0(n1976), .A1(n1975), .B0(n2025), .Y(n1977) );
  NOR4XLM U2418 ( .A(n1980), .B(n1979), .C(n1978), .D(n1977), .Y(n1981) );
  AOI2BB2XLM U2419 ( .B0(n2033), .B1(n1981), .A0N(RdData_wire[4]), .A1N(n2033), 
        .Y(n679) );
  AOI22XLM U2420 ( .A0(n2021), .A1(\regfile_inst/regfile[7][5] ), .B0(n2022), 
        .B1(REG3_wire[5]), .Y(n1983) );
  AOI22XLM U2421 ( .A0(n2024), .A1(\regfile_inst/regfile[15][5] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][5] ), .Y(n1982) );
  AOI21XLM U2422 ( .A0(n1983), .A1(n1982), .B0(n2010), .Y(n1994) );
  AOI22XLM U2423 ( .A0(REG2_wire[5]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][5] ), .Y(n1985) );
  AOI21XLM U2424 ( .A0(n1985), .A1(n1984), .B0(n2013), .Y(n1993) );
  AOI2BB2XLM U2425 ( .B0(n2021), .B1(\regfile_inst/regfile[5][5] ), .A0N(n1986), .A1N(n2016), .Y(n1988) );
  AOI22XLM U2426 ( .A0(n2024), .A1(\regfile_inst/regfile[13][5] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][5] ), .Y(n1987) );
  AOI21BXLM U2427 ( .A0(n1988), .A1(n1987), .B0N(n2018), .Y(n1992) );
  AOI22XLM U2428 ( .A0(REG0_wire[5]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[4][5] ), .Y(n1990) );
  AOI22XLM U2429 ( .A0(n2024), .A1(\regfile_inst/regfile[12][5] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][5] ), .Y(n1989) );
  AOI21XLM U2430 ( .A0(n1990), .A1(n1989), .B0(n2025), .Y(n1991) );
  NOR4XLM U2431 ( .A(n1994), .B(n1993), .C(n1992), .D(n1991), .Y(n1995) );
  AOI2BB2XLM U2432 ( .B0(n2033), .B1(n1995), .A0N(RdData_wire[5]), .A1N(n2033), 
        .Y(n678) );
  AOI22XLM U2433 ( .A0(n2021), .A1(\regfile_inst/regfile[7][6] ), .B0(n2022), 
        .B1(REG3_wire[6]), .Y(n1997) );
  AOI22XLM U2434 ( .A0(n2024), .A1(\regfile_inst/regfile[15][6] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][6] ), .Y(n1996) );
  AOI21XLM U2435 ( .A0(n1997), .A1(n1996), .B0(n2010), .Y(n2008) );
  AOI22XLM U2436 ( .A0(REG2_wire[6]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[6][6] ), .Y(n1999) );
  AOI22XLM U2437 ( .A0(n2024), .A1(\regfile_inst/regfile[14][6] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][6] ), .Y(n1998) );
  AOI21XLM U2438 ( .A0(n1999), .A1(n1998), .B0(n2013), .Y(n2007) );
  AOI2BB2XLM U2439 ( .B0(n2021), .B1(\regfile_inst/regfile[5][6] ), .A0N(n2000), .A1N(n2016), .Y(n2002) );
  AOI22XLM U2440 ( .A0(n2024), .A1(\regfile_inst/regfile[13][6] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][6] ), .Y(n2001) );
  AOI21BXLM U2441 ( .A0(n2002), .A1(n2001), .B0N(n2018), .Y(n2006) );
  AOI22XLM U2442 ( .A0(REG0_wire[6]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[4][6] ), .Y(n2004) );
  AOI22XLM U2443 ( .A0(n2024), .A1(\regfile_inst/regfile[12][6] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][6] ), .Y(n2003) );
  AOI21XLM U2444 ( .A0(n2004), .A1(n2003), .B0(n2025), .Y(n2005) );
  NOR4XLM U2445 ( .A(n2008), .B(n2007), .C(n2006), .D(n2005), .Y(n2009) );
  AOI2BB2XLM U2446 ( .B0(n2033), .B1(n2009), .A0N(RdData_wire[6]), .A1N(n2033), 
        .Y(n677) );
  AOI22XLM U2447 ( .A0(n2021), .A1(\regfile_inst/regfile[7][0] ), .B0(n2022), 
        .B1(REG3_wire[0]), .Y(n2012) );
  AOI22XLM U2448 ( .A0(n2024), .A1(\regfile_inst/regfile[15][0] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[11][0] ), .Y(n2011) );
  AOI21XLM U2449 ( .A0(n2012), .A1(n2011), .B0(n2010), .Y(n2031) );
  AOI22XLM U2450 ( .A0(n2024), .A1(\regfile_inst/regfile[14][0] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[10][0] ), .Y(n2014) );
  AOI2BB2XLM U2451 ( .B0(n2021), .B1(\regfile_inst/regfile[5][0] ), .A0N(n2017), .A1N(n2016), .Y(n2020) );
  AOI22XLM U2452 ( .A0(n2024), .A1(\regfile_inst/regfile[13][0] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[9][0] ), .Y(n2019) );
  AOI21BXLM U2453 ( .A0(n2020), .A1(n2019), .B0N(n2018), .Y(n2029) );
  AOI22XLM U2454 ( .A0(REG0_wire[0]), .A1(n2022), .B0(n2021), .B1(
        \regfile_inst/regfile[4][0] ), .Y(n2027) );
  AOI22XLM U2455 ( .A0(n2024), .A1(\regfile_inst/regfile[12][0] ), .B0(n2023), 
        .B1(\regfile_inst/regfile[8][0] ), .Y(n2026) );
  AOI21XLM U2456 ( .A0(n2027), .A1(n2026), .B0(n2025), .Y(n2028) );
  NOR4XLM U2457 ( .A(n2031), .B(n2030), .C(n2029), .D(n2028), .Y(n2032) );
  AOI2BB2XLM U2458 ( .B0(n2033), .B1(n2032), .A0N(RdData_wire[0]), .A1N(n2033), 
        .Y(n676) );
endmodule

