////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_WRAPPER
////////////////////////////////////////////////////////////////////////////////

module AHB_Slave_Interconnect_wrapper (AHB_interface AHB_Slave_Interconnect_wrapper_interface);

    AHB_Slave AHB_Slave0 (
        .HWDATA(AHB_Slave_Interconnect_wrapper_interface.HWDATA),
        .slave_req_rdata(AHB_Slave_Interconnect_wrapper_interface.slave_req_rdata0),
        .slave_req_ready(AHB_Slave_Interconnect_wrapper_interface.slave_req_ready0),
        .HWSTRB(AHB_Slave_Interconnect_wrapper_interface.HWSTRB),
        .HADDR(AHB_Slave_Interconnect_wrapper_interface.HADDR),
        .HBURST(AHB_Slave_Interconnect_wrapper_interface.HBURST),
        .HSIZE(AHB_Slave_Interconnect_wrapper_interface.HSIZE),
        .HTRANS(AHB_Slave_Interconnect_wrapper_interface.HTRANS),
        .HWRITE(AHB_Slave_Interconnect_wrapper_interface.HWRITE),
        .HSELx(AHB_Slave_Interconnect_wrapper_interface.HSEL0),
        .HREADY(AHB_Slave_Interconnect_wrapper_interface.HREADY),
        .HCLK(AHB_Slave_Interconnect_wrapper_interface.HCLK),
        .HRESETn(AHB_Slave_Interconnect_wrapper_interface.HRESETn),
        .HRDATA(AHB_Slave_Interconnect_wrapper_interface.HRDATA0),
        .HREADYOUT(AHB_Slave_Interconnect_wrapper_interface.HREADYOUT0),
        .HRESP(AHB_Slave_Interconnect_wrapper_interface.HRESP0),
        .slave_rsp_addr(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_addr0),
        .slave_rsp_wdata(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_wdata0),
        .slave_rsp_strb(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_strb0),
        .slave_rsp_operation(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_operation0),
        .slave_rsp_enable(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_enable0)
        );

    AHB_Slave AHB_Slave1 (
        .HWDATA(AHB_Slave_Interconnect_wrapper_interface.HWDATA),
        .slave_req_rdata(AHB_Slave_Interconnect_wrapper_interface.slave_req_rdata1),
        .slave_req_ready(AHB_Slave_Interconnect_wrapper_interface.slave_req_ready1),
        .HWSTRB(AHB_Slave_Interconnect_wrapper_interface.HWSTRB),
        .HADDR(AHB_Slave_Interconnect_wrapper_interface.HADDR),
        .HBURST(AHB_Slave_Interconnect_wrapper_interface.HBURST),
        .HSIZE(AHB_Slave_Interconnect_wrapper_interface.HSIZE),
        .HTRANS(AHB_Slave_Interconnect_wrapper_interface.HTRANS),
        .HWRITE(AHB_Slave_Interconnect_wrapper_interface.HWRITE),
        .HSELx(AHB_Slave_Interconnect_wrapper_interface.HSEL1),
        .HREADY(AHB_Slave_Interconnect_wrapper_interface.HREADY),
        .HCLK(AHB_Slave_Interconnect_wrapper_interface.HCLK),
        .HRESETn(AHB_Slave_Interconnect_wrapper_interface.HRESETn),
        .HRDATA(AHB_Slave_Interconnect_wrapper_interface.HRDATA1),
        .HREADYOUT(AHB_Slave_Interconnect_wrapper_interface.HREADYOUT1),
        .HRESP(AHB_Slave_Interconnect_wrapper_interface.HRESP1),
        .slave_rsp_addr(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_addr1),
        .slave_rsp_wdata(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_wdata1),
        .slave_rsp_strb(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_strb1),
        .slave_rsp_operation(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_operation1),
        .slave_rsp_enable(AHB_Slave_Interconnect_wrapper_interface.slave_rsp_enable1)
        );

    AHB_Interconnect AHB_Interconnect (AHB_Slave_Interconnect_wrapper_interface);
    
endmodule