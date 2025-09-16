module AHB_Slave_Interconnect_assertions (AHB_interface AHB_Slave_Interconnect_assertions_interface);

    parameter DATA_WIDTH = 32;                      // Data bus width
    parameter STRB_WIDTH = DATA_WIDTH/8;            // Number of byte strobe signals
    parameter ADDR_WIDTH = 32;                      // Address bus width
    parameter HBURST_WIDTH = 3;                      // Burst type width

    parameter SLAVE0_BASE_ADDR = 32'h0000_1000;
    parameter SLAVE0_ADDR_SIZE = 32'h0000_0400;
    parameter SLAVE1_BASE_ADDR = 32'h0000_2000;
    parameter SLAVE1_ADDR_SIZE = 32'h0000_0400;


always_comb begin
    if (!AHB_Slave_Interconnect_assertions_interface.HRESETn) begin
        reset_assertion: assert final (!AHB_Slave_Interconnect_assertions_interface.slave_rsp_addr0 &&
            !AHB_Slave_Interconnect_assertions_interface.slave_rsp_addr1 &&
            !AHB_Slave_Interconnect_assertions_interface.slave_rsp_strb0 &&
            !AHB_Slave_Interconnect_assertions_interface.slave_rsp_strb1 &&
            !AHB_Slave_Interconnect_assertions_interface.slave_rsp_operation0 &&
            !AHB_Slave_Interconnect_assertions_interface.slave_rsp_operation1 &&
            !AHB_Slave_Interconnect_assertions_interface.HRDATA0 &&
            !AHB_Slave_Interconnect_assertions_interface.HRDATA1 &&
            !AHB_Slave_Interconnect_assertions_interface.HRESP0 &&
            !AHB_Slave_Interconnect_assertions_interface.HRESP1 &&
            AHB_Slave_Interconnect_assertions_interface.HREADYOUT0 &&
            AHB_Slave_Interconnect_assertions_interface.HREADYOUT1)
        else  $display("error: Slave response signals not reset properly");
    end else begin
       if ((AHB_Slave_Interconnect_assertions_interface.HADDR >= SLAVE0_BASE_ADDR) && (AHB_Slave_Interconnect_assertions_interface.HADDR < (SLAVE0_BASE_ADDR + SLAVE0_ADDR_SIZE))) begin
            HSEL0_assertion: assert final (AHB_Slave_Interconnect_assertions_interface.HSEL0) else $display("error: Both slave select signals are active simultaneously");
        end 

       if ((AHB_Slave_Interconnect_assertions_interface.HADDR >= SLAVE1_BASE_ADDR) && (AHB_Slave_Interconnect_assertions_interface.HADDR < (SLAVE1_BASE_ADDR + SLAVE1_ADDR_SIZE))) begin
            HSEL1_assertion: assert final (AHB_Slave_Interconnect_assertions_interface.HSEL1) else $display("error: Both slave select signals are active simultaneously");
        end 
    end
end

genvar i;
generate
    for (i = 0; i < STRB_WIDTH; i = i + 1) begin
        always_comb begin
            if (AHB_Slave_Interconnect_assertions_interface.HRESETn && AHB_Slave_Interconnect_assertions_interface.HSEL0 && AHB_Slave_Interconnect_assertions_interface.HWSTRB[i] && AHB_Slave_Interconnect_assertions_interface.slave_rsp_operation0) begin
                slave_rsp_wdata0_assertion: assert final (AHB_Slave_Interconnect_assertions_interface.slave_rsp_wdata0[i*8 +: 8] == AHB_Slave_Interconnect_assertions_interface.HWDATA[i*8 +: 8]);
            end
        end
    end

    for (i = 0; i < STRB_WIDTH; i = i + 1) begin
        always_comb begin
            if (AHB_Slave_Interconnect_assertions_interface.HRESETn && AHB_Slave_Interconnect_assertions_interface.HSEL1 && AHB_Slave_Interconnect_assertions_interface.HWSTRB[i] && AHB_Slave_Interconnect_assertions_interface.slave_rsp_operation1) begin
                slave_rsp_wdata0_assertion: assert final (AHB_Slave_Interconnect_assertions_interface.slave_rsp_wdata1[i*8 +: 8] == AHB_Slave_Interconnect_assertions_interface.HWDATA[i*8 +: 8]);
            end
        end
    end
endgenerate

sequence read_data_sequence0;
    AHB_Slave_Interconnect_assertions_interface.HREADY && ((8 << AHB_Slave_Interconnect_assertions_interface.HSIZE) <= DATA_WIDTH) && !AHB_Slave_Interconnect_assertions_interface.HWRITE && AHB_Slave_Interconnect_assertions_interface.slave_req_ready0;
endsequence

sequence read_data_sequence1;
    AHB_Slave_Interconnect_assertions_interface.HREADY && ((8 << AHB_Slave_Interconnect_assertions_interface.HSIZE) <= DATA_WIDTH) && !AHB_Slave_Interconnect_assertions_interface.HWRITE && AHB_Slave_Interconnect_assertions_interface.slave_req_ready1;
endsequence

