////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Interconnect
////////////////////////////////////////////////////////////////////////////////

// AHB Interconnect module: decodes the address to select the target slave,
// then multiplexes the response signals back to the AHB Manager.
module AHB_Interconnect_golden_reference (AHB_interface AHB_Interconnect_interface);

parameter DATA_WIDTH = 32;
parameter ADDR_WIDTH = 32;

parameter SLAVE0_BASE_ADDR = 32'h0000_1000;
parameter SLAVE0_ADDR_SIZE = 32'h0000_0400;
parameter SLAVE1_BASE_ADDR = 32'h0000_2000;
parameter SLAVE1_ADDR_SIZE = 32'h0000_0400;

logic previousHSEL0_ref;
logic previousHSEL1_ref;

// Address decoding for slave select signals
assign AHB_Interconnect_interface.HSEL0_ref = 
    (!AHB_Interconnect_interface.HRESETn)? '0 : 
    (AHB_Interconnect_interface.HADDR_ref >= SLAVE0_BASE_ADDR) && 
    (AHB_Interconnect_interface.HADDR_ref < (SLAVE0_BASE_ADDR + SLAVE0_ADDR_SIZE)) ? 1'b1 : 1'b0;

assign AHB_Interconnect_interface.HSEL1_ref = 
    (!AHB_Interconnect_interface.HRESETn)? '0 : 
    (AHB_Interconnect_interface.HADDR_ref >= SLAVE1_BASE_ADDR) && 
    (AHB_Interconnect_interface.HADDR_ref < (SLAVE1_BASE_ADDR + SLAVE0_ADDR_SIZE)) ? 1'b1 : 1'b0;

// Store previous slave select values for response multiplexing.
always @(posedge AHB_Interconnect_interface.HCLK) begin
    if (!AHB_Interconnect_interface.HRESETn) begin
        previousHSEL0_ref <= 0;
        previousHSEL1_ref <= 0;
    end else begin
        if (AHB_Interconnect_interface.HRESP_ref) begin
            // Retain previous values if there is an error/response.
            previousHSEL0_ref <= previousHSEL0_ref;
            previousHSEL1_ref <= previousHSEL1_ref;
        end else begin
            // Update previous select signals with current values.
            previousHSEL0_ref <= AHB_Interconnect_interface.HSEL0_ref;
            previousHSEL1_ref <= AHB_Interconnect_interface.HSEL1_ref;
        end
    end
end

// Multiplex the slave responses based on the previously selected slave.
always @(*) begin
    if (!AHB_Interconnect_interface.HRESETn) begin
            AHB_Interconnect_interface.HRDATA_ref = '0;
            AHB_Interconnect_interface.HREADY_ref = '1;
            AHB_Interconnect_interface.HRESP_ref = '0;
    end else begin
        case ({previousHSEL1_ref, previousHSEL0_ref})
            2'b01: begin
                // Select responses from slave 0.
                AHB_Interconnect_interface.HRDATA_ref = AHB_Interconnect_interface.HRDATA0_ref;
                AHB_Interconnect_interface.HREADY_ref = AHB_Interconnect_interface.HREADYOUT0_ref;
                AHB_Interconnect_interface.HRESP_ref = AHB_Interconnect_interface.HRESP0_ref;
            end 
            2'b10: begin
                // Select responses from slave 1.
                AHB_Interconnect_interface.HRDATA_ref = AHB_Interconnect_interface.HRDATA1_ref;
                AHB_Interconnect_interface.HREADY_ref = AHB_Interconnect_interface.HREADYOUT1_ref;
                AHB_Interconnect_interface.HRESP_ref = AHB_Interconnect_interface.HRESP1_ref;
            end
            default: begin
                // Default response when no slave is selected.
                AHB_Interconnect_interface.HRDATA_ref = '0;
                AHB_Interconnect_interface.HREADY_ref = '1;
                AHB_Interconnect_interface.HRESP_ref = '0;
            end
        endcase
    end    
end
endmodule