/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : X-2025.06-SP2
// Date      : Fri Jul 31 15:51:32 2026
/////////////////////////////////////////////////////////////


module vending_top ( coin_in, sel_item, confirm, cancel, clk, rst, dispense, 
        change_out, error, display, state_out );
  input [1:0] coin_in;
  input [1:0] sel_item;
  output [7:0] change_out;
  output [7:0] display;
  output [2:0] state_out;
  input confirm, cancel, clk, rst;
  output dispense, error;
  wire   mem_write, read_valid, \u_memory/N62 , \u_memory/mem[0][4] ,
         \u_memory/mem[0][3] , \u_memory/mem[0][2] , \u_memory/mem[0][1] ,
         \u_memory/mem[0][0] , \u_memory/mem[1][4] , \u_memory/mem[1][3] ,
         \u_memory/mem[1][2] , \u_memory/mem[1][1] , \u_memory/mem[1][0] ,
         \u_memory/mem[2][4] , \u_memory/mem[2][3] , \u_memory/mem[2][2] ,
         \u_memory/mem[2][1] , \u_memory/mem[2][0] , \u_memory/mem[3][4] ,
         \u_memory/mem[3][3] , \u_memory/mem[3][2] , \u_memory/mem[3][1] ,
         \u_memory/mem[3][0] , n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n102, n103, n104, n105,
         n106, n110, n111, n112, n113, n114, n118, n119, n120, n121, n122,
         n126, n127, n128, n129, n130, n134, n135, n136, n137, n138, n139,
         n140, n141, n142, n143, n144, n145, n146, n147, n148, \intadd_0/CI ,
         \intadd_0/SUM[4] , \intadd_0/SUM[3] , \intadd_0/SUM[2] ,
         \intadd_0/SUM[1] , \intadd_0/SUM[0] , \intadd_0/n5 , \intadd_0/n4 ,
         \intadd_0/n3 , \intadd_0/n2 , \intadd_0/n1 , n158, n159, n160, n161,
         n162, n163, n164, n165, n166, n167, n168, n169, n170, n171, n172,
         n173, n174, n175, n176, n177, n178, n179, n180, n181, n182, n183,
         n184, n185, n186, n187, n188, n189, n190, n191, n192, n193, n194,
         n195, n196, n197, n198, n199, n200, n201, n202, n203, n204, n205,
         n206, n207, n208, n209, n210, n211, n212, n213, n214, n215, n216,
         n217, n218, n219, n220, n221, n222, n223, n224, n225, n226, n227,
         n228, n229, n230, n231, n232, n233, n234, n235, n236, n237, n238,
         n239, n240, n241, n242, n243, n244, n245, n246, n247, n248, n249,
         n250, n251, n252, n253, n254, n255, n256, n257, n258, n259, n260,
         n261, n262, n263, n264, n265, n266, n267, n268, n269, n270, n271,
         n272, n273, n274, n275, n276, n277, n278, n279, n280, n281, n282,
         n283, n284, n285, n286, n287;
  wire   [1:0] selected_item;
  wire   [7:0] price;
  wire   [7:0] stock;
  assign dispense = mem_write;

  DFFX1_RVT \selected_item_reg[1]  ( .D(n148), .CLK(clk), .Q(selected_item[1]), 
        .QN(n274) );
  DFFX1_RVT \u_control_unit/current_state_reg[2]  ( .D(n146), .CLK(clk), .Q(
        state_out[2]) );
  DFFX1_RVT \u_control_unit/current_state_reg[0]  ( .D(n81), .CLK(clk), .Q(
        state_out[0]), .QN(n282) );
  DFFX1_RVT \u_memory/read_valid_reg  ( .D(\u_memory/N62 ), .CLK(clk), .Q(
        read_valid) );
  DFFX1_RVT \u_control_unit/current_state_reg[1]  ( .D(n82), .CLK(clk), .Q(
        state_out[1]), .QN(n269) );
  DFFX1_RVT \u_memory/price_reg[0]  ( .D(n145), .CLK(clk), .Q(price[0]), .QN(
        n284) );
  DFFX1_RVT \u_memory/price_reg[1]  ( .D(n144), .CLK(clk), .Q(price[1]), .QN(
        n271) );
  DFFX1_RVT \u_memory/price_reg[2]  ( .D(n143), .CLK(clk), .Q(price[2]), .QN(
        n275) );
  DFFX1_RVT \u_memory/price_reg[3]  ( .D(n142), .CLK(clk), .Q(price[3]), .QN(
        n276) );
  DFFX1_RVT \u_memory/price_reg[4]  ( .D(n141), .CLK(clk), .Q(price[4]), .QN(
        n277) );
  DFFX1_RVT \u_memory/price_reg[5]  ( .D(n140), .CLK(clk), .Q(price[5]), .QN(
        n278) );
  DFFX1_RVT \u_memory/price_reg[6]  ( .D(n139), .CLK(clk), .Q(price[6]), .QN(
        n280) );
  DFFX1_RVT \u_memory/mem_reg[3][1]  ( .D(n129), .CLK(clk), .Q(
        \u_memory/mem[3][1] ) );
  DFFX1_RVT \u_memory/mem_reg[3][0]  ( .D(n130), .CLK(clk), .Q(
        \u_memory/mem[3][0] ) );
  DFFX1_RVT \u_memory/mem_reg[3][2]  ( .D(n128), .CLK(clk), .Q(
        \u_memory/mem[3][2] ) );
  DFFX1_RVT \u_memory/mem_reg[3][3]  ( .D(n127), .CLK(clk), .Q(
        \u_memory/mem[3][3] ) );
  DFFX1_RVT \u_memory/mem_reg[3][4]  ( .D(n126), .CLK(clk), .Q(
        \u_memory/mem[3][4] ) );
  DFFX1_RVT \u_memory/mem_reg[2][0]  ( .D(n122), .CLK(clk), .Q(
        \u_memory/mem[2][0] ) );
  DFFX1_RVT \u_memory/mem_reg[2][1]  ( .D(n121), .CLK(clk), .Q(
        \u_memory/mem[2][1] ) );
  DFFX1_RVT \u_memory/mem_reg[2][2]  ( .D(n120), .CLK(clk), .Q(
        \u_memory/mem[2][2] ) );
  DFFX1_RVT \u_memory/mem_reg[2][3]  ( .D(n119), .CLK(clk), .Q(
        \u_memory/mem[2][3] ) );
  DFFX1_RVT \u_memory/mem_reg[2][4]  ( .D(n118), .CLK(clk), .Q(
        \u_memory/mem[2][4] ) );
  DFFX1_RVT \u_memory/mem_reg[1][0]  ( .D(n114), .CLK(clk), .Q(
        \u_memory/mem[1][0] ) );
  DFFX1_RVT \u_memory/mem_reg[1][2]  ( .D(n112), .CLK(clk), .Q(
        \u_memory/mem[1][2] ) );
  DFFX1_RVT \u_memory/mem_reg[1][1]  ( .D(n113), .CLK(clk), .Q(
        \u_memory/mem[1][1] ) );
  DFFX1_RVT \u_memory/mem_reg[1][3]  ( .D(n111), .CLK(clk), .Q(
        \u_memory/mem[1][3] ) );
  DFFX1_RVT \u_memory/mem_reg[1][4]  ( .D(n110), .CLK(clk), .Q(
        \u_memory/mem[1][4] ) );
  DFFX1_RVT \u_memory/mem_reg[0][0]  ( .D(n106), .CLK(clk), .Q(
        \u_memory/mem[0][0] ) );
  DFFX1_RVT \u_memory/stock_reg[0]  ( .D(n138), .CLK(clk), .Q(stock[0]) );
  DFFX1_RVT \u_memory/mem_reg[0][2]  ( .D(n104), .CLK(clk), .Q(
        \u_memory/mem[0][2] ) );
  DFFX1_RVT \u_memory/stock_reg[2]  ( .D(n136), .CLK(clk), .Q(stock[2]) );
  DFFX1_RVT \u_memory/mem_reg[0][1]  ( .D(n105), .CLK(clk), .Q(
        \u_memory/mem[0][1] ) );
  DFFX1_RVT \u_memory/stock_reg[1]  ( .D(n137), .CLK(clk), .Q(stock[1]) );
  DFFX1_RVT \u_memory/mem_reg[0][3]  ( .D(n103), .CLK(clk), .Q(
        \u_memory/mem[0][3] ) );
  DFFX1_RVT \u_memory/stock_reg[3]  ( .D(n135), .CLK(clk), .Q(stock[3]) );
  DFFX1_RVT \u_memory/mem_reg[0][4]  ( .D(n102), .CLK(clk), .Q(
        \u_memory/mem[0][4] ) );
  DFFX1_RVT \u_memory/stock_reg[4]  ( .D(n134), .CLK(clk), .Q(stock[4]), .QN(
        n272) );
  DFFX1_RVT \u_credit_reg/credit_reg[0]  ( .D(n98), .CLK(clk), .Q(display[0]), 
        .QN(n273) );
  DFFX1_RVT \change_out_reg[0]  ( .D(n90), .CLK(clk), .Q(change_out[0]) );
  DFFX1_RVT \u_credit_reg/credit_reg[1]  ( .D(n97), .CLK(clk), .Q(display[1]), 
        .QN(n283) );
  DFFX1_RVT \change_out_reg[1]  ( .D(n89), .CLK(clk), .Q(change_out[1]) );
  DFFX1_RVT \u_credit_reg/credit_reg[2]  ( .D(n96), .CLK(clk), .Q(display[2]), 
        .QN(n285) );
  DFFX1_RVT \change_out_reg[2]  ( .D(n88), .CLK(clk), .Q(change_out[2]) );
  DFFX1_RVT \u_credit_reg/credit_reg[3]  ( .D(n95), .CLK(clk), .Q(display[3]), 
        .QN(n286) );
  DFFX1_RVT \change_out_reg[3]  ( .D(n87), .CLK(clk), .Q(change_out[3]) );
  DFFX1_RVT \u_credit_reg/credit_reg[4]  ( .D(n94), .CLK(clk), .Q(display[4]), 
        .QN(n279) );
  DFFX1_RVT \change_out_reg[4]  ( .D(n86), .CLK(clk), .Q(change_out[4]) );
  DFFX1_RVT \u_credit_reg/credit_reg[5]  ( .D(n93), .CLK(clk), .Q(display[5]), 
        .QN(n281) );
  DFFX1_RVT \change_out_reg[5]  ( .D(n85), .CLK(clk), .Q(change_out[5]) );
  DFFX1_RVT \u_credit_reg/credit_reg[6]  ( .D(n92), .CLK(clk), .Q(display[6]), 
        .QN(n287) );
  DFFX1_RVT \change_out_reg[6]  ( .D(n84), .CLK(clk), .Q(change_out[6]) );
  DFFX1_RVT \u_credit_reg/credit_reg[7]  ( .D(n91), .CLK(clk), .Q(display[7])
         );
  DFFX1_RVT \change_out_reg[7]  ( .D(n83), .CLK(clk), .Q(change_out[7]) );
  FADDX1_RVT \intadd_0/U6  ( .A(display[2]), .B(n275), .CI(\intadd_0/CI ), 
        .CO(\intadd_0/n5 ), .S(\intadd_0/SUM[0] ) );
  FADDX1_RVT \intadd_0/U5  ( .A(display[3]), .B(n276), .CI(\intadd_0/n5 ), 
        .CO(\intadd_0/n4 ), .S(\intadd_0/SUM[1] ) );
  FADDX1_RVT \intadd_0/U4  ( .A(display[4]), .B(n277), .CI(\intadd_0/n4 ), 
        .CO(\intadd_0/n3 ), .S(\intadd_0/SUM[2] ) );
  FADDX1_RVT \intadd_0/U3  ( .A(display[5]), .B(n278), .CI(\intadd_0/n3 ), 
        .CO(\intadd_0/n2 ), .S(\intadd_0/SUM[3] ) );
  FADDX1_RVT \intadd_0/U2  ( .A(display[6]), .B(n280), .CI(\intadd_0/n2 ), 
        .CO(\intadd_0/n1 ), .S(\intadd_0/SUM[4] ) );
  DFFX2_RVT \selected_item_reg[0]  ( .D(n147), .CLK(clk), .Q(selected_item[0]), 
        .QN(n270) );
  AOI221X1_RVT U167 ( .A1(n259), .A2(n258), .A3(n259), .A4(n257), .A5(rst), 
        .Y(n158) );
  INVX0_RVT U168 ( .A(n266), .Y(n159) );
  INVX0_RVT U169 ( .A(rst), .Y(n249) );
  NAND3X0_RVT U170 ( .A1(n158), .A2(n159), .A3(n160), .Y(n260) );
  NAND2X0_RVT U171 ( .A1(n269), .A2(n282), .Y(n160) );
  AND2X1_RVT U172 ( .A1(n161), .A2(n162), .Y(n236) );
  AND2X1_RVT U173 ( .A1(n256), .A2(n235), .Y(n161) );
  NAND2X0_RVT U174 ( .A1(n234), .A2(n287), .Y(n162) );
  NOR2X0_RVT U175 ( .A1(cancel), .A2(state_out[2]), .Y(n265) );
  NAND2X0_RVT U176 ( .A1(state_out[1]), .A2(n265), .Y(n165) );
  NOR4X1_RVT U177 ( .A1(rst), .A2(state_out[0]), .A3(read_valid), .A4(n165), 
        .Y(\u_memory/N62 ) );
  AND3X1_RVT U178 ( .A1(state_out[0]), .A2(state_out[1]), .A3(n265), .Y(
        mem_write) );
  INVX0_RVT U179 ( .A(confirm), .Y(n255) );
  NBUFFX2_RVT U180 ( .A(n249), .Y(n268) );
  OA221X1_RVT U181 ( .A1(confirm), .A2(selected_item[1]), .A3(n255), .A4(
        sel_item[1]), .A5(n268), .Y(n148) );
  OA221X1_RVT U182 ( .A1(confirm), .A2(selected_item[0]), .A3(n255), .A4(
        sel_item[0]), .A5(n268), .Y(n147) );
  INVX1_RVT U183 ( .A(cancel), .Y(n240) );
  AND3X1_RVT U184 ( .A1(state_out[0]), .A2(n240), .A3(n269), .Y(n203) );
  AND2X1_RVT U185 ( .A1(n203), .A2(state_out[2]), .Y(error) );
  NAND2X0_RVT U186 ( .A1(price[0]), .A2(n273), .Y(n241) );
  AO222X1_RVT U187 ( .A1(display[1]), .A2(n241), .A3(display[1]), .A4(n271), 
        .A5(n241), .A6(n271), .Y(\intadd_0/CI ) );
  INVX0_RVT U188 ( .A(\u_memory/N62 ), .Y(n264) );
  NOR4X1_RVT U189 ( .A1(stock[3]), .A2(stock[2]), .A3(stock[1]), .A4(stock[0]), 
        .Y(n163) );
  NOR2X0_RVT U190 ( .A1(display[7]), .A2(\intadd_0/n1 ), .Y(n250) );
  AO21X1_RVT U191 ( .A1(n163), .A2(n272), .A3(n250), .Y(n258) );
  AND4X1_RVT U192 ( .A1(n265), .A2(state_out[1]), .A3(n264), .A4(n258), .Y(
        n164) );
  AO222X1_RVT U193 ( .A1(n249), .A2(mem_write), .A3(n268), .A4(error), .A5(
        n249), .A6(n164), .Y(n146) );
  AO222X1_RVT U194 ( .A1(n249), .A2(state_out[0]), .A3(n268), .A4(read_valid), 
        .A5(n249), .A6(n165), .Y(n169) );
  AO22X1_RVT U195 ( .A1(n169), .A2(price[0]), .A3(\u_memory/N62 ), .A4(n270), 
        .Y(n145) );
  NAND2X0_RVT U196 ( .A1(selected_item[0]), .A2(n274), .Y(n166) );
  NAND2X0_RVT U197 ( .A1(selected_item[1]), .A2(n270), .Y(n186) );
  NAND2X0_RVT U198 ( .A1(n166), .A2(n186), .Y(n167) );
  AO22X1_RVT U199 ( .A1(\u_memory/N62 ), .A2(n167), .A3(price[1]), .A4(n169), 
        .Y(n144) );
  NAND2X0_RVT U200 ( .A1(selected_item[1]), .A2(selected_item[0]), .Y(n170) );
  INVX0_RVT U201 ( .A(n170), .Y(n168) );
  AO22X1_RVT U202 ( .A1(n168), .A2(\u_memory/N62 ), .A3(n169), .A4(price[2]), 
        .Y(n143) );
  AO22X1_RVT U203 ( .A1(price[3]), .A2(n169), .A3(\u_memory/N62 ), .A4(n270), 
        .Y(n142) );
  AO22X1_RVT U204 ( .A1(price[4]), .A2(n169), .A3(\u_memory/N62 ), .A4(n274), 
        .Y(n141) );
  AO22X1_RVT U205 ( .A1(selected_item[0]), .A2(\u_memory/N62 ), .A3(n169), 
        .A4(price[5]), .Y(n140) );
  AO22X1_RVT U206 ( .A1(selected_item[1]), .A2(\u_memory/N62 ), .A3(n169), 
        .A4(price[6]), .Y(n139) );
  MUX41X1_RVT U207 ( .A1(\u_memory/mem[3][0] ), .A3(\u_memory/mem[1][0] ), 
        .A2(\u_memory/mem[2][0] ), .A4(\u_memory/mem[0][0] ), .S0(n274), .S1(
        n270), .Y(n187) );
  AO22X1_RVT U208 ( .A1(n169), .A2(stock[0]), .A3(\u_memory/N62 ), .A4(n187), 
        .Y(n138) );
  MUX41X1_RVT U209 ( .A1(\u_memory/mem[1][1] ), .A3(\u_memory/mem[0][1] ), 
        .A2(\u_memory/mem[3][1] ), .A4(\u_memory/mem[2][1] ), .S0(n270), .S1(
        selected_item[1]), .Y(n171) );
  AO22X1_RVT U210 ( .A1(n169), .A2(stock[1]), .A3(\u_memory/N62 ), .A4(n171), 
        .Y(n137) );
  MUX41X1_RVT U211 ( .A1(\u_memory/mem[2][2] ), .A3(\u_memory/mem[0][2] ), 
        .A2(\u_memory/mem[3][2] ), .A4(\u_memory/mem[1][2] ), .S0(n274), .S1(
        selected_item[0]), .Y(n175) );
  AO22X1_RVT U212 ( .A1(n169), .A2(stock[2]), .A3(\u_memory/N62 ), .A4(n175), 
        .Y(n136) );
  MUX41X1_RVT U213 ( .A1(\u_memory/mem[2][3] ), .A3(\u_memory/mem[0][3] ), 
        .A2(\u_memory/mem[3][3] ), .A4(\u_memory/mem[1][3] ), .S0(n274), .S1(
        selected_item[0]), .Y(n178) );
  AO22X1_RVT U214 ( .A1(n169), .A2(stock[3]), .A3(\u_memory/N62 ), .A4(n178), 
        .Y(n135) );
  MUX41X1_RVT U215 ( .A1(\u_memory/mem[2][4] ), .A3(\u_memory/mem[0][4] ), 
        .A2(\u_memory/mem[3][4] ), .A4(\u_memory/mem[1][4] ), .S0(n274), .S1(
        selected_item[0]), .Y(n181) );
  AO22X1_RVT U216 ( .A1(n169), .A2(stock[4]), .A3(\u_memory/N62 ), .A4(n181), 
        .Y(n134) );
  OR2X1_RVT U217 ( .A1(n171), .A2(n187), .Y(n176) );
  OR2X1_RVT U218 ( .A1(n176), .A2(n175), .Y(n179) );
  OR2X1_RVT U219 ( .A1(n179), .A2(n178), .Y(n182) );
  OR2X1_RVT U220 ( .A1(n182), .A2(n181), .Y(n183) );
  NAND2X0_RVT U221 ( .A1(n183), .A2(mem_write), .Y(n194) );
  OA21X1_RVT U222 ( .A1(n170), .A2(n194), .A3(n249), .Y(n185) );
  INVX0_RVT U223 ( .A(n187), .Y(n172) );
  INVX0_RVT U224 ( .A(n185), .Y(n173) );
  AND2X1_RVT U225 ( .A1(n249), .A2(n173), .Y(n184) );
  AO22X1_RVT U226 ( .A1(\u_memory/mem[3][0] ), .A2(n185), .A3(n172), .A4(n184), 
        .Y(n130) );
  HADDX1_RVT U227 ( .A0(n172), .B0(n171), .SO(n196) );
  AO221X1_RVT U228 ( .A1(n196), .A2(n173), .A3(n185), .A4(\u_memory/mem[3][1] ), .A5(rst), .Y(n129) );
  INVX0_RVT U229 ( .A(n179), .Y(n174) );
  AO21X1_RVT U230 ( .A1(n176), .A2(n175), .A3(n174), .Y(n198) );
  AO22X1_RVT U231 ( .A1(\u_memory/mem[3][2] ), .A2(n185), .A3(n184), .A4(n198), 
        .Y(n128) );
  INVX0_RVT U232 ( .A(n182), .Y(n177) );
  AO21X1_RVT U233 ( .A1(n179), .A2(n178), .A3(n177), .Y(n199) );
  AO22X1_RVT U234 ( .A1(\u_memory/mem[3][3] ), .A2(n185), .A3(n184), .A4(n199), 
        .Y(n127) );
  INVX0_RVT U235 ( .A(n183), .Y(n180) );
  AO21X1_RVT U236 ( .A1(n182), .A2(n181), .A3(n180), .Y(n200) );
  AO22X1_RVT U237 ( .A1(\u_memory/mem[3][4] ), .A2(n185), .A3(n184), .A4(n200), 
        .Y(n126) );
  OA21X1_RVT U238 ( .A1(n186), .A2(n194), .A3(n249), .Y(n190) );
  INVX0_RVT U239 ( .A(n190), .Y(n188) );
  NAND2X0_RVT U240 ( .A1(n268), .A2(n187), .Y(n195) );
  AO22X1_RVT U241 ( .A1(n190), .A2(\u_memory/mem[2][0] ), .A3(n188), .A4(n195), 
        .Y(n122) );
  AO221X1_RVT U242 ( .A1(n196), .A2(n188), .A3(n190), .A4(\u_memory/mem[2][1] ), .A5(rst), .Y(n121) );
  AND2X1_RVT U243 ( .A1(n249), .A2(n188), .Y(n189) );
  AO22X1_RVT U244 ( .A1(\u_memory/mem[2][2] ), .A2(n190), .A3(n189), .A4(n198), 
        .Y(n120) );
  AO22X1_RVT U245 ( .A1(\u_memory/mem[2][3] ), .A2(n190), .A3(n189), .A4(n199), 
        .Y(n119) );
  AO22X1_RVT U246 ( .A1(\u_memory/mem[2][4] ), .A2(n190), .A3(n189), .A4(n200), 
        .Y(n118) );
  AO222X1_RVT U247 ( .A1(n268), .A2(selected_item[1]), .A3(n268), .A4(n270), 
        .A5(n249), .A6(n194), .Y(n193) );
  INVX0_RVT U248 ( .A(n193), .Y(n191) );
  AO22X1_RVT U249 ( .A1(n191), .A2(n195), .A3(n193), .A4(\u_memory/mem[1][0] ), 
        .Y(n114) );
  AND2X1_RVT U250 ( .A1(n191), .A2(n249), .Y(n192) );
  AO22X1_RVT U251 ( .A1(\u_memory/mem[1][1] ), .A2(n193), .A3(n192), .A4(n196), 
        .Y(n113) );
  AO221X1_RVT U252 ( .A1(n198), .A2(n191), .A3(n193), .A4(\u_memory/mem[1][2] ), .A5(rst), .Y(n112) );
  AO22X1_RVT U253 ( .A1(\u_memory/mem[1][3] ), .A2(n193), .A3(n192), .A4(n199), 
        .Y(n111) );
  AO22X1_RVT U254 ( .A1(\u_memory/mem[1][4] ), .A2(n193), .A3(n192), .A4(n200), 
        .Y(n110) );
  AO222X1_RVT U255 ( .A1(n268), .A2(selected_item[0]), .A3(n268), .A4(
        selected_item[1]), .A5(n268), .A6(n194), .Y(n202) );
  INVX0_RVT U256 ( .A(n202), .Y(n197) );
  AO22X1_RVT U257 ( .A1(n197), .A2(n195), .A3(n202), .A4(\u_memory/mem[0][0] ), 
        .Y(n106) );
  AND2X1_RVT U258 ( .A1(n197), .A2(n249), .Y(n201) );
  AO22X1_RVT U259 ( .A1(\u_memory/mem[0][1] ), .A2(n202), .A3(n201), .A4(n196), 
        .Y(n105) );
  AO221X1_RVT U260 ( .A1(n198), .A2(n197), .A3(n202), .A4(\u_memory/mem[0][2] ), .A5(rst), .Y(n104) );
  AO22X1_RVT U261 ( .A1(\u_memory/mem[0][3] ), .A2(n202), .A3(n201), .A4(n199), 
        .Y(n103) );
  AO22X1_RVT U262 ( .A1(\u_memory/mem[0][4] ), .A2(n202), .A3(n201), .A4(n200), 
        .Y(n102) );
  NAND2X0_RVT U263 ( .A1(n265), .A2(n269), .Y(n259) );
  INVX0_RVT U264 ( .A(n259), .Y(n256) );
  INVX0_RVT U265 ( .A(coin_in[1]), .Y(n262) );
  NAND2X0_RVT U266 ( .A1(coin_in[0]), .A2(n262), .Y(n220) );
  INVX0_RVT U267 ( .A(n220), .Y(n206) );
  NAND2X0_RVT U268 ( .A1(n256), .A2(n206), .Y(n204) );
  INVX0_RVT U269 ( .A(n204), .Y(n205) );
  OA21X1_RVT U270 ( .A1(n203), .A2(n265), .A3(n249), .Y(n238) );
  OA221X1_RVT U271 ( .A1(display[0]), .A2(n205), .A3(n273), .A4(n204), .A5(
        n238), .Y(n98) );
  INVX0_RVT U272 ( .A(coin_in[0]), .Y(n261) );
  AO22X1_RVT U273 ( .A1(coin_in[1]), .A2(n261), .A3(n206), .A4(display[0]), 
        .Y(n209) );
  NAND2X0_RVT U274 ( .A1(n256), .A2(n209), .Y(n207) );
  INVX0_RVT U275 ( .A(n207), .Y(n208) );
  OA221X1_RVT U276 ( .A1(display[1]), .A2(n208), .A3(n283), .A4(n207), .A5(
        n238), .Y(n97) );
  AO22X1_RVT U277 ( .A1(coin_in[1]), .A2(coin_in[0]), .A3(display[1]), .A4(
        n209), .Y(n212) );
  NAND2X0_RVT U278 ( .A1(n256), .A2(n212), .Y(n210) );
  INVX0_RVT U279 ( .A(n210), .Y(n211) );
  OA221X1_RVT U280 ( .A1(display[2]), .A2(n211), .A3(n285), .A4(n210), .A5(
        n238), .Y(n96) );
  NAND2X0_RVT U281 ( .A1(display[2]), .A2(n212), .Y(n213) );
  NAND2X0_RVT U282 ( .A1(n220), .A2(n213), .Y(n216) );
  OR2X1_RVT U283 ( .A1(n220), .A2(n213), .Y(n217) );
  NAND3X0_RVT U284 ( .A1(n256), .A2(n216), .A3(n217), .Y(n214) );
  INVX0_RVT U285 ( .A(n214), .Y(n215) );
  OA221X1_RVT U286 ( .A1(display[3]), .A2(n215), .A3(n286), .A4(n214), .A5(
        n238), .Y(n95) );
  NAND2X0_RVT U287 ( .A1(coin_in[1]), .A2(n261), .Y(n219) );
  NAND2X0_RVT U288 ( .A1(display[3]), .A2(n216), .Y(n218) );
  AO22X1_RVT U289 ( .A1(n220), .A2(n219), .A3(n218), .A4(n217), .Y(n224) );
  NAND3X0_RVT U290 ( .A1(n220), .A2(n219), .A3(n218), .Y(n223) );
  NAND3X0_RVT U291 ( .A1(n256), .A2(n224), .A3(n223), .Y(n221) );
  INVX0_RVT U292 ( .A(n221), .Y(n222) );
  OA221X1_RVT U293 ( .A1(display[4]), .A2(n222), .A3(n279), .A4(n221), .A5(
        n238), .Y(n94) );
  INVX0_RVT U294 ( .A(n223), .Y(n225) );
  OA21X1_RVT U295 ( .A1(n279), .A2(n225), .A3(n224), .Y(n229) );
  INVX0_RVT U296 ( .A(n229), .Y(n226) );
  AO221X1_RVT U297 ( .A1(n262), .A2(n229), .A3(coin_in[1]), .A4(n226), .A5(
        n259), .Y(n227) );
  INVX0_RVT U298 ( .A(n227), .Y(n228) );
  OA221X1_RVT U299 ( .A1(display[5]), .A2(n228), .A3(n281), .A4(n227), .A5(
        n238), .Y(n93) );
  OA222X1_RVT U300 ( .A1(n262), .A2(n281), .A3(n262), .A4(n229), .A5(n281), 
        .A6(n229), .Y(n231) );
  NAND2X0_RVT U301 ( .A1(coin_in[1]), .A2(coin_in[0]), .Y(n230) );
  NAND2X0_RVT U302 ( .A1(n231), .A2(n230), .Y(n235) );
  OR3X1_RVT U303 ( .A1(n261), .A2(n262), .A3(n231), .Y(n234) );
  NAND3X0_RVT U304 ( .A1(n256), .A2(n235), .A3(n234), .Y(n232) );
  INVX0_RVT U305 ( .A(n232), .Y(n233) );
  OA221X1_RVT U306 ( .A1(display[6]), .A2(n233), .A3(n287), .A4(n232), .A5(
        n238), .Y(n92) );
  HADDX1_RVT U307 ( .A0(display[7]), .B0(n236), .SO(n237) );
  AND2X1_RVT U308 ( .A1(n238), .A2(n237), .Y(n91) );
  AO221X1_RVT U309 ( .A1(n240), .A2(state_out[0]), .A3(n240), .A4(state_out[1]), .A5(n265), .Y(n239) );
  NAND2X0_RVT U310 ( .A1(n268), .A2(n239), .Y(n242) );
  AND3X1_RVT U311 ( .A1(n268), .A2(n240), .A3(n242), .Y(n251) );
  AO22X1_RVT U312 ( .A1(n251), .A2(n284), .A3(cancel), .A4(n249), .Y(n243) );
  INVX0_RVT U313 ( .A(n241), .Y(n244) );
  INVX0_RVT U314 ( .A(n242), .Y(n252) );
  AO222X1_RVT U315 ( .A1(n243), .A2(display[0]), .A3(n251), .A4(n244), .A5(
        n252), .A6(change_out[0]), .Y(n90) );
  AO22X1_RVT U316 ( .A1(display[1]), .A2(n271), .A3(n283), .A4(price[1]), .Y(
        n245) );
  HADDX1_RVT U317 ( .A0(n245), .B0(n244), .SO(n247) );
  AND2X1_RVT U318 ( .A1(cancel), .A2(n249), .Y(n248) );
  AO22X1_RVT U319 ( .A1(display[1]), .A2(n248), .A3(n252), .A4(change_out[1]), 
        .Y(n246) );
  AO21X1_RVT U320 ( .A1(n247), .A2(n251), .A3(n246), .Y(n89) );
  AO222X1_RVT U321 ( .A1(display[2]), .A2(n248), .A3(n252), .A4(change_out[2]), 
        .A5(\intadd_0/SUM[0] ), .A6(n251), .Y(n88) );
  AO222X1_RVT U322 ( .A1(display[3]), .A2(n248), .A3(n252), .A4(change_out[3]), 
        .A5(\intadd_0/SUM[1] ), .A6(n251), .Y(n87) );
  AO222X1_RVT U323 ( .A1(display[4]), .A2(n248), .A3(n252), .A4(change_out[4]), 
        .A5(\intadd_0/SUM[2] ), .A6(n251), .Y(n86) );
  AO222X1_RVT U324 ( .A1(display[5]), .A2(n248), .A3(n252), .A4(change_out[5]), 
        .A5(\intadd_0/SUM[3] ), .A6(n251), .Y(n85) );
  AO222X1_RVT U325 ( .A1(display[6]), .A2(n248), .A3(n252), .A4(change_out[6]), 
        .A5(\intadd_0/SUM[4] ), .A6(n251), .Y(n84) );
  AO22X1_RVT U326 ( .A1(\intadd_0/n1 ), .A2(n251), .A3(cancel), .A4(n249), .Y(
        n254) );
  AO22X1_RVT U327 ( .A1(n252), .A2(change_out[7]), .A3(n251), .A4(n250), .Y(
        n253) );
  AO21X1_RVT U328 ( .A1(display[7]), .A2(n254), .A3(n253), .Y(n83) );
  AND4X1_RVT U329 ( .A1(state_out[0]), .A2(n256), .A3(n268), .A4(n255), .Y(
        n266) );
  NAND2X0_RVT U330 ( .A1(n265), .A2(n282), .Y(n257) );
  NAND2X0_RVT U331 ( .A1(n264), .A2(n260), .Y(n82) );
  NAND3X0_RVT U332 ( .A1(n269), .A2(n262), .A3(n261), .Y(n263) );
  AND4X1_RVT U333 ( .A1(n265), .A2(n282), .A3(n264), .A4(n263), .Y(n267) );
  AO221X1_RVT U334 ( .A1(n268), .A2(error), .A3(n268), .A4(n267), .A5(n266), 
        .Y(n81) );
endmodule