sequence wait_state_sequence0;
    AHB_Slave_Interconnect_assertions_interface.HREADY && ((8 << AHB_Slave_Interconnect_assertions_interface.HSIZE) <= DATA_WIDTH) && !AHB_Slave_Interconnect_assertions_interface.HWRITE && !AHB_Slave_Interconnect_assertions_interface.slave_req_ready0;
endsequence

sequence wait_state_sequence1;
    AHB_Slave_Interconnect_assertions_interface.HREADY && ((8 << AHB_Slave_Interconnect_assertions_interface.HSIZE) <= DATA_WIDTH) && !AHB_Slave_Interconnect_assertions_interface.HWRITE && !AHB_Slave_Interconnect_assertions_interface.slave_req_ready1;
endsequence

sequence slave_response_sequence0;
    AHB_Slave_Interconnect_assertions_interface.HREADY && ((8 << AHB_Slave_Interconnect_assertions_interface.HSIZE) <= DATA_WIDTH) && AHB_Slave_Interconnect_assertions_interface.HSEL0 && AHB_Slave_Interconnect_assertions_interface.HTRANS != 2'b00 && AHB_Slave_Interconnect_assertions_interface.HTRANS != 2'b01;
endsequence

sequence slave_response_sequence1;
    AHB_Slave_Interconnect_assertions_interface.HREADY && ((8 << AHB_Slave_Interconnect_assertions_interface.HSIZE) <= DATA_WIDTH) && AHB_Slave_Interconnect_assertions_interface.HSEL1 && AHB_Slave_Interconnect_assertions_interface.HTRANS != 2'b00 && AHB_Slave_Interconnect_assertions_interface.HTRANS != 2'b01;
endsequence

property read_data_property0;
    @(posedge AHB_Slave_Interconnect_assertions_interface.HCLK) disable iff (!AHB_Slave_Interconnect_assertions_interface.HRESETn)
    read_data_sequence0 |=> (AHB_Slave_Interconnect_assertions_interface.HRDATA0 == $past(AHB_Slave_Interconnect_assertions_interface.slave_req_rdata0));
endproperty

property read_data_property1;
    @(posedge AHB_Slave_Interconnect_assertions_interface.HCLK) disable iff (!AHB_Slave_Interconnect_assertions_interface.HRESETn)
    read_data_sequence1 |=> (AHB_Slave_Interconnect_assertions_interface.HRDATA1 == $past(AHB_Slave_Interconnect_assertions_interface.slave_req_rdata1));
endproperty

property wait_state_property0;
    @(posedge AHB_Slave_Interconnect_assertions_interface.HCLK) disable iff (!AHB_Slave_Interconnect_assertions_interface.HRESETn)
    wait_state_sequence0 |=> (!AHB_Slave_Interconnect_assertions_interface.HREADYOUT0);
endproperty

property wait_state_property1;
    @(posedge AHB_Slave_Interconnect_assertions_interface.HCLK) disable iff (!AHB_Slave_Interconnect_assertions_interface.HRESETn)
    wait_state_sequence1 |=> (!AHB_Slave_Interconnect_assertions_interface.HREADYOUT1);
endproperty

property slave_response_property0;
    @(posedge AHB_Slave_Interconnect_assertions_interface.HCLK) disable iff (!AHB_Slave_Interconnect_assertions_interface.HRESETn)
    slave_response_sequence0 |=> (AHB_Slave_Interconnect_assertions_interface.slave_rsp_addr0 == $past(AHB_Slave_Interconnect_assertions_interface.HADDR)) && 
    (AHB_Slave_Interconnect_assertions_interface.slave_rsp_strb0 == $past(AHB_Slave_Interconnect_assertions_interface.HWSTRB)) &&
    (AHB_Slave_Interconnect_assertions_interface.slave_rsp_operation0 == $past(AHB_Slave_Interconnect_assertions_interface.HWRITE));
endproperty

property slave_response_property1;
    @(posedge AHB_Slave_Interconnect_assertions_interface.HCLK) disable iff (!AHB_Slave_Interconnect_assertions_interface.HRESETn)
    slave_response_sequence1 |=> (AHB_Slave_Interconnect_assertions_interface.slave_rsp_addr1 == $past(AHB_Slave_Interconnect_assertions_interface.HADDR)) && 
    (AHB_Slave_Interconnect_assertions_interface.slave_rsp_strb1 == $past(AHB_Slave_Interconnect_assertions_interface.HWSTRB)) &&
    (AHB_Slave_Interconnect_assertions_interface.slave_rsp_operation1 == $past(AHB_Slave_Interconnect_assertions_interface.HWRITE));
endproperty

assert property (read_data_property0) 
else   $display("error: Read data mismatch");

cover property(read_data_property0);

assert property (read_data_property1) 
else   $display("error: Read data mismatch");

cover property(read_data_property1);

assert property (wait_state_property0) 
else   $display("error: wait state not asserted");

cover property(wait_state_property0);

assert property (wait_state_property1) 
else   $display("error: wait state not asserted");

cover property(wait_state_property1);

assert property (slave_response_property0) 
else   $display("error: Slave response signals not updated properly");

cover property(slave_response_property0);

assert property (slave_response_property1) 
else   $display("error: Slave response signals not updated properly");

cover property(slave_response_property1);
endmodule