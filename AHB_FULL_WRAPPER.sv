////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_FULL_WRAPPER
////////////////////////////////////////////////////////////////////////////////

module AHB_FULL_WRAPPER (AHB_interface AHB_WRAPPER_interface);

    AHB_Manager AHB_Manager (AHB_WRAPPER_interface);

    AHB_Slave AHB_Slave0 (
        .HWDATA(AHB_WRAPPER_interface.HWDATA),
        .slave_req_rdata(AHB_WRAPPER_interface.slave_req_rdata0),
        .slave_req_ready(AHB_WRAPPER_interface.slave_req_ready0),
        .HWSTRB(AHB_WRAPPER_interface.HWSTRB),
        .HADDR(AHB_WRAPPER_interface.HADDR),
        .HBURST(AHB_WRAPPER_interface.HBURST),
        .HSIZE(AHB_WRAPPER_interface.HSIZE),
        .HTRANS(AHB_WRAPPER_interface.HTRANS),
        .HWRITE(AHB_WRAPPER_interface.HWRITE),
        .HSELx(AHB_WRAPPER_interface.HSEL0),
        .HREADY(AHB_WRAPPER_interface.HREADY),
        .HCLK(AHB_WRAPPER_interface.HCLK),
        .HRESETn(AHB_WRAPPER_interface.HRESETn),
        .HRDATA(AHB_WRAPPER_interface.HRDATA0),
        .HREADYOUT(AHB_WRAPPER_interface.HREADYOUT0),
        .HRESP(AHB_WRAPPER_interface.HRESP0),
        .slave_rsp_addr(AHB_WRAPPER_interface.slave_rsp_addr0),
        .slave_rsp_wdata(AHB_WRAPPER_interface.slave_rsp_wdata0),
        .slave_rsp_strb(AHB_WRAPPER_interface.slave_rsp_strb0),
        .slave_rsp_operation(AHB_WRAPPER_interface.slave_rsp_operation0),
        .slave_rsp_enable(AHB_WRAPPER_interface.slave_rsp_enable0)
        );

        memory # (.BASE_ADDR('h1000)) memory0 (
        .clk(AHB_WRAPPER_interface.HCLK),
        .rst_n(AHB_WRAPPER_interface.HRESETn),
        .addr(AHB_WRAPPER_interface.slave_rsp_addr0),
        .wdata(AHB_WRAPPER_interface.slave_rsp_wdata0),
        .wstrb(AHB_WRAPPER_interface.slave_rsp_strb0),
        .write_en(AHB_WRAPPER_interface.slave_rsp_operation0),
        .read_en(~AHB_WRAPPER_interface.slave_rsp_operation0),
        .rdata(AHB_WRAPPER_interface.slave_req_rdata0),
        .ready(AHB_WRAPPER_interface.slave_req_ready0)
        );

    AHB_Slave AHB_Slave1 (
        .HWDATA(AHB_WRAPPER_interface.HWDATA),
        .slave_req_rdata(AHB_WRAPPER_interface.slave_req_rdata1),
        .slave_req_ready(AHB_WRAPPER_interface.slave_req_ready1),
        .HWSTRB(AHB_WRAPPER_interface.HWSTRB),
        .HADDR(AHB_WRAPPER_interface.HADDR),
        .HBURST(AHB_WRAPPER_interface.HBURST),
        .HSIZE(AHB_WRAPPER_interface.HSIZE),
        .HTRANS(AHB_WRAPPER_interface.HTRANS),
        .HWRITE(AHB_WRAPPER_interface.HWRITE),
        .HSELx(AHB_WRAPPER_interface.HSEL1),
        .HREADY(AHB_WRAPPER_interface.HREADY),
        .HCLK(AHB_WRAPPER_interface.HCLK),
        .HRESETn(AHB_WRAPPER_interface.HRESETn),
        .HRDATA(AHB_WRAPPER_interface.HRDATA1),
        .HREADYOUT(AHB_WRAPPER_interface.HREADYOUT1),
        .HRESP(AHB_WRAPPER_interface.HRESP1),
        .slave_rsp_addr(AHB_WRAPPER_interface.slave_rsp_addr1),
        .slave_rsp_wdata(AHB_WRAPPER_interface.slave_rsp_wdata1),
        .slave_rsp_strb(AHB_WRAPPER_interface.slave_rsp_strb1),
        .slave_rsp_operation(AHB_WRAPPER_interface.slave_rsp_operation1),
        .slave_rsp_enable(AHB_WRAPPER_interface.slave_rsp_enable1)
        );

        memory # (.BASE_ADDR('h2000))  memory1 (
        .clk(AHB_WRAPPER_interface.HCLK),
        .rst_n(AHB_WRAPPER_interface.HRESETn),
        .addr(AHB_WRAPPER_interface.slave_rsp_addr1),
        .wdata(AHB_WRAPPER_interface.slave_rsp_wdata1),
        .wstrb(AHB_WRAPPER_interface.slave_rsp_strb1),
        .write_en(AHB_WRAPPER_interface.slave_rsp_operation1),
        .read_en(~AHB_WRAPPER_interface.slave_rsp_operation1),
        .rdata(AHB_WRAPPER_interface.slave_req_rdata1),
        .ready(AHB_WRAPPER_interface.slave_req_ready1)
        );

    AHB_Interconnect AHB_Interconnect (AHB_WRAPPER_interface);
    
endmodule