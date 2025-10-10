////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_WRAPPER
////////////////////////////////////////////////////////////////////////////////

module AHB_FULL_WRAPPER_golden_reference (AHB_interface AHB_WRAPPER_interface);

    AHB_Manager_golden_reference AHB_Manager_golden_reference (AHB_WRAPPER_interface);

    AHB_Slave_golden_reference AHB_Slave0 (
        .HWDATA(AHB_WRAPPER_interface.HWDATA_ref),
        .slave_req_rdata(AHB_WRAPPER_interface.slave_req_rdata0_ref),
        .slave_req_ready(AHB_WRAPPER_interface.slave_req_ready0_ref),
        .HWSTRB(AHB_WRAPPER_interface.HWSTRB_ref),
        .HADDR(AHB_WRAPPER_interface.HADDR_ref),
        .HBURST(AHB_WRAPPER_interface.HBURST_ref),
        .HSIZE(AHB_WRAPPER_interface.HSIZE_ref),
        .HTRANS(AHB_WRAPPER_interface.HTRANS_ref),
        .HWRITE(AHB_WRAPPER_interface.HWRITE_ref),
        .HSELx(AHB_WRAPPER_interface.HSEL0_ref),
        .HREADY(AHB_WRAPPER_interface.HREADY_ref),
        .HCLK(AHB_WRAPPER_interface.HCLK),
        .HRESETn(AHB_WRAPPER_interface.HRESETn),
        .HRDATA(AHB_WRAPPER_interface.HRDATA0_ref),
        .HREADYOUT(AHB_WRAPPER_interface.HREADYOUT0_ref),
        .HRESP(AHB_WRAPPER_interface.HRESP0_ref),
        .slave_rsp_addr(AHB_WRAPPER_interface.slave_rsp_addr0_ref),
        .slave_rsp_wdata(AHB_WRAPPER_interface.slave_rsp_wdata0_ref),
        .slave_rsp_strb(AHB_WRAPPER_interface.slave_rsp_strb0_ref),
        .slave_rsp_operation(AHB_WRAPPER_interface.slave_rsp_operation0_ref),
        .slave_rsp_enable(AHB_WRAPPER_interface.slave_rsp_enable0_ref)
        );

        memory # (.BASE_ADDR('h1000)) memory0 (
        .clk(AHB_WRAPPER_interface.HCLK),
        .rst_n(AHB_WRAPPER_interface.HRESETn),
        .addr(AHB_WRAPPER_interface.slave_rsp_addr0_ref),
        .wdata(AHB_WRAPPER_interface.slave_rsp_wdata0_ref),
        .wstrb(AHB_WRAPPER_interface.slave_rsp_strb0_ref),
        .write_en(AHB_WRAPPER_interface.slave_rsp_operation0_ref),
        .read_en(~AHB_WRAPPER_interface.slave_rsp_operation0_ref),
        .rdata(AHB_WRAPPER_interface.slave_req_rdata0_ref),
        .ready(AHB_WRAPPER_interface.slave_req_ready0_ref)
        );

    AHB_Slave_golden_reference AHB_Slave1 (
        .HWDATA(AHB_WRAPPER_interface.HWDATA_ref),
        .slave_req_rdata(AHB_WRAPPER_interface.slave_req_rdata1_ref),
        .slave_req_ready(AHB_WRAPPER_interface.slave_req_ready1_ref),
        .HWSTRB(AHB_WRAPPER_interface.HWSTRB_ref),
        .HADDR(AHB_WRAPPER_interface.HADDR_ref),
        .HBURST(AHB_WRAPPER_interface.HBURST_ref),
        .HSIZE(AHB_WRAPPER_interface.HSIZE_ref),
        .HTRANS(AHB_WRAPPER_interface.HTRANS_ref),
        .HWRITE(AHB_WRAPPER_interface.HWRITE_ref),
        .HSELx(AHB_WRAPPER_interface.HSEL1_ref),
        .HREADY(AHB_WRAPPER_interface.HREADY_ref),
        .HCLK(AHB_WRAPPER_interface.HCLK),
        .HRESETn(AHB_WRAPPER_interface.HRESETn),
        .HRDATA(AHB_WRAPPER_interface.HRDATA1_ref),
        .HREADYOUT(AHB_WRAPPER_interface.HREADYOUT1_ref),
        .HRESP(AHB_WRAPPER_interface.HRESP1_ref),
        .slave_rsp_addr(AHB_WRAPPER_interface.slave_rsp_addr1_ref),
        .slave_rsp_wdata(AHB_WRAPPER_interface.slave_rsp_wdata1_ref),
        .slave_rsp_strb(AHB_WRAPPER_interface.slave_rsp_strb1_ref),
        .slave_rsp_operation(AHB_WRAPPER_interface.slave_rsp_operation1_ref),
        .slave_rsp_enable(AHB_WRAPPER_interface.slave_rsp_enable1_ref)
        );

        memory # (.BASE_ADDR('h2000))  memory1 (
        .clk(AHB_WRAPPER_interface.HCLK),
        .rst_n(AHB_WRAPPER_interface.HRESETn),
        .addr(AHB_WRAPPER_interface.slave_rsp_addr1_ref),
        .wdata(AHB_WRAPPER_interface.slave_rsp_wdata1_ref),
        .wstrb(AHB_WRAPPER_interface.slave_rsp_strb1_ref),
        .write_en(AHB_WRAPPER_interface.slave_rsp_operation1_ref),
        .read_en(~AHB_WRAPPER_interface.slave_rsp_operation1_ref),
        .rdata(AHB_WRAPPER_interface.slave_req_rdata1_ref),
        .ready(AHB_WRAPPER_interface.slave_req_ready1_ref)
        );

    AHB_Interconnect_golden_reference AHB_Interconnect_golden_reference (AHB_WRAPPER_interface);
    
endmodule