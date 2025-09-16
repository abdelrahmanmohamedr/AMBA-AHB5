vlib work
vlog -f AHB_Full.list +cover -covercells
vsim -coverage -voptargs=+acc work.AHB_FULL_top -classdebug -uvmcontrol=all -cover -logfile AHB_Full_Wrapper.log
add wave /AHB_FULL_top/AHB_interface/core_req_addr
add wave /AHB_FULL_top/AHB_interface/core_req_wdata
add wave /AHB_FULL_top/AHB_interface/HRDATA
add wave /AHB_FULL_top/AHB_interface/core_req_strb
add wave /AHB_FULL_top/AHB_interface/core_req_opcode
add wave /AHB_FULL_top/AHB_interface/core_req_burst
add wave /AHB_FULL_top/AHB_interface/core_req_size
add wave /AHB_FULL_top/AHB_interface/core_req_ready
add wave /AHB_FULL_top/AHB_interface/slave_req_rdata0
add wave /AHB_FULL_top/AHB_interface/slave_req_rdata1
add wave /AHB_FULL_top/AHB_interface/slave_req_ready0
add wave /AHB_FULL_top/AHB_interface/slave_req_ready1
add wave /AHB_FULL_top/AHB_interface/core_rsp_addr
add wave /AHB_FULL_top/AHB_interface/core_rsp_addr_ref
add wave /AHB_FULL_top/AHB_interface/core_rsp_rdata
add wave /AHB_FULL_top/AHB_interface/core_rsp_rdata_ref
add wave /AHB_FULL_top/AHB_interface/core_rsp_status
add wave /AHB_FULL_top/AHB_interface/core_rsp_status_ref
add wave /AHB_FULL_top/AHB_interface/core_rsp_ready
add wave /AHB_FULL_top/AHB_interface/core_rsp_ready_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_addr0
add wave /AHB_FULL_top/AHB_interface/slave_rsp_addr0_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_wdata0
add wave /AHB_FULL_top/AHB_interface/slave_rsp_wdata0_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_strb0
add wave /AHB_FULL_top/AHB_interface/slave_rsp_strb0_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_operation0
add wave /AHB_FULL_top/AHB_interface/slave_rsp_operation0_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_addr1
add wave /AHB_FULL_top/AHB_interface/slave_rsp_addr1_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_wdata1
add wave /AHB_FULL_top/AHB_interface/slave_rsp_wdata1_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_strb1
add wave /AHB_FULL_top/AHB_interface/slave_rsp_strb1_ref
add wave /AHB_FULL_top/AHB_interface/slave_rsp_operation1
add wave /AHB_FULL_top/AHB_interface/slave_rsp_operation1_ref
run -all
coverage save AHB_FULL_top.ucdb -onexit