vlib work
vlog -f AHB_Slave_Interconnect.list +cover -covercells
vsim -coverage -voptargs=+acc work.AHB_Slave_Interconnect_top -classdebug -uvmcontrol=all -cover -logfile AHB_Slave_Interconnect.log
add wave /AHB_Slave_Interconnect_top/AHB_interface/HADDR
add wave /AHB_Slave_Interconnect_top/AHB_interface/HWDATA
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_req_rdata0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_req_rdata1
add wave /AHB_Slave_Interconnect_top/AHB_interface/HWSTRB
add wave /AHB_Slave_Interconnect_top/AHB_interface/HBURST
add wave /AHB_Slave_Interconnect_top/AHB_interface/HSIZE
add wave /AHB_Slave_Interconnect_top/AHB_interface/HTRANS
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_req_ready0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_req_ready1
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESETn
add wave /AHB_Slave_Interconnect_top/AHB_interface/HWRITE
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA0
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA1
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_wdata0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_wdata0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_wdata1
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_wdata1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_addr0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_req_ready0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_addr0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_addr1
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_addr1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_strb0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_strb0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_strb1
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_strb1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HREADY
add wave /AHB_Slave_Interconnect_top/AHB_interface/HREADY_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HREADYOUT0
add wave /AHB_Slave_Interconnect_top/AHB_interface/HREADYOUT0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HREADYOUT1
add wave /AHB_Slave_Interconnect_top/AHB_interface/HREADYOUT1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESP
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESP_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESP0
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESP0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESP1
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRESP1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HRDATA0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HSEL0
add wave /AHB_Slave_Interconnect_top/AHB_interface/HSEL0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/HSEL1
add wave /AHB_Slave_Interconnect_top/AHB_interface/HSEL1_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_operation0
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_operation0_ref
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_operation1
add wave /AHB_Slave_Interconnect_top/AHB_interface/slave_rsp_operation1_ref
run -all
coverage save AHB_Slave_Interconnect_top.ucdb -onexit

