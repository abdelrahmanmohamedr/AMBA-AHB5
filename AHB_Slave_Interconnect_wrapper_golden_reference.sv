module AHB_Slave_Interconnect_wrapper_golden_reference (AHB_interface AHB_Slave_Interconnect_wrapper_golden_reference);

logic HSEL_G_reg;
logic HSEL_T_reg;

logic read_en0;
logic read_en1;
logic wr_en0;
logic wr_en1;

logic size0;
logic size1;

AHB_slave_if AHB_slave_if0 (
    .HCLK(AHB_Slave_Interconnect_wrapper_golden_reference.HCLK),
    .HRESETn(AHB_Slave_Interconnect_wrapper_golden_reference.HRESETn),
    .HADDR(AHB_Slave_Interconnect_wrapper_golden_reference.HADDR),
    .HWRITE(AHB_Slave_Interconnect_wrapper_golden_reference.HWRITE),
    .HSIZE(AHB_Slave_Interconnect_wrapper_golden_reference.HSIZE),
    .HTRANS(AHB_Slave_Interconnect_wrapper_golden_reference.HTRANS),
    .HWDATA(AHB_Slave_Interconnect_wrapper_golden_reference.HWDATA),
    .HSEL_P(AHB_Slave_Interconnect_wrapper_golden_reference.HSEL0_ref),
    .HREADY(AHB_Slave_Interconnect_wrapper_golden_reference.HREADY_ref),
    .peripheral_rd_data(AHB_Slave_Interconnect_wrapper_golden_reference.slave_req_rdata0),
    .peripheral_ready(AHB_Slave_Interconnect_wrapper_golden_reference.slave_req_ready0),
    .peripheral_response(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP0_ref),
    .peripheral_operation(AHB_Slave_Interconnect_wrapper_golden_reference.slave_rsp_operation0_ref),
    .HRDATA_P(AHB_Slave_Interconnect_wrapper_golden_reference.HRDATA0_ref), 
    .HREADY_P(AHB_Slave_Interconnect_wrapper_golden_reference.HREADYOUT0_ref), 
    .HRESP_P(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP0_ref),
    .peripheral_we(wr_en0),
    .peripheral_re(read_en0),
    .Addr(AHB_Slave_Interconnect_wrapper_golden_reference.slave_rsp_addr0_ref),
    .size(size0),
    .wd_data(AHB_Slave_Interconnect_wrapper_golden_reference.slave_rsp_wdata0_ref)
);

AHB_slave_if AHB_slave_if1 (
    .HCLK(AHB_Slave_Interconnect_wrapper_golden_reference.HCLK),
    .HRESETn(AHB_Slave_Interconnect_wrapper_golden_reference.HRESETn),
    .HADDR(AHB_Slave_Interconnect_wrapper_golden_reference.HADDR),
    .HWRITE(AHB_Slave_Interconnect_wrapper_golden_reference.HWRITE),
    .HSIZE(AHB_Slave_Interconnect_wrapper_golden_reference.HSIZE),
    .HTRANS(AHB_Slave_Interconnect_wrapper_golden_reference.HTRANS),
    .HWDATA(AHB_Slave_Interconnect_wrapper_golden_reference.HWDATA),
    .HSEL_P(AHB_Slave_Interconnect_wrapper_golden_reference.HSEL1_ref),
    .HREADY(AHB_Slave_Interconnect_wrapper_golden_reference.HREADY_ref),
    .peripheral_rd_data(AHB_Slave_Interconnect_wrapper_golden_reference.slave_req_rdata1),
    .peripheral_ready(AHB_Slave_Interconnect_wrapper_golden_reference.slave_req_ready1),
    .peripheral_response(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP1_ref),
    .peripheral_operation(AHB_Slave_Interconnect_wrapper_golden_reference.slave_rsp_operation1_ref),
    .HRDATA_P(AHB_Slave_Interconnect_wrapper_golden_reference.HRDATA1_ref), 
    .HREADY_P(AHB_Slave_Interconnect_wrapper_golden_reference.HREADYOUT1_ref), 
    .HRESP_P(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP1_ref),
    .peripheral_we(wr_en1),
    .peripheral_re(read_en1),
    .Addr(AHB_Slave_Interconnect_wrapper_golden_reference.slave_rsp_addr1_ref),
    .size(size1),
    .wd_data(AHB_Slave_Interconnect_wrapper_golden_reference.slave_rsp_wdata1_ref)
);

Decoder Decoder(
    .HADDR(AHB_Slave_Interconnect_wrapper_golden_reference.HADDR),
    .HCLK(AHB_Slave_Interconnect_wrapper_golden_reference.HCLK),
    .HRESETn(AHB_Slave_Interconnect_wrapper_golden_reference.HRESETn),
    .HSEL_G(AHB_Slave_Interconnect_wrapper_golden_reference.HSEL0_ref),
    .HSEL_T(AHB_Slave_Interconnect_wrapper_golden_reference.HSEL1_ref),
    .HSEL_G_reg(HSEL_G_reg),
    .HSEL_T_reg(HSEL_T_reg)
);

Mux Mux(
    .HSEL_G(HSEL_G_reg),
    .HSEL_T(HSEL_T_reg),
    .HRDATA_G(AHB_Slave_Interconnect_wrapper_golden_reference.HRDATA0_ref),
    .HRDATA_T(AHB_Slave_Interconnect_wrapper_golden_reference.HRDATA1_ref),
    .HREADY_G(AHB_Slave_Interconnect_wrapper_golden_reference.HREADYOUT0_ref),
    .HREADY_T(AHB_Slave_Interconnect_wrapper_golden_reference.HREADYOUT1_ref),
    .HRESP_G(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP0_ref),
    .HRESP_T(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP1_ref),  
    .HRDATA(AHB_Slave_Interconnect_wrapper_golden_reference.HRDATA_ref),
    .HREADY(AHB_Slave_Interconnect_wrapper_golden_reference.HREADY_ref),
    .HRESP(AHB_Slave_Interconnect_wrapper_golden_reference.HRESP_ref)     
);


    
endmodule