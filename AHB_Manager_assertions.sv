module AHB_Manager_assertions (AHB_interface.DUT_MANAGER AHB_Manager_ASSERTION_interface);

    parameter DATA_WIDTH = 32;                      // Data bus width
    parameter STRB_WIDTH = DATA_WIDTH/8;            // Number of byte strobe signals
    parameter ADDR_WIDTH = 32;                      // Address bus width
    parameter HBURST_WIDTH = 3;                      // Burst type width

    parameter SLAVE0_BASE_ADDR = 32'h0000_1000;
    parameter SLAVE0_ADDR_SIZE = 32'h0000_0400;
    parameter SLAVE1_BASE_ADDR = 32'h0000_2000;
    parameter SLAVE1_ADDR_SIZE = 32'h0000_0400;

    int counter;
    int brust_max_size;

    logic burst_done;
    logic endflag;

always @(posedge AHB_Manager_ASSERTION_interface.HCLK or negedge AHB_Manager_ASSERTION_interface.HRESETn) begin
    if (!AHB_Manager_ASSERTION_interface.HRESETn) begin
        counter <= 0;
    end else begin
        if (counter == brust_max_size - 1 && AHB_Manager_ASSERTION_interface.HREADY) 
            counter <= 0;
        else begin
            if (AHB_Manager_ASSERTION_interface.HREADY) begin
                counter++;
            end else begin
                counter <= counter;
            end
        end
            
    end

    if (burst_done) begin
        burst_done <= 0;
    end
end

always @(posedge AHB_Manager_ASSERTION_interface.HCLK) begin
    case (AHB_Manager_ASSERTION_interface.HBURST[2:1])
        0: brust_max_size = 1; 
        1: brust_max_size = 4; 
        2: brust_max_size = 8; 
        3: brust_max_size = 16; 
        default: brust_max_size = 1;
    endcase
end

always_comb begin
    if (!AHB_Manager_ASSERTION_interface.HRESETn) begin
        reset_assertion: assert final (!AHB_Manager_ASSERTION_interface.HTRANS &&
            !AHB_Manager_ASSERTION_interface.HADDR &&
            !AHB_Manager_ASSERTION_interface.HWSTRB &&
            !AHB_Manager_ASSERTION_interface.HBURST &&
            !AHB_Manager_ASSERTION_interface.HSIZE &&
            !AHB_Manager_ASSERTION_interface.HWRITE &&
            !AHB_Manager_ASSERTION_interface.core_rsp_status &&
            !AHB_Manager_ASSERTION_interface.core_rsp_ready &&
            !AHB_Manager_ASSERTION_interface.core_rsp_addr)
        else  $display("error: Slave response signals not reset properly");
    end
end

sequence burst_begin_sequence;
   (AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0000011 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0100011 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0000111 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0100111) &&
    AHB_Manager_ASSERTION_interface.HTRANS == 2'b00 && 
    !AHB_Manager_ASSERTION_interface.HRESP;
endsequence

sequence burst_operation_sequence;
   (AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0000011 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0100011 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0000111 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0100111) &&
    AHB_Manager_ASSERTION_interface.core_req_ready && 
    AHB_Manager_ASSERTION_interface.HREADY && 
    AHB_Manager_ASSERTION_interface.HTRANS == 2'b10;
endsequence

sequence burst_end_sequence;
   (AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0000011 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0100011 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0000111 || 
    AHB_Manager_ASSERTION_interface.core_req_opcode == 7'b0100111) &&
    AHB_Manager_ASSERTION_interface.HTRANS == 2'b11 && 
    AHB_Manager_ASSERTION_interface.HREADY &&
    !AHB_Manager_ASSERTION_interface.HRESP;
endsequence

sequence busy_state_sequence;
   (AHB_Manager_ASSERTION_interface.HTRANS == 2'b10  ||
    AHB_Manager_ASSERTION_interface.HTRANS == 2'b11) &&
    !AHB_Manager_ASSERTION_interface.core_req_ready &&
    AHB_Manager.current_brust != brust_max_size-1;
endsequence

sequence error_state_sequence;
   (AHB_Manager_ASSERTION_interface.HTRANS == 2'b10  ||
    AHB_Manager_ASSERTION_interface.HTRANS == 2'b11) &&
    AHB_Manager_ASSERTION_interface.HRESP;
endsequence

property burst_begin_property;
    @(posedge AHB_Manager_ASSERTION_interface.HCLK) disable iff (!AHB_Manager_ASSERTION_interface.HRESETn)
    burst_begin_sequence |=> (AHB_Manager_ASSERTION_interface.HTRANS == 2'b10);
endproperty

property burst_operation_property;
    @(posedge AHB_Manager_ASSERTION_interface.HCLK) disable iff (!AHB_Manager_ASSERTION_interface.HRESETn || AHB_Manager_ASSERTION_interface.HRESP || !AHB_Manager_ASSERTION_interface.HREADY || !AHB_Manager_ASSERTION_interface.core_req_ready)
    burst_operation_sequence |=> 
    if (brust_max_size == 1)
        (AHB_Manager_ASSERTION_interface.HTRANS == 2'b10)
    else if (brust_max_size == 4)
        (AHB_Manager_ASSERTION_interface.HTRANS == 2'b11) [*3:$]
    else if (brust_max_size == 8)
        (AHB_Manager_ASSERTION_interface.HTRANS == 2'b11) [*7:$]
    else if (brust_max_size == 16)
        (AHB_Manager_ASSERTION_interface.HTRANS == 2'b11) [*15:$];
endproperty

property busy_state_property;
    @(posedge AHB_Manager_ASSERTION_interface.HCLK) disable iff (!AHB_Manager_ASSERTION_interface.HRESETn || AHB_Manager.current_brust == brust_max_size-1 || AHB_Manager_ASSERTION_interface.HRESP)
    busy_state_sequence |=> (AHB_Manager_ASSERTION_interface.HTRANS == 2'b01);
endproperty  

property error_state_property;
    @(posedge AHB_Manager_ASSERTION_interface.HCLK) disable iff (!AHB_Manager_ASSERTION_interface.HRESETn)
    error_state_sequence |=> (AHB_Manager_ASSERTION_interface.HTRANS == 2'b00);
endproperty

assert property (burst_begin_property) begin
    endflag = 0;
end
else   $display("error: Burst not started properly");

cover property(burst_begin_property);

assert property (burst_operation_property) begin
    endflag = 1;
    counter = 0;
end
else   $display("error: Burst not started properly");

cover property(burst_operation_property);

assert property (busy_state_property)begin
    endflag = 0;
end 
else   $display("error: Burst not started properly");

cover property(busy_state_property);

assert property (error_state_property)begin
    endflag = 0;
    counter = 0;
end 
else   $display("error: Burst not started properly");

cover property(error_state_property);
endmodule