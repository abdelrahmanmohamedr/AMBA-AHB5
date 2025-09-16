vlib work
vlog -f AHB_Manager.list +cover -covercells
vsim -coverage -voptargs="+acc +cover=bcfst" work.AHB_Manager_top -classdebug -uvmcontrol=all -logfile AHB_Manager.log
add wave /AHB_Manager_top/AHB_interface/HCLK
add wave /AHB_Manager_top/AHB_interface/core_req_addr
add wave /AHB_Manager_top/AHB_interface/core_req_wdata
add wave /AHB_Manager_top/AHB_interface/HRDATA
add wave /AHB_Manager_top/AHB_interface/core_req_strb
add wave /AHB_Manager_top/AHB_interface/core_req_opcode
add wave /AHB_Manager_top/AHB_interface/core_req_burst
add wave /AHB_Manager_top/AHB_interface/core_req_size
add wave /AHB_Manager_top/AHB_interface/core_req_ready
add wave /AHB_Manager_top/AHB_interface/HREADY
add wave /AHB_Manager_top/AHB_interface/HRESP
add wave /AHB_Manager_top/AHB_interface/HRESETn
add wave /AHB_Manager_top/AHB_interface/core_rsp_addr
add wave /AHB_Manager_top/AHB_interface/core_rsp_addr_ref
add wave /AHB_Manager_top/AHB_interface/HADDR
add wave /AHB_Manager_top/AHB_interface/HADDR_ref
add wave /AHB_Manager_top/AHB_interface/core_rsp_rdata
add wave /AHB_Manager_top/AHB_interface/core_rsp_rdata_ref
add wave /AHB_Manager_top/AHB_interface/HWDATA
add wave /AHB_Manager_top/AHB_interface/HWDATA_ref
add wave /AHB_Manager_top/AHB_interface/HWSTRB
add wave /AHB_Manager_top/AHB_interface/HWSTRB_ref
add wave /AHB_Manager_top/AHB_interface/HBURST
add wave /AHB_Manager_top/AHB_interface/HBURST_ref
add wave /AHB_Manager_top/AHB_interface/HSIZE
add wave /AHB_Manager_top/AHB_interface/HSIZE_ref
add wave /AHB_Manager_top/AHB_interface/HTRANS
add wave /AHB_Manager_top/AHB_interface/HTRANS_ref
add wave /AHB_Manager_top/AHB_interface/core_rsp_status
add wave /AHB_Manager_top/AHB_interface/core_rsp_status_ref
add wave /AHB_Manager_top/AHB_interface/core_rsp_ready
add wave /AHB_Manager_top/AHB_interface/core_rsp_ready_ref
add wave /AHB_Manager_top/AHB_interface/HREADYOUT1
add wave /AHB_Manager_top/AHB_interface/HREADYOUT1_ref
add wave /AHB_Manager_top/AHB_interface/HWRITE
add wave /AHB_Manager_top/AHB_interface/HWRITE_ref
run -all
coverage save AHB_Manager.ucdb -onexit