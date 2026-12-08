# File saved with Nlview 7.7.1 2023-07-26 3bc4126617 VDI=43 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 18
property maxzoom 7.5
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 18
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new lw_sw_datapath work:lw_sw_datapath:NOFILE -nosplit
load symbol alu work:alu:NOFILE HIERBOX pin zero_flag output.right pinBus alu_ctrl input.left [2:0] pinBus result output.right [31:0] pinBus src_a input.left [31:0] pinBus src_b input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux_2to1 work:mux_2to1:NOFILE HIERBOX pin sel input.left pinBus in0 input.left [31:0] pinBus in1 input.left [31:0] pinBus out_y output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol data_mem work:data_mem:NOFILE HIERBOX pin clock input.left pin write_en input.left pinBus address input.left [31:0] pinBus data output.right [31:0] pinBus write_data input.left [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol instr_mem work:instr_mem:NOFILE HIERBOX pinBus address input.left [31:0] pinBus data output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol program_counter work:program_counter:NOFILE HIERBOX pin clock input.left pinBus pc_next input.left [31:0] pinBus pc_out output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol adder_32 work:adder_32:NOFILE HIERBOX pinBus op_a input.left [31:0] pinBus op_b input.left [31:0] pinBus sum output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol register_file work:register_file:NOFILE HIERBOX pin clock input.left pin rd_we input.left pinBus rd_addr input.left [4:0] pinBus rd_data input.left [31:0] pinBus rs1_addr input.left [4:0] pinBus rs1_data output.right [31:0] pinBus rs2_addr input.left [4:0] pinBus rs2_data output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol mux_2to1 work:abstract:NOFILE HIERBOX pin sel input.left pinBus in0 input.left [31:0] pinBus in1 input.left [31:0] pinBus out_y output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol extension_unit work:extension_unit:NOFILE HIERBOX pinBus ctrl input.left [2:0] pinBus din input.left [31:7] pinBus dout output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol tri_state_buffer work:tri_state_buffer:NOFILE HIERBOX pin output_en input.left pinBus buffer_input input.left [31:0] pinBus buffer_output output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load port alu_mux_ctl input -pg 1 -lvl 0 -x 0 -y 490
load port bit30 output -pg 1 -lvl 5 -x 1400 -y 120
load port clock input -pg 1 -lvl 0 -x 0 -y 350
load port data_mem_ctl input -pg 1 -lvl 0 -x 0 -y 610
load port output_buffer_ctl input -pg 1 -lvl 0 -x 0 -y 790
load port reg_write_ctl input -pg 1 -lvl 0 -x 0 -y 410
load port result_mux_ctl input -pg 1 -lvl 0 -x 0 -y 750
load port zero_flag output -pg 1 -lvl 5 -x 1400 -y 390
load portBus alu_ctl input [2:0] -attr @name alu_ctl[2:0] -pg 1 -lvl 0 -x 0 -y 290
load portBus funct3 output [2:0] -attr @name funct3[2:0] -pg 1 -lvl 5 -x 1400 -y 90
load portBus opcode output [6:0] -attr @name opcode[6:0] -pg 1 -lvl 5 -x 1400 -y 150
load portBus out_data output [31:0] -attr @name out_data[31:0] -pg 1 -lvl 5 -x 1400 -y 770
load portBus sign_extend_ctl input [2:0] -attr @name sign_extend_ctl[2:0] -pg 1 -lvl 0 -x 0 -y 250
load inst dp_alu alu work:alu:NOFILE -autohide -attr @cell(#000000) alu -pinBusAttr alu_ctrl @name alu_ctrl[2:0] -pinBusAttr result @name result[31:0] -pinBusAttr src_a @name src_a[31:0] -pinBusAttr src_b @name src_b[31:0] -pg 1 -lvl 4 -x 1140 -y 360
load inst dp_alu_src mux_2to1 work:mux_2to1:NOFILE -autohide -attr @cell(#000000) mux_2to1 -pinBusAttr in0 @name in0[31:0] -pinBusAttr in1 @name in1[31:0] -pinBusAttr out_y @name out_y[31:0] -pg 1 -lvl 3 -x 850 -y 440
load inst dp_data_mem data_mem work:data_mem:NOFILE -autohide -attr @cell(#000000) data_mem -pinBusAttr address @name address[31:0] -pinBusAttr data @name data[31:0] -pinBusAttr write_data @name write_data[31:0] -pg 1 -lvl 2 -x 570 -y 540
load inst dp_instr_mem instr_mem work:instr_mem:NOFILE -autohide -attr @cell(#000000) instr_mem -pinBusAttr address @name address[31:0] -pinBusAttr data @name data[31:0] -pg 1 -lvl 4 -x 1140 -y 140
load inst dp_pc program_counter work:program_counter:NOFILE -autohide -attr @cell(#000000) program_counter -pinBusAttr pc_next @name pc_next[31:0] -pinBusAttr pc_out @name pc_out[31:0] -pg 1 -lvl 3 -x 850 -y 60
load inst dp_pc_adder adder_32 work:adder_32:NOFILE -autohide -attr @cell(#000000) adder_32 -pinBusAttr op_a @name op_a[31:0] -pinBusAttr op_b @name op_b[31:0] -pinBusAttr op_b @attr V=X\"00000004\" -pinBusAttr sum @name sum[31:0] -pg 1 -lvl 2 -x 570 -y 80
load inst dp_regfile register_file work:register_file:NOFILE -autohide -attr @cell(#000000) register_file -pinBusAttr rd_addr @name rd_addr[4:0] -pinBusAttr rd_data @name rd_data[31:0] -pinBusAttr rs1_addr @name rs1_addr[4:0] -pinBusAttr rs1_data @name rs1_data[31:0] -pinBusAttr rs2_addr @name rs2_addr[4:0] -pinBusAttr rs2_data @name rs2_data[31:0] -pg 1 -lvl 1 -x 170 -y 340
load inst dp_result_src mux_2to1 work:abstract:NOFILE -autohide -attr @cell(#000000) mux_2to1 -pinBusAttr in0 @name in0[31:0] -pinBusAttr in1 @name in1[31:0] -pinBusAttr out_y @name out_y[31:0] -pg 1 -lvl 3 -x 850 -y 700
load inst dp_sign_extend extension_unit work:extension_unit:NOFILE -autohide -attr @cell(#000000) extension_unit -pinBusAttr ctrl @name ctrl[2:0] -pinBusAttr din @name din[31:7] -pinBusAttr dout @name dout[31:0] -pg 1 -lvl 2 -x 570 -y 240
load inst dp_tri_state_buffer tri_state_buffer work:tri_state_buffer:NOFILE -autohide -attr @cell(#000000) tri_state_buffer -pinBusAttr buffer_input @name buffer_input[31:0] -pinBusAttr buffer_output @name buffer_output[31:0] -pg 1 -lvl 4 -x 1140 -y 760
load net <const0> -ground -pin dp_pc_adder op_b[31] -pin dp_pc_adder op_b[30] -pin dp_pc_adder op_b[29] -pin dp_pc_adder op_b[28] -pin dp_pc_adder op_b[27] -pin dp_pc_adder op_b[26] -pin dp_pc_adder op_b[25] -pin dp_pc_adder op_b[24] -pin dp_pc_adder op_b[23] -pin dp_pc_adder op_b[22] -pin dp_pc_adder op_b[21] -pin dp_pc_adder op_b[20] -pin dp_pc_adder op_b[19] -pin dp_pc_adder op_b[18] -pin dp_pc_adder op_b[17] -pin dp_pc_adder op_b[16] -pin dp_pc_adder op_b[15] -pin dp_pc_adder op_b[14] -pin dp_pc_adder op_b[13] -pin dp_pc_adder op_b[12] -pin dp_pc_adder op_b[11] -pin dp_pc_adder op_b[10] -pin dp_pc_adder op_b[9] -pin dp_pc_adder op_b[8] -pin dp_pc_adder op_b[7] -pin dp_pc_adder op_b[6] -pin dp_pc_adder op_b[5] -pin dp_pc_adder op_b[4] -pin dp_pc_adder op_b[3] -pin dp_pc_adder op_b[1] -pin dp_pc_adder op_b[0]
load net <const1> -power -attr @rip 2 -pin dp_pc_adder op_b[2]
load net alu_ctl[0] -attr @rip alu_ctl[0] -port alu_ctl[0] -pin dp_alu alu_ctrl[0]
load net alu_ctl[1] -attr @rip alu_ctl[1] -port alu_ctl[1] -pin dp_alu alu_ctrl[1]
load net alu_ctl[2] -attr @rip alu_ctl[2] -port alu_ctl[2] -pin dp_alu alu_ctrl[2]
load net alu_mux_ctl -port alu_mux_ctl -pin dp_alu_src sel
netloc alu_mux_ctl 1 0 3 NJ 490 NJ 490 NJ
load net alu_mux_o[0] -attr @rip out_y[0] -pin dp_alu src_b[0] -pin dp_alu_src out_y[0]
load net alu_mux_o[10] -attr @rip out_y[10] -pin dp_alu src_b[10] -pin dp_alu_src out_y[10]
load net alu_mux_o[11] -attr @rip out_y[11] -pin dp_alu src_b[11] -pin dp_alu_src out_y[11]
load net alu_mux_o[12] -attr @rip out_y[12] -pin dp_alu src_b[12] -pin dp_alu_src out_y[12]
load net alu_mux_o[13] -attr @rip out_y[13] -pin dp_alu src_b[13] -pin dp_alu_src out_y[13]
load net alu_mux_o[14] -attr @rip out_y[14] -pin dp_alu src_b[14] -pin dp_alu_src out_y[14]
load net alu_mux_o[15] -attr @rip out_y[15] -pin dp_alu src_b[15] -pin dp_alu_src out_y[15]
load net alu_mux_o[16] -attr @rip out_y[16] -pin dp_alu src_b[16] -pin dp_alu_src out_y[16]
load net alu_mux_o[17] -attr @rip out_y[17] -pin dp_alu src_b[17] -pin dp_alu_src out_y[17]
load net alu_mux_o[18] -attr @rip out_y[18] -pin dp_alu src_b[18] -pin dp_alu_src out_y[18]
load net alu_mux_o[19] -attr @rip out_y[19] -pin dp_alu src_b[19] -pin dp_alu_src out_y[19]
load net alu_mux_o[1] -attr @rip out_y[1] -pin dp_alu src_b[1] -pin dp_alu_src out_y[1]
load net alu_mux_o[20] -attr @rip out_y[20] -pin dp_alu src_b[20] -pin dp_alu_src out_y[20]
load net alu_mux_o[21] -attr @rip out_y[21] -pin dp_alu src_b[21] -pin dp_alu_src out_y[21]
load net alu_mux_o[22] -attr @rip out_y[22] -pin dp_alu src_b[22] -pin dp_alu_src out_y[22]
load net alu_mux_o[23] -attr @rip out_y[23] -pin dp_alu src_b[23] -pin dp_alu_src out_y[23]
load net alu_mux_o[24] -attr @rip out_y[24] -pin dp_alu src_b[24] -pin dp_alu_src out_y[24]
load net alu_mux_o[25] -attr @rip out_y[25] -pin dp_alu src_b[25] -pin dp_alu_src out_y[25]
load net alu_mux_o[26] -attr @rip out_y[26] -pin dp_alu src_b[26] -pin dp_alu_src out_y[26]
load net alu_mux_o[27] -attr @rip out_y[27] -pin dp_alu src_b[27] -pin dp_alu_src out_y[27]
load net alu_mux_o[28] -attr @rip out_y[28] -pin dp_alu src_b[28] -pin dp_alu_src out_y[28]
load net alu_mux_o[29] -attr @rip out_y[29] -pin dp_alu src_b[29] -pin dp_alu_src out_y[29]
load net alu_mux_o[2] -attr @rip out_y[2] -pin dp_alu src_b[2] -pin dp_alu_src out_y[2]
load net alu_mux_o[30] -attr @rip out_y[30] -pin dp_alu src_b[30] -pin dp_alu_src out_y[30]
load net alu_mux_o[31] -attr @rip out_y[31] -pin dp_alu src_b[31] -pin dp_alu_src out_y[31]
load net alu_mux_o[3] -attr @rip out_y[3] -pin dp_alu src_b[3] -pin dp_alu_src out_y[3]
load net alu_mux_o[4] -attr @rip out_y[4] -pin dp_alu src_b[4] -pin dp_alu_src out_y[4]
load net alu_mux_o[5] -attr @rip out_y[5] -pin dp_alu src_b[5] -pin dp_alu_src out_y[5]
load net alu_mux_o[6] -attr @rip out_y[6] -pin dp_alu src_b[6] -pin dp_alu_src out_y[6]
load net alu_mux_o[7] -attr @rip out_y[7] -pin dp_alu src_b[7] -pin dp_alu_src out_y[7]
load net alu_mux_o[8] -attr @rip out_y[8] -pin dp_alu src_b[8] -pin dp_alu_src out_y[8]
load net alu_mux_o[9] -attr @rip out_y[9] -pin dp_alu src_b[9] -pin dp_alu_src out_y[9]
load net alu_result[0] -attr @rip result[0] -pin dp_alu result[0] -pin dp_data_mem address[0] -pin dp_result_src in0[0]
load net alu_result[10] -attr @rip result[10] -pin dp_alu result[10] -pin dp_data_mem address[10] -pin dp_result_src in0[10]
load net alu_result[11] -attr @rip result[11] -pin dp_alu result[11] -pin dp_data_mem address[11] -pin dp_result_src in0[11]
load net alu_result[12] -attr @rip result[12] -pin dp_alu result[12] -pin dp_data_mem address[12] -pin dp_result_src in0[12]
load net alu_result[13] -attr @rip result[13] -pin dp_alu result[13] -pin dp_data_mem address[13] -pin dp_result_src in0[13]
load net alu_result[14] -attr @rip result[14] -pin dp_alu result[14] -pin dp_data_mem address[14] -pin dp_result_src in0[14]
load net alu_result[15] -attr @rip result[15] -pin dp_alu result[15] -pin dp_data_mem address[15] -pin dp_result_src in0[15]
load net alu_result[16] -attr @rip result[16] -pin dp_alu result[16] -pin dp_data_mem address[16] -pin dp_result_src in0[16]
load net alu_result[17] -attr @rip result[17] -pin dp_alu result[17] -pin dp_data_mem address[17] -pin dp_result_src in0[17]
load net alu_result[18] -attr @rip result[18] -pin dp_alu result[18] -pin dp_data_mem address[18] -pin dp_result_src in0[18]
load net alu_result[19] -attr @rip result[19] -pin dp_alu result[19] -pin dp_data_mem address[19] -pin dp_result_src in0[19]
load net alu_result[1] -attr @rip result[1] -pin dp_alu result[1] -pin dp_data_mem address[1] -pin dp_result_src in0[1]
load net alu_result[20] -attr @rip result[20] -pin dp_alu result[20] -pin dp_data_mem address[20] -pin dp_result_src in0[20]
load net alu_result[21] -attr @rip result[21] -pin dp_alu result[21] -pin dp_data_mem address[21] -pin dp_result_src in0[21]
load net alu_result[22] -attr @rip result[22] -pin dp_alu result[22] -pin dp_data_mem address[22] -pin dp_result_src in0[22]
load net alu_result[23] -attr @rip result[23] -pin dp_alu result[23] -pin dp_data_mem address[23] -pin dp_result_src in0[23]
load net alu_result[24] -attr @rip result[24] -pin dp_alu result[24] -pin dp_data_mem address[24] -pin dp_result_src in0[24]
load net alu_result[25] -attr @rip result[25] -pin dp_alu result[25] -pin dp_data_mem address[25] -pin dp_result_src in0[25]
load net alu_result[26] -attr @rip result[26] -pin dp_alu result[26] -pin dp_data_mem address[26] -pin dp_result_src in0[26]
load net alu_result[27] -attr @rip result[27] -pin dp_alu result[27] -pin dp_data_mem address[27] -pin dp_result_src in0[27]
load net alu_result[28] -attr @rip result[28] -pin dp_alu result[28] -pin dp_data_mem address[28] -pin dp_result_src in0[28]
load net alu_result[29] -attr @rip result[29] -pin dp_alu result[29] -pin dp_data_mem address[29] -pin dp_result_src in0[29]
load net alu_result[2] -attr @rip result[2] -pin dp_alu result[2] -pin dp_data_mem address[2] -pin dp_result_src in0[2]
load net alu_result[30] -attr @rip result[30] -pin dp_alu result[30] -pin dp_data_mem address[30] -pin dp_result_src in0[30]
load net alu_result[31] -attr @rip result[31] -pin dp_alu result[31] -pin dp_data_mem address[31] -pin dp_result_src in0[31]
load net alu_result[3] -attr @rip result[3] -pin dp_alu result[3] -pin dp_data_mem address[3] -pin dp_result_src in0[3]
load net alu_result[4] -attr @rip result[4] -pin dp_alu result[4] -pin dp_data_mem address[4] -pin dp_result_src in0[4]
load net alu_result[5] -attr @rip result[5] -pin dp_alu result[5] -pin dp_data_mem address[5] -pin dp_result_src in0[5]
load net alu_result[6] -attr @rip result[6] -pin dp_alu result[6] -pin dp_data_mem address[6] -pin dp_result_src in0[6]
load net alu_result[7] -attr @rip result[7] -pin dp_alu result[7] -pin dp_data_mem address[7] -pin dp_result_src in0[7]
load net alu_result[8] -attr @rip result[8] -pin dp_alu result[8] -pin dp_data_mem address[8] -pin dp_result_src in0[8]
load net alu_result[9] -attr @rip result[9] -pin dp_alu result[9] -pin dp_data_mem address[9] -pin dp_result_src in0[9]
load net bit30 -attr @rip data[30] -port bit30 -pin dp_instr_mem data[30] -pin dp_sign_extend din[30]
load net clock -port clock -pin dp_data_mem clock -pin dp_pc clock -pin dp_regfile clock
netloc clock 1 0 3 20 510 360 10 740J
load net data_mem_ctl -port data_mem_ctl -pin dp_data_mem write_en
netloc data_mem_ctl 1 0 2 NJ 610 NJ
load net funct3[0] -attr @rip data[12] -pin dp_instr_mem data[12] -pin dp_sign_extend din[12] -port funct3[0]
load net funct3[1] -attr @rip data[13] -pin dp_instr_mem data[13] -pin dp_sign_extend din[13] -port funct3[1]
load net funct3[2] -attr @rip data[14] -pin dp_instr_mem data[14] -pin dp_sign_extend din[14] -port funct3[2]
load net imm_ext[0] -attr @rip dout[0] -pin dp_alu_src in1[0] -pin dp_sign_extend dout[0]
load net imm_ext[10] -attr @rip dout[10] -pin dp_alu_src in1[10] -pin dp_sign_extend dout[10]
load net imm_ext[11] -attr @rip dout[11] -pin dp_alu_src in1[11] -pin dp_sign_extend dout[11]
load net imm_ext[12] -attr @rip dout[12] -pin dp_alu_src in1[12] -pin dp_sign_extend dout[12]
load net imm_ext[13] -attr @rip dout[13] -pin dp_alu_src in1[13] -pin dp_sign_extend dout[13]
load net imm_ext[14] -attr @rip dout[14] -pin dp_alu_src in1[14] -pin dp_sign_extend dout[14]
load net imm_ext[15] -attr @rip dout[15] -pin dp_alu_src in1[15] -pin dp_sign_extend dout[15]
load net imm_ext[16] -attr @rip dout[16] -pin dp_alu_src in1[16] -pin dp_sign_extend dout[16]
load net imm_ext[17] -attr @rip dout[17] -pin dp_alu_src in1[17] -pin dp_sign_extend dout[17]
load net imm_ext[18] -attr @rip dout[18] -pin dp_alu_src in1[18] -pin dp_sign_extend dout[18]
load net imm_ext[19] -attr @rip dout[19] -pin dp_alu_src in1[19] -pin dp_sign_extend dout[19]
load net imm_ext[1] -attr @rip dout[1] -pin dp_alu_src in1[1] -pin dp_sign_extend dout[1]
load net imm_ext[20] -attr @rip dout[20] -pin dp_alu_src in1[20] -pin dp_sign_extend dout[20]
load net imm_ext[21] -attr @rip dout[21] -pin dp_alu_src in1[21] -pin dp_sign_extend dout[21]
load net imm_ext[22] -attr @rip dout[22] -pin dp_alu_src in1[22] -pin dp_sign_extend dout[22]
load net imm_ext[23] -attr @rip dout[23] -pin dp_alu_src in1[23] -pin dp_sign_extend dout[23]
load net imm_ext[24] -attr @rip dout[24] -pin dp_alu_src in1[24] -pin dp_sign_extend dout[24]
load net imm_ext[25] -attr @rip dout[25] -pin dp_alu_src in1[25] -pin dp_sign_extend dout[25]
load net imm_ext[26] -attr @rip dout[26] -pin dp_alu_src in1[26] -pin dp_sign_extend dout[26]
load net imm_ext[27] -attr @rip dout[27] -pin dp_alu_src in1[27] -pin dp_sign_extend dout[27]
load net imm_ext[28] -attr @rip dout[28] -pin dp_alu_src in1[28] -pin dp_sign_extend dout[28]
load net imm_ext[29] -attr @rip dout[29] -pin dp_alu_src in1[29] -pin dp_sign_extend dout[29]
load net imm_ext[2] -attr @rip dout[2] -pin dp_alu_src in1[2] -pin dp_sign_extend dout[2]
load net imm_ext[30] -attr @rip dout[30] -pin dp_alu_src in1[30] -pin dp_sign_extend dout[30]
load net imm_ext[31] -attr @rip dout[31] -pin dp_alu_src in1[31] -pin dp_sign_extend dout[31]
load net imm_ext[3] -attr @rip dout[3] -pin dp_alu_src in1[3] -pin dp_sign_extend dout[3]
load net imm_ext[4] -attr @rip dout[4] -pin dp_alu_src in1[4] -pin dp_sign_extend dout[4]
load net imm_ext[5] -attr @rip dout[5] -pin dp_alu_src in1[5] -pin dp_sign_extend dout[5]
load net imm_ext[6] -attr @rip dout[6] -pin dp_alu_src in1[6] -pin dp_sign_extend dout[6]
load net imm_ext[7] -attr @rip dout[7] -pin dp_alu_src in1[7] -pin dp_sign_extend dout[7]
load net imm_ext[8] -attr @rip dout[8] -pin dp_alu_src in1[8] -pin dp_sign_extend dout[8]
load net imm_ext[9] -attr @rip dout[9] -pin dp_alu_src in1[9] -pin dp_sign_extend dout[9]
load net instruction[10] -attr @rip data[10] -pin dp_instr_mem data[10] -pin dp_regfile rd_addr[3] -pin dp_sign_extend din[10]
load net instruction[11] -attr @rip data[11] -pin dp_instr_mem data[11] -pin dp_regfile rd_addr[4] -pin dp_sign_extend din[11]
load net instruction[15] -attr @rip data[15] -pin dp_instr_mem data[15] -pin dp_regfile rs1_addr[0] -pin dp_sign_extend din[15]
load net instruction[16] -attr @rip data[16] -pin dp_instr_mem data[16] -pin dp_regfile rs1_addr[1] -pin dp_sign_extend din[16]
load net instruction[17] -attr @rip data[17] -pin dp_instr_mem data[17] -pin dp_regfile rs1_addr[2] -pin dp_sign_extend din[17]
load net instruction[18] -attr @rip data[18] -pin dp_instr_mem data[18] -pin dp_regfile rs1_addr[3] -pin dp_sign_extend din[18]
load net instruction[19] -attr @rip data[19] -pin dp_instr_mem data[19] -pin dp_regfile rs1_addr[4] -pin dp_sign_extend din[19]
load net instruction[20] -attr @rip data[20] -pin dp_instr_mem data[20] -pin dp_regfile rs2_addr[0] -pin dp_sign_extend din[20]
load net instruction[21] -attr @rip data[21] -pin dp_instr_mem data[21] -pin dp_regfile rs2_addr[1] -pin dp_sign_extend din[21]
load net instruction[22] -attr @rip data[22] -pin dp_instr_mem data[22] -pin dp_regfile rs2_addr[2] -pin dp_sign_extend din[22]
load net instruction[23] -attr @rip data[23] -pin dp_instr_mem data[23] -pin dp_regfile rs2_addr[3] -pin dp_sign_extend din[23]
load net instruction[24] -attr @rip data[24] -pin dp_instr_mem data[24] -pin dp_regfile rs2_addr[4] -pin dp_sign_extend din[24]
load net instruction[25] -attr @rip data[25] -pin dp_instr_mem data[25] -pin dp_sign_extend din[25]
load net instruction[26] -attr @rip data[26] -pin dp_instr_mem data[26] -pin dp_sign_extend din[26]
load net instruction[27] -attr @rip data[27] -pin dp_instr_mem data[27] -pin dp_sign_extend din[27]
load net instruction[28] -attr @rip data[28] -pin dp_instr_mem data[28] -pin dp_sign_extend din[28]
load net instruction[29] -attr @rip data[29] -pin dp_instr_mem data[29] -pin dp_sign_extend din[29]
load net instruction[31] -attr @rip data[31] -pin dp_instr_mem data[31] -pin dp_sign_extend din[31]
load net instruction[7] -attr @rip data[7] -pin dp_instr_mem data[7] -pin dp_regfile rd_addr[0] -pin dp_sign_extend din[7]
load net instruction[8] -attr @rip data[8] -pin dp_instr_mem data[8] -pin dp_regfile rd_addr[1] -pin dp_sign_extend din[8]
load net instruction[9] -attr @rip data[9] -pin dp_instr_mem data[9] -pin dp_regfile rd_addr[2] -pin dp_sign_extend din[9]
load net opcode[0] -attr @rip data[0] -pin dp_instr_mem data[0] -port opcode[0]
load net opcode[1] -attr @rip data[1] -pin dp_instr_mem data[1] -port opcode[1]
load net opcode[2] -attr @rip data[2] -pin dp_instr_mem data[2] -port opcode[2]
load net opcode[3] -attr @rip data[3] -pin dp_instr_mem data[3] -port opcode[3]
load net opcode[4] -attr @rip data[4] -pin dp_instr_mem data[4] -port opcode[4]
load net opcode[5] -attr @rip data[5] -pin dp_instr_mem data[5] -port opcode[5]
load net opcode[6] -attr @rip data[6] -pin dp_instr_mem data[6] -port opcode[6]
load net out_data[0] -attr @rip buffer_output[0] -pin dp_tri_state_buffer buffer_output[0] -port out_data[0]
load net out_data[10] -attr @rip buffer_output[10] -pin dp_tri_state_buffer buffer_output[10] -port out_data[10]
load net out_data[11] -attr @rip buffer_output[11] -pin dp_tri_state_buffer buffer_output[11] -port out_data[11]
load net out_data[12] -attr @rip buffer_output[12] -pin dp_tri_state_buffer buffer_output[12] -port out_data[12]
load net out_data[13] -attr @rip buffer_output[13] -pin dp_tri_state_buffer buffer_output[13] -port out_data[13]
load net out_data[14] -attr @rip buffer_output[14] -pin dp_tri_state_buffer buffer_output[14] -port out_data[14]
load net out_data[15] -attr @rip buffer_output[15] -pin dp_tri_state_buffer buffer_output[15] -port out_data[15]
load net out_data[16] -attr @rip buffer_output[16] -pin dp_tri_state_buffer buffer_output[16] -port out_data[16]
load net out_data[17] -attr @rip buffer_output[17] -pin dp_tri_state_buffer buffer_output[17] -port out_data[17]
load net out_data[18] -attr @rip buffer_output[18] -pin dp_tri_state_buffer buffer_output[18] -port out_data[18]
load net out_data[19] -attr @rip buffer_output[19] -pin dp_tri_state_buffer buffer_output[19] -port out_data[19]
load net out_data[1] -attr @rip buffer_output[1] -pin dp_tri_state_buffer buffer_output[1] -port out_data[1]
load net out_data[20] -attr @rip buffer_output[20] -pin dp_tri_state_buffer buffer_output[20] -port out_data[20]
load net out_data[21] -attr @rip buffer_output[21] -pin dp_tri_state_buffer buffer_output[21] -port out_data[21]
load net out_data[22] -attr @rip buffer_output[22] -pin dp_tri_state_buffer buffer_output[22] -port out_data[22]
load net out_data[23] -attr @rip buffer_output[23] -pin dp_tri_state_buffer buffer_output[23] -port out_data[23]
load net out_data[24] -attr @rip buffer_output[24] -pin dp_tri_state_buffer buffer_output[24] -port out_data[24]
load net out_data[25] -attr @rip buffer_output[25] -pin dp_tri_state_buffer buffer_output[25] -port out_data[25]
load net out_data[26] -attr @rip buffer_output[26] -pin dp_tri_state_buffer buffer_output[26] -port out_data[26]
load net out_data[27] -attr @rip buffer_output[27] -pin dp_tri_state_buffer buffer_output[27] -port out_data[27]
load net out_data[28] -attr @rip buffer_output[28] -pin dp_tri_state_buffer buffer_output[28] -port out_data[28]
load net out_data[29] -attr @rip buffer_output[29] -pin dp_tri_state_buffer buffer_output[29] -port out_data[29]
load net out_data[2] -attr @rip buffer_output[2] -pin dp_tri_state_buffer buffer_output[2] -port out_data[2]
load net out_data[30] -attr @rip buffer_output[30] -pin dp_tri_state_buffer buffer_output[30] -port out_data[30]
load net out_data[31] -attr @rip buffer_output[31] -pin dp_tri_state_buffer buffer_output[31] -port out_data[31]
load net out_data[3] -attr @rip buffer_output[3] -pin dp_tri_state_buffer buffer_output[3] -port out_data[3]
load net out_data[4] -attr @rip buffer_output[4] -pin dp_tri_state_buffer buffer_output[4] -port out_data[4]
load net out_data[5] -attr @rip buffer_output[5] -pin dp_tri_state_buffer buffer_output[5] -port out_data[5]
load net out_data[6] -attr @rip buffer_output[6] -pin dp_tri_state_buffer buffer_output[6] -port out_data[6]
load net out_data[7] -attr @rip buffer_output[7] -pin dp_tri_state_buffer buffer_output[7] -port out_data[7]
load net out_data[8] -attr @rip buffer_output[8] -pin dp_tri_state_buffer buffer_output[8] -port out_data[8]
load net out_data[9] -attr @rip buffer_output[9] -pin dp_tri_state_buffer buffer_output[9] -port out_data[9]
load net output_buffer_ctl -pin dp_tri_state_buffer output_en -port output_buffer_ctl
netloc output_buffer_ctl 1 0 4 NJ 790 NJ 790 NJ 790 NJ
load net pc[0] -attr @rip pc_out[0] -pin dp_instr_mem address[0] -pin dp_pc pc_out[0] -pin dp_pc_adder op_a[0]
load net pc[10] -attr @rip pc_out[10] -pin dp_instr_mem address[10] -pin dp_pc pc_out[10] -pin dp_pc_adder op_a[10]
load net pc[11] -attr @rip pc_out[11] -pin dp_instr_mem address[11] -pin dp_pc pc_out[11] -pin dp_pc_adder op_a[11]
load net pc[12] -attr @rip pc_out[12] -pin dp_instr_mem address[12] -pin dp_pc pc_out[12] -pin dp_pc_adder op_a[12]
load net pc[13] -attr @rip pc_out[13] -pin dp_instr_mem address[13] -pin dp_pc pc_out[13] -pin dp_pc_adder op_a[13]
load net pc[14] -attr @rip pc_out[14] -pin dp_instr_mem address[14] -pin dp_pc pc_out[14] -pin dp_pc_adder op_a[14]
load net pc[15] -attr @rip pc_out[15] -pin dp_instr_mem address[15] -pin dp_pc pc_out[15] -pin dp_pc_adder op_a[15]
load net pc[16] -attr @rip pc_out[16] -pin dp_instr_mem address[16] -pin dp_pc pc_out[16] -pin dp_pc_adder op_a[16]
load net pc[17] -attr @rip pc_out[17] -pin dp_instr_mem address[17] -pin dp_pc pc_out[17] -pin dp_pc_adder op_a[17]
load net pc[18] -attr @rip pc_out[18] -pin dp_instr_mem address[18] -pin dp_pc pc_out[18] -pin dp_pc_adder op_a[18]
load net pc[19] -attr @rip pc_out[19] -pin dp_instr_mem address[19] -pin dp_pc pc_out[19] -pin dp_pc_adder op_a[19]
load net pc[1] -attr @rip pc_out[1] -pin dp_instr_mem address[1] -pin dp_pc pc_out[1] -pin dp_pc_adder op_a[1]
load net pc[20] -attr @rip pc_out[20] -pin dp_instr_mem address[20] -pin dp_pc pc_out[20] -pin dp_pc_adder op_a[20]
load net pc[21] -attr @rip pc_out[21] -pin dp_instr_mem address[21] -pin dp_pc pc_out[21] -pin dp_pc_adder op_a[21]
load net pc[22] -attr @rip pc_out[22] -pin dp_instr_mem address[22] -pin dp_pc pc_out[22] -pin dp_pc_adder op_a[22]
load net pc[23] -attr @rip pc_out[23] -pin dp_instr_mem address[23] -pin dp_pc pc_out[23] -pin dp_pc_adder op_a[23]
load net pc[24] -attr @rip pc_out[24] -pin dp_instr_mem address[24] -pin dp_pc pc_out[24] -pin dp_pc_adder op_a[24]
load net pc[25] -attr @rip pc_out[25] -pin dp_instr_mem address[25] -pin dp_pc pc_out[25] -pin dp_pc_adder op_a[25]
load net pc[26] -attr @rip pc_out[26] -pin dp_instr_mem address[26] -pin dp_pc pc_out[26] -pin dp_pc_adder op_a[26]
load net pc[27] -attr @rip pc_out[27] -pin dp_instr_mem address[27] -pin dp_pc pc_out[27] -pin dp_pc_adder op_a[27]
load net pc[28] -attr @rip pc_out[28] -pin dp_instr_mem address[28] -pin dp_pc pc_out[28] -pin dp_pc_adder op_a[28]
load net pc[29] -attr @rip pc_out[29] -pin dp_instr_mem address[29] -pin dp_pc pc_out[29] -pin dp_pc_adder op_a[29]
load net pc[2] -attr @rip pc_out[2] -pin dp_instr_mem address[2] -pin dp_pc pc_out[2] -pin dp_pc_adder op_a[2]
load net pc[30] -attr @rip pc_out[30] -pin dp_instr_mem address[30] -pin dp_pc pc_out[30] -pin dp_pc_adder op_a[30]
load net pc[31] -attr @rip pc_out[31] -pin dp_instr_mem address[31] -pin dp_pc pc_out[31] -pin dp_pc_adder op_a[31]
load net pc[3] -attr @rip pc_out[3] -pin dp_instr_mem address[3] -pin dp_pc pc_out[3] -pin dp_pc_adder op_a[3]
load net pc[4] -attr @rip pc_out[4] -pin dp_instr_mem address[4] -pin dp_pc pc_out[4] -pin dp_pc_adder op_a[4]
load net pc[5] -attr @rip pc_out[5] -pin dp_instr_mem address[5] -pin dp_pc pc_out[5] -pin dp_pc_adder op_a[5]
load net pc[6] -attr @rip pc_out[6] -pin dp_instr_mem address[6] -pin dp_pc pc_out[6] -pin dp_pc_adder op_a[6]
load net pc[7] -attr @rip pc_out[7] -pin dp_instr_mem address[7] -pin dp_pc pc_out[7] -pin dp_pc_adder op_a[7]
load net pc[8] -attr @rip pc_out[8] -pin dp_instr_mem address[8] -pin dp_pc pc_out[8] -pin dp_pc_adder op_a[8]
load net pc[9] -attr @rip pc_out[9] -pin dp_instr_mem address[9] -pin dp_pc pc_out[9] -pin dp_pc_adder op_a[9]
load net pc_next[0] -attr @rip sum[0] -pin dp_pc pc_next[0] -pin dp_pc_adder sum[0]
load net pc_next[10] -attr @rip sum[10] -pin dp_pc pc_next[10] -pin dp_pc_adder sum[10]
load net pc_next[11] -attr @rip sum[11] -pin dp_pc pc_next[11] -pin dp_pc_adder sum[11]
load net pc_next[12] -attr @rip sum[12] -pin dp_pc pc_next[12] -pin dp_pc_adder sum[12]
load net pc_next[13] -attr @rip sum[13] -pin dp_pc pc_next[13] -pin dp_pc_adder sum[13]
load net pc_next[14] -attr @rip sum[14] -pin dp_pc pc_next[14] -pin dp_pc_adder sum[14]
load net pc_next[15] -attr @rip sum[15] -pin dp_pc pc_next[15] -pin dp_pc_adder sum[15]
load net pc_next[16] -attr @rip sum[16] -pin dp_pc pc_next[16] -pin dp_pc_adder sum[16]
load net pc_next[17] -attr @rip sum[17] -pin dp_pc pc_next[17] -pin dp_pc_adder sum[17]
load net pc_next[18] -attr @rip sum[18] -pin dp_pc pc_next[18] -pin dp_pc_adder sum[18]
load net pc_next[19] -attr @rip sum[19] -pin dp_pc pc_next[19] -pin dp_pc_adder sum[19]
load net pc_next[1] -attr @rip sum[1] -pin dp_pc pc_next[1] -pin dp_pc_adder sum[1]
load net pc_next[20] -attr @rip sum[20] -pin dp_pc pc_next[20] -pin dp_pc_adder sum[20]
load net pc_next[21] -attr @rip sum[21] -pin dp_pc pc_next[21] -pin dp_pc_adder sum[21]
load net pc_next[22] -attr @rip sum[22] -pin dp_pc pc_next[22] -pin dp_pc_adder sum[22]
load net pc_next[23] -attr @rip sum[23] -pin dp_pc pc_next[23] -pin dp_pc_adder sum[23]
load net pc_next[24] -attr @rip sum[24] -pin dp_pc pc_next[24] -pin dp_pc_adder sum[24]
load net pc_next[25] -attr @rip sum[25] -pin dp_pc pc_next[25] -pin dp_pc_adder sum[25]
load net pc_next[26] -attr @rip sum[26] -pin dp_pc pc_next[26] -pin dp_pc_adder sum[26]
load net pc_next[27] -attr @rip sum[27] -pin dp_pc pc_next[27] -pin dp_pc_adder sum[27]
load net pc_next[28] -attr @rip sum[28] -pin dp_pc pc_next[28] -pin dp_pc_adder sum[28]
load net pc_next[29] -attr @rip sum[29] -pin dp_pc pc_next[29] -pin dp_pc_adder sum[29]
load net pc_next[2] -attr @rip sum[2] -pin dp_pc pc_next[2] -pin dp_pc_adder sum[2]
load net pc_next[30] -attr @rip sum[30] -pin dp_pc pc_next[30] -pin dp_pc_adder sum[30]
load net pc_next[31] -attr @rip sum[31] -pin dp_pc pc_next[31] -pin dp_pc_adder sum[31]
load net pc_next[3] -attr @rip sum[3] -pin dp_pc pc_next[3] -pin dp_pc_adder sum[3]
load net pc_next[4] -attr @rip sum[4] -pin dp_pc pc_next[4] -pin dp_pc_adder sum[4]
load net pc_next[5] -attr @rip sum[5] -pin dp_pc pc_next[5] -pin dp_pc_adder sum[5]
load net pc_next[6] -attr @rip sum[6] -pin dp_pc pc_next[6] -pin dp_pc_adder sum[6]
load net pc_next[7] -attr @rip sum[7] -pin dp_pc pc_next[7] -pin dp_pc_adder sum[7]
load net pc_next[8] -attr @rip sum[8] -pin dp_pc pc_next[8] -pin dp_pc_adder sum[8]
load net pc_next[9] -attr @rip sum[9] -pin dp_pc pc_next[9] -pin dp_pc_adder sum[9]
load net rd_data[0] -attr @rip data[0] -pin dp_data_mem data[0] -pin dp_result_src in1[0]
load net rd_data[10] -attr @rip data[10] -pin dp_data_mem data[10] -pin dp_result_src in1[10]
load net rd_data[11] -attr @rip data[11] -pin dp_data_mem data[11] -pin dp_result_src in1[11]
load net rd_data[12] -attr @rip data[12] -pin dp_data_mem data[12] -pin dp_result_src in1[12]
load net rd_data[13] -attr @rip data[13] -pin dp_data_mem data[13] -pin dp_result_src in1[13]
load net rd_data[14] -attr @rip data[14] -pin dp_data_mem data[14] -pin dp_result_src in1[14]
load net rd_data[15] -attr @rip data[15] -pin dp_data_mem data[15] -pin dp_result_src in1[15]
load net rd_data[16] -attr @rip data[16] -pin dp_data_mem data[16] -pin dp_result_src in1[16]
load net rd_data[17] -attr @rip data[17] -pin dp_data_mem data[17] -pin dp_result_src in1[17]
load net rd_data[18] -attr @rip data[18] -pin dp_data_mem data[18] -pin dp_result_src in1[18]
load net rd_data[19] -attr @rip data[19] -pin dp_data_mem data[19] -pin dp_result_src in1[19]
load net rd_data[1] -attr @rip data[1] -pin dp_data_mem data[1] -pin dp_result_src in1[1]
load net rd_data[20] -attr @rip data[20] -pin dp_data_mem data[20] -pin dp_result_src in1[20]
load net rd_data[21] -attr @rip data[21] -pin dp_data_mem data[21] -pin dp_result_src in1[21]
load net rd_data[22] -attr @rip data[22] -pin dp_data_mem data[22] -pin dp_result_src in1[22]
load net rd_data[23] -attr @rip data[23] -pin dp_data_mem data[23] -pin dp_result_src in1[23]
load net rd_data[24] -attr @rip data[24] -pin dp_data_mem data[24] -pin dp_result_src in1[24]
load net rd_data[25] -attr @rip data[25] -pin dp_data_mem data[25] -pin dp_result_src in1[25]
load net rd_data[26] -attr @rip data[26] -pin dp_data_mem data[26] -pin dp_result_src in1[26]
load net rd_data[27] -attr @rip data[27] -pin dp_data_mem data[27] -pin dp_result_src in1[27]
load net rd_data[28] -attr @rip data[28] -pin dp_data_mem data[28] -pin dp_result_src in1[28]
load net rd_data[29] -attr @rip data[29] -pin dp_data_mem data[29] -pin dp_result_src in1[29]
load net rd_data[2] -attr @rip data[2] -pin dp_data_mem data[2] -pin dp_result_src in1[2]
load net rd_data[30] -attr @rip data[30] -pin dp_data_mem data[30] -pin dp_result_src in1[30]
load net rd_data[31] -attr @rip data[31] -pin dp_data_mem data[31] -pin dp_result_src in1[31]
load net rd_data[3] -attr @rip data[3] -pin dp_data_mem data[3] -pin dp_result_src in1[3]
load net rd_data[4] -attr @rip data[4] -pin dp_data_mem data[4] -pin dp_result_src in1[4]
load net rd_data[5] -attr @rip data[5] -pin dp_data_mem data[5] -pin dp_result_src in1[5]
load net rd_data[6] -attr @rip data[6] -pin dp_data_mem data[6] -pin dp_result_src in1[6]
load net rd_data[7] -attr @rip data[7] -pin dp_data_mem data[7] -pin dp_result_src in1[7]
load net rd_data[8] -attr @rip data[8] -pin dp_data_mem data[8] -pin dp_result_src in1[8]
load net rd_data[9] -attr @rip data[9] -pin dp_data_mem data[9] -pin dp_result_src in1[9]
load net reg_write_ctl -pin dp_regfile rd_we -port reg_write_ctl
netloc reg_write_ctl 1 0 1 NJ 410
load net result_mux_ctl -pin dp_result_src sel -port result_mux_ctl
netloc result_mux_ctl 1 0 3 NJ 750 NJ 750 NJ
load net result_mux_o[0] -attr @rip out_y[0] -pin dp_regfile rd_data[0] -pin dp_result_src out_y[0] -pin dp_tri_state_buffer buffer_input[0]
load net result_mux_o[10] -attr @rip out_y[10] -pin dp_regfile rd_data[10] -pin dp_result_src out_y[10] -pin dp_tri_state_buffer buffer_input[10]
load net result_mux_o[11] -attr @rip out_y[11] -pin dp_regfile rd_data[11] -pin dp_result_src out_y[11] -pin dp_tri_state_buffer buffer_input[11]
load net result_mux_o[12] -attr @rip out_y[12] -pin dp_regfile rd_data[12] -pin dp_result_src out_y[12] -pin dp_tri_state_buffer buffer_input[12]
load net result_mux_o[13] -attr @rip out_y[13] -pin dp_regfile rd_data[13] -pin dp_result_src out_y[13] -pin dp_tri_state_buffer buffer_input[13]
load net result_mux_o[14] -attr @rip out_y[14] -pin dp_regfile rd_data[14] -pin dp_result_src out_y[14] -pin dp_tri_state_buffer buffer_input[14]
load net result_mux_o[15] -attr @rip out_y[15] -pin dp_regfile rd_data[15] -pin dp_result_src out_y[15] -pin dp_tri_state_buffer buffer_input[15]
load net result_mux_o[16] -attr @rip out_y[16] -pin dp_regfile rd_data[16] -pin dp_result_src out_y[16] -pin dp_tri_state_buffer buffer_input[16]
load net result_mux_o[17] -attr @rip out_y[17] -pin dp_regfile rd_data[17] -pin dp_result_src out_y[17] -pin dp_tri_state_buffer buffer_input[17]
load net result_mux_o[18] -attr @rip out_y[18] -pin dp_regfile rd_data[18] -pin dp_result_src out_y[18] -pin dp_tri_state_buffer buffer_input[18]
load net result_mux_o[19] -attr @rip out_y[19] -pin dp_regfile rd_data[19] -pin dp_result_src out_y[19] -pin dp_tri_state_buffer buffer_input[19]
load net result_mux_o[1] -attr @rip out_y[1] -pin dp_regfile rd_data[1] -pin dp_result_src out_y[1] -pin dp_tri_state_buffer buffer_input[1]
load net result_mux_o[20] -attr @rip out_y[20] -pin dp_regfile rd_data[20] -pin dp_result_src out_y[20] -pin dp_tri_state_buffer buffer_input[20]
load net result_mux_o[21] -attr @rip out_y[21] -pin dp_regfile rd_data[21] -pin dp_result_src out_y[21] -pin dp_tri_state_buffer buffer_input[21]
load net result_mux_o[22] -attr @rip out_y[22] -pin dp_regfile rd_data[22] -pin dp_result_src out_y[22] -pin dp_tri_state_buffer buffer_input[22]
load net result_mux_o[23] -attr @rip out_y[23] -pin dp_regfile rd_data[23] -pin dp_result_src out_y[23] -pin dp_tri_state_buffer buffer_input[23]
load net result_mux_o[24] -attr @rip out_y[24] -pin dp_regfile rd_data[24] -pin dp_result_src out_y[24] -pin dp_tri_state_buffer buffer_input[24]
load net result_mux_o[25] -attr @rip out_y[25] -pin dp_regfile rd_data[25] -pin dp_result_src out_y[25] -pin dp_tri_state_buffer buffer_input[25]
load net result_mux_o[26] -attr @rip out_y[26] -pin dp_regfile rd_data[26] -pin dp_result_src out_y[26] -pin dp_tri_state_buffer buffer_input[26]
load net result_mux_o[27] -attr @rip out_y[27] -pin dp_regfile rd_data[27] -pin dp_result_src out_y[27] -pin dp_tri_state_buffer buffer_input[27]
load net result_mux_o[28] -attr @rip out_y[28] -pin dp_regfile rd_data[28] -pin dp_result_src out_y[28] -pin dp_tri_state_buffer buffer_input[28]
load net result_mux_o[29] -attr @rip out_y[29] -pin dp_regfile rd_data[29] -pin dp_result_src out_y[29] -pin dp_tri_state_buffer buffer_input[29]
load net result_mux_o[2] -attr @rip out_y[2] -pin dp_regfile rd_data[2] -pin dp_result_src out_y[2] -pin dp_tri_state_buffer buffer_input[2]
load net result_mux_o[30] -attr @rip out_y[30] -pin dp_regfile rd_data[30] -pin dp_result_src out_y[30] -pin dp_tri_state_buffer buffer_input[30]
load net result_mux_o[31] -attr @rip out_y[31] -pin dp_regfile rd_data[31] -pin dp_result_src out_y[31] -pin dp_tri_state_buffer buffer_input[31]
load net result_mux_o[3] -attr @rip out_y[3] -pin dp_regfile rd_data[3] -pin dp_result_src out_y[3] -pin dp_tri_state_buffer buffer_input[3]
load net result_mux_o[4] -attr @rip out_y[4] -pin dp_regfile rd_data[4] -pin dp_result_src out_y[4] -pin dp_tri_state_buffer buffer_input[4]
load net result_mux_o[5] -attr @rip out_y[5] -pin dp_regfile rd_data[5] -pin dp_result_src out_y[5] -pin dp_tri_state_buffer buffer_input[5]
load net result_mux_o[6] -attr @rip out_y[6] -pin dp_regfile rd_data[6] -pin dp_result_src out_y[6] -pin dp_tri_state_buffer buffer_input[6]
load net result_mux_o[7] -attr @rip out_y[7] -pin dp_regfile rd_data[7] -pin dp_result_src out_y[7] -pin dp_tri_state_buffer buffer_input[7]
load net result_mux_o[8] -attr @rip out_y[8] -pin dp_regfile rd_data[8] -pin dp_result_src out_y[8] -pin dp_tri_state_buffer buffer_input[8]
load net result_mux_o[9] -attr @rip out_y[9] -pin dp_regfile rd_data[9] -pin dp_result_src out_y[9] -pin dp_tri_state_buffer buffer_input[9]
load net rs1_data[0] -attr @rip rs1_data[0] -pin dp_alu src_a[0] -pin dp_regfile rs1_data[0]
load net rs1_data[10] -attr @rip rs1_data[10] -pin dp_alu src_a[10] -pin dp_regfile rs1_data[10]
load net rs1_data[11] -attr @rip rs1_data[11] -pin dp_alu src_a[11] -pin dp_regfile rs1_data[11]
load net rs1_data[12] -attr @rip rs1_data[12] -pin dp_alu src_a[12] -pin dp_regfile rs1_data[12]
load net rs1_data[13] -attr @rip rs1_data[13] -pin dp_alu src_a[13] -pin dp_regfile rs1_data[13]
load net rs1_data[14] -attr @rip rs1_data[14] -pin dp_alu src_a[14] -pin dp_regfile rs1_data[14]
load net rs1_data[15] -attr @rip rs1_data[15] -pin dp_alu src_a[15] -pin dp_regfile rs1_data[15]
load net rs1_data[16] -attr @rip rs1_data[16] -pin dp_alu src_a[16] -pin dp_regfile rs1_data[16]
load net rs1_data[17] -attr @rip rs1_data[17] -pin dp_alu src_a[17] -pin dp_regfile rs1_data[17]
load net rs1_data[18] -attr @rip rs1_data[18] -pin dp_alu src_a[18] -pin dp_regfile rs1_data[18]
load net rs1_data[19] -attr @rip rs1_data[19] -pin dp_alu src_a[19] -pin dp_regfile rs1_data[19]
load net rs1_data[1] -attr @rip rs1_data[1] -pin dp_alu src_a[1] -pin dp_regfile rs1_data[1]
load net rs1_data[20] -attr @rip rs1_data[20] -pin dp_alu src_a[20] -pin dp_regfile rs1_data[20]
load net rs1_data[21] -attr @rip rs1_data[21] -pin dp_alu src_a[21] -pin dp_regfile rs1_data[21]
load net rs1_data[22] -attr @rip rs1_data[22] -pin dp_alu src_a[22] -pin dp_regfile rs1_data[22]
load net rs1_data[23] -attr @rip rs1_data[23] -pin dp_alu src_a[23] -pin dp_regfile rs1_data[23]
load net rs1_data[24] -attr @rip rs1_data[24] -pin dp_alu src_a[24] -pin dp_regfile rs1_data[24]
load net rs1_data[25] -attr @rip rs1_data[25] -pin dp_alu src_a[25] -pin dp_regfile rs1_data[25]
load net rs1_data[26] -attr @rip rs1_data[26] -pin dp_alu src_a[26] -pin dp_regfile rs1_data[26]
load net rs1_data[27] -attr @rip rs1_data[27] -pin dp_alu src_a[27] -pin dp_regfile rs1_data[27]
load net rs1_data[28] -attr @rip rs1_data[28] -pin dp_alu src_a[28] -pin dp_regfile rs1_data[28]
load net rs1_data[29] -attr @rip rs1_data[29] -pin dp_alu src_a[29] -pin dp_regfile rs1_data[29]
load net rs1_data[2] -attr @rip rs1_data[2] -pin dp_alu src_a[2] -pin dp_regfile rs1_data[2]
load net rs1_data[30] -attr @rip rs1_data[30] -pin dp_alu src_a[30] -pin dp_regfile rs1_data[30]
load net rs1_data[31] -attr @rip rs1_data[31] -pin dp_alu src_a[31] -pin dp_regfile rs1_data[31]
load net rs1_data[3] -attr @rip rs1_data[3] -pin dp_alu src_a[3] -pin dp_regfile rs1_data[3]
load net rs1_data[4] -attr @rip rs1_data[4] -pin dp_alu src_a[4] -pin dp_regfile rs1_data[4]
load net rs1_data[5] -attr @rip rs1_data[5] -pin dp_alu src_a[5] -pin dp_regfile rs1_data[5]
load net rs1_data[6] -attr @rip rs1_data[6] -pin dp_alu src_a[6] -pin dp_regfile rs1_data[6]
load net rs1_data[7] -attr @rip rs1_data[7] -pin dp_alu src_a[7] -pin dp_regfile rs1_data[7]
load net rs1_data[8] -attr @rip rs1_data[8] -pin dp_alu src_a[8] -pin dp_regfile rs1_data[8]
load net rs1_data[9] -attr @rip rs1_data[9] -pin dp_alu src_a[9] -pin dp_regfile rs1_data[9]
load net rs2_data[0] -attr @rip rs2_data[0] -pin dp_alu_src in0[0] -pin dp_data_mem write_data[0] -pin dp_regfile rs2_data[0]
load net rs2_data[10] -attr @rip rs2_data[10] -pin dp_alu_src in0[10] -pin dp_data_mem write_data[10] -pin dp_regfile rs2_data[10]
load net rs2_data[11] -attr @rip rs2_data[11] -pin dp_alu_src in0[11] -pin dp_data_mem write_data[11] -pin dp_regfile rs2_data[11]
load net rs2_data[12] -attr @rip rs2_data[12] -pin dp_alu_src in0[12] -pin dp_data_mem write_data[12] -pin dp_regfile rs2_data[12]
load net rs2_data[13] -attr @rip rs2_data[13] -pin dp_alu_src in0[13] -pin dp_data_mem write_data[13] -pin dp_regfile rs2_data[13]
load net rs2_data[14] -attr @rip rs2_data[14] -pin dp_alu_src in0[14] -pin dp_data_mem write_data[14] -pin dp_regfile rs2_data[14]
load net rs2_data[15] -attr @rip rs2_data[15] -pin dp_alu_src in0[15] -pin dp_data_mem write_data[15] -pin dp_regfile rs2_data[15]
load net rs2_data[16] -attr @rip rs2_data[16] -pin dp_alu_src in0[16] -pin dp_data_mem write_data[16] -pin dp_regfile rs2_data[16]
load net rs2_data[17] -attr @rip rs2_data[17] -pin dp_alu_src in0[17] -pin dp_data_mem write_data[17] -pin dp_regfile rs2_data[17]
load net rs2_data[18] -attr @rip rs2_data[18] -pin dp_alu_src in0[18] -pin dp_data_mem write_data[18] -pin dp_regfile rs2_data[18]
load net rs2_data[19] -attr @rip rs2_data[19] -pin dp_alu_src in0[19] -pin dp_data_mem write_data[19] -pin dp_regfile rs2_data[19]
load net rs2_data[1] -attr @rip rs2_data[1] -pin dp_alu_src in0[1] -pin dp_data_mem write_data[1] -pin dp_regfile rs2_data[1]
load net rs2_data[20] -attr @rip rs2_data[20] -pin dp_alu_src in0[20] -pin dp_data_mem write_data[20] -pin dp_regfile rs2_data[20]
load net rs2_data[21] -attr @rip rs2_data[21] -pin dp_alu_src in0[21] -pin dp_data_mem write_data[21] -pin dp_regfile rs2_data[21]
load net rs2_data[22] -attr @rip rs2_data[22] -pin dp_alu_src in0[22] -pin dp_data_mem write_data[22] -pin dp_regfile rs2_data[22]
load net rs2_data[23] -attr @rip rs2_data[23] -pin dp_alu_src in0[23] -pin dp_data_mem write_data[23] -pin dp_regfile rs2_data[23]
load net rs2_data[24] -attr @rip rs2_data[24] -pin dp_alu_src in0[24] -pin dp_data_mem write_data[24] -pin dp_regfile rs2_data[24]
load net rs2_data[25] -attr @rip rs2_data[25] -pin dp_alu_src in0[25] -pin dp_data_mem write_data[25] -pin dp_regfile rs2_data[25]
load net rs2_data[26] -attr @rip rs2_data[26] -pin dp_alu_src in0[26] -pin dp_data_mem write_data[26] -pin dp_regfile rs2_data[26]
load net rs2_data[27] -attr @rip rs2_data[27] -pin dp_alu_src in0[27] -pin dp_data_mem write_data[27] -pin dp_regfile rs2_data[27]
load net rs2_data[28] -attr @rip rs2_data[28] -pin dp_alu_src in0[28] -pin dp_data_mem write_data[28] -pin dp_regfile rs2_data[28]
load net rs2_data[29] -attr @rip rs2_data[29] -pin dp_alu_src in0[29] -pin dp_data_mem write_data[29] -pin dp_regfile rs2_data[29]
load net rs2_data[2] -attr @rip rs2_data[2] -pin dp_alu_src in0[2] -pin dp_data_mem write_data[2] -pin dp_regfile rs2_data[2]
load net rs2_data[30] -attr @rip rs2_data[30] -pin dp_alu_src in0[30] -pin dp_data_mem write_data[30] -pin dp_regfile rs2_data[30]
load net rs2_data[31] -attr @rip rs2_data[31] -pin dp_alu_src in0[31] -pin dp_data_mem write_data[31] -pin dp_regfile rs2_data[31]
load net rs2_data[3] -attr @rip rs2_data[3] -pin dp_alu_src in0[3] -pin dp_data_mem write_data[3] -pin dp_regfile rs2_data[3]
load net rs2_data[4] -attr @rip rs2_data[4] -pin dp_alu_src in0[4] -pin dp_data_mem write_data[4] -pin dp_regfile rs2_data[4]
load net rs2_data[5] -attr @rip rs2_data[5] -pin dp_alu_src in0[5] -pin dp_data_mem write_data[5] -pin dp_regfile rs2_data[5]
load net rs2_data[6] -attr @rip rs2_data[6] -pin dp_alu_src in0[6] -pin dp_data_mem write_data[6] -pin dp_regfile rs2_data[6]
load net rs2_data[7] -attr @rip rs2_data[7] -pin dp_alu_src in0[7] -pin dp_data_mem write_data[7] -pin dp_regfile rs2_data[7]
load net rs2_data[8] -attr @rip rs2_data[8] -pin dp_alu_src in0[8] -pin dp_data_mem write_data[8] -pin dp_regfile rs2_data[8]
load net rs2_data[9] -attr @rip rs2_data[9] -pin dp_alu_src in0[9] -pin dp_data_mem write_data[9] -pin dp_regfile rs2_data[9]
load net sign_extend_ctl[0] -attr @rip sign_extend_ctl[0] -pin dp_sign_extend ctrl[0] -port sign_extend_ctl[0]
load net sign_extend_ctl[1] -attr @rip sign_extend_ctl[1] -pin dp_sign_extend ctrl[1] -port sign_extend_ctl[1]
load net sign_extend_ctl[2] -attr @rip sign_extend_ctl[2] -pin dp_sign_extend ctrl[2] -port sign_extend_ctl[2]
load net zero_flag -pin dp_alu zero_flag -port zero_flag
netloc zero_flag 1 4 1 NJ 390
load netBundle @alu_ctl 3 alu_ctl[2] alu_ctl[1] alu_ctl[0] -autobundled
netbloc @alu_ctl 1 0 4 NJ 290 340J 330 NJ 330 1010J
load netBundle @sign_extend_ctl 3 sign_extend_ctl[2] sign_extend_ctl[1] sign_extend_ctl[0] -autobundled
netbloc @sign_extend_ctl 1 0 2 NJ 250 NJ
load netBundle @funct3 3 funct3[2] funct3[1] funct3[0] -autobundled
netbloc @funct3 1 1 4 400 310 NJ 310 NJ 310 1340
load netBundle @opcode 7 opcode[6] opcode[5] opcode[4] opcode[3] opcode[2] opcode[1] opcode[0] -autobundled
netbloc @opcode 1 4 1 1380J 150
load netBundle @out_data 32 out_data[31] out_data[30] out_data[29] out_data[28] out_data[27] out_data[26] out_data[25] out_data[24] out_data[23] out_data[22] out_data[21] out_data[20] out_data[19] out_data[18] out_data[17] out_data[16] out_data[15] out_data[14] out_data[13] out_data[12] out_data[11] out_data[10] out_data[9] out_data[8] out_data[7] out_data[6] out_data[5] out_data[4] out_data[3] out_data[2] out_data[1] out_data[0] -autobundled
netbloc @out_data 1 4 1 NJ 770
load netBundle @alu_result 32 alu_result[31] alu_result[30] alu_result[29] alu_result[28] alu_result[27] alu_result[26] alu_result[25] alu_result[24] alu_result[23] alu_result[22] alu_result[21] alu_result[20] alu_result[19] alu_result[18] alu_result[17] alu_result[16] alu_result[15] alu_result[14] alu_result[13] alu_result[12] alu_result[11] alu_result[10] alu_result[9] alu_result[8] alu_result[7] alu_result[6] alu_result[5] alu_result[4] alu_result[3] alu_result[2] alu_result[1] alu_result[0] -autobundled
netbloc @alu_result 1 1 4 400 670 740 530 NJ 530 1340
load netBundle @alu_mux_o 32 alu_mux_o[31] alu_mux_o[30] alu_mux_o[29] alu_mux_o[28] alu_mux_o[27] alu_mux_o[26] alu_mux_o[25] alu_mux_o[24] alu_mux_o[23] alu_mux_o[22] alu_mux_o[21] alu_mux_o[20] alu_mux_o[19] alu_mux_o[18] alu_mux_o[17] alu_mux_o[16] alu_mux_o[15] alu_mux_o[14] alu_mux_o[13] alu_mux_o[12] alu_mux_o[11] alu_mux_o[10] alu_mux_o[9] alu_mux_o[8] alu_mux_o[7] alu_mux_o[6] alu_mux_o[5] alu_mux_o[4] alu_mux_o[3] alu_mux_o[2] alu_mux_o[1] alu_mux_o[0] -autobundled
netbloc @alu_mux_o 1 3 1 1010 410n
load netBundle @rd_data 32 rd_data[31] rd_data[30] rd_data[29] rd_data[28] rd_data[27] rd_data[26] rd_data[25] rd_data[24] rd_data[23] rd_data[22] rd_data[21] rd_data[20] rd_data[19] rd_data[18] rd_data[17] rd_data[16] rd_data[15] rd_data[14] rd_data[13] rd_data[12] rd_data[11] rd_data[10] rd_data[9] rd_data[8] rd_data[7] rd_data[6] rd_data[5] rd_data[4] rd_data[3] rd_data[2] rd_data[1] rd_data[0] -autobundled
netbloc @rd_data 1 2 1 720 570n
load netBundle @instruction,bit 22 instruction[31] bit30 instruction[29] instruction[28] instruction[27] instruction[26] instruction[25] instruction[24] instruction[23] instruction[22] instruction[21] instruction[20] instruction[19] instruction[18] instruction[17] instruction[16] instruction[15] instruction[11] instruction[10] instruction[9] instruction[8] instruction[7] -autobundled
netbloc @instruction,bit 1 0 5 60 270 340 190 NJ 190 NJ 190 1360
load netBundle @pc 32 pc[31] pc[30] pc[29] pc[28] pc[27] pc[26] pc[25] pc[24] pc[23] pc[22] pc[21] pc[20] pc[19] pc[18] pc[17] pc[16] pc[15] pc[14] pc[13] pc[12] pc[11] pc[10] pc[9] pc[8] pc[7] pc[6] pc[5] pc[4] pc[3] pc[2] pc[1] pc[0] -autobundled
netbloc @pc 1 1 3 380 170 NJ 170 1010
load netBundle @pc_next 32 pc_next[31] pc_next[30] pc_next[29] pc_next[28] pc_next[27] pc_next[26] pc_next[25] pc_next[24] pc_next[23] pc_next[22] pc_next[21] pc_next[20] pc_next[19] pc_next[18] pc_next[17] pc_next[16] pc_next[15] pc_next[14] pc_next[13] pc_next[12] pc_next[11] pc_next[10] pc_next[9] pc_next[8] pc_next[7] pc_next[6] pc_next[5] pc_next[4] pc_next[3] pc_next[2] pc_next[1] pc_next[0] -autobundled
netbloc @pc_next 1 2 1 NJ 90
load netBundle @rs1_data 32 rs1_data[31] rs1_data[30] rs1_data[29] rs1_data[28] rs1_data[27] rs1_data[26] rs1_data[25] rs1_data[24] rs1_data[23] rs1_data[22] rs1_data[21] rs1_data[20] rs1_data[19] rs1_data[18] rs1_data[17] rs1_data[16] rs1_data[15] rs1_data[14] rs1_data[13] rs1_data[12] rs1_data[11] rs1_data[10] rs1_data[9] rs1_data[8] rs1_data[7] rs1_data[6] rs1_data[5] rs1_data[4] rs1_data[3] rs1_data[2] rs1_data[1] rs1_data[0] -autobundled
netbloc @rs1_data 1 1 3 NJ 390 NJ 390 N
load netBundle @rs2_data 32 rs2_data[31] rs2_data[30] rs2_data[29] rs2_data[28] rs2_data[27] rs2_data[26] rs2_data[25] rs2_data[24] rs2_data[23] rs2_data[22] rs2_data[21] rs2_data[20] rs2_data[19] rs2_data[18] rs2_data[17] rs2_data[16] rs2_data[15] rs2_data[14] rs2_data[13] rs2_data[12] rs2_data[11] rs2_data[10] rs2_data[9] rs2_data[8] rs2_data[7] rs2_data[6] rs2_data[5] rs2_data[4] rs2_data[3] rs2_data[2] rs2_data[1] rs2_data[0] -autobundled
netbloc @rs2_data 1 1 2 340 450 N
load netBundle @result_mux_o 32 result_mux_o[31] result_mux_o[30] result_mux_o[29] result_mux_o[28] result_mux_o[27] result_mux_o[26] result_mux_o[25] result_mux_o[24] result_mux_o[23] result_mux_o[22] result_mux_o[21] result_mux_o[20] result_mux_o[19] result_mux_o[18] result_mux_o[17] result_mux_o[16] result_mux_o[15] result_mux_o[14] result_mux_o[13] result_mux_o[12] result_mux_o[11] result_mux_o[10] result_mux_o[9] result_mux_o[8] result_mux_o[7] result_mux_o[6] result_mux_o[5] result_mux_o[4] result_mux_o[3] result_mux_o[2] result_mux_o[1] result_mux_o[0] -autobundled
netbloc @result_mux_o 1 0 4 40 650 NJ 650 NJ 650 1010
load netBundle @imm_ext 32 imm_ext[31] imm_ext[30] imm_ext[29] imm_ext[28] imm_ext[27] imm_ext[26] imm_ext[25] imm_ext[24] imm_ext[23] imm_ext[22] imm_ext[21] imm_ext[20] imm_ext[19] imm_ext[18] imm_ext[17] imm_ext[16] imm_ext[15] imm_ext[14] imm_ext[13] imm_ext[12] imm_ext[11] imm_ext[10] imm_ext[9] imm_ext[8] imm_ext[7] imm_ext[6] imm_ext[5] imm_ext[4] imm_ext[3] imm_ext[2] imm_ext[1] imm_ext[0] -autobundled
netbloc @imm_ext 1 2 1 740 250n
levelinfo -pg 1 0 170 570 850 1140 1400
pagesize -pg 1 -db -bbox -sgen -180 0 1540 830
show
fullfit
#
# initialize ictrl to current module lw_sw_datapath work:lw_sw_datapath:NOFILE
ictrl init topinfo |
