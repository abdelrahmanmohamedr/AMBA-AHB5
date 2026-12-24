////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_golden_reference
////////////////////////////////////////////////////////////////////////////////

module AHB_Manager_golden_reference (AHB_interface AHB_Manager_interface);

parameter DATA_WIDTH = 32;  // Data bus width for read/write operations
parameter STRB_WIDTH = DATA_WIDTH/8;  // Number of byte lanes for strobe signals
parameter ADDR_WIDTH = 32;  // Address width for transactions
parameter HBURST_ref_WIDTH = 3;
parameter Write_Strobes = 1;

// Calculate lane offset bits
localparam int OFF_BITS = (STRB_WIDTH > 1) ? $clog2(STRB_WIDTH) : 1;

parameter IDLE_state = 2'b00;
parameter BUSY_state = 2'b01;
parameter NONSEQ_state = 2'b10;
parameter SEQ_state = 2'b11;

logic [DATA_WIDTH-1:0] DATA;                    // Data buffer for write/read operations
logic [ADDR_WIDTH-1:0] previous_address;        // Captures address of previous transaction
logic [STRB_WIDTH-1:0] previous_strobe;         // Captures strobe of previous transaction
logic [1:0] previous_trans;                     // Captures previous transfer type (HTRANS_ref)
logic previous_operation;                       // 0 for read, 1 for write

logic [STRB_WIDTH-1:0] HWSTRB_ref_reg;              // Register to hold write strobe signals
logic [ADDR_WIDTH-1:0] HADDR_ref_reg;               // Register for transferring address
logic [HBURST_ref_WIDTH-1:0] HBURST_ref_reg;            // Register for burst type indication
logic [2:0] HSIZE_ref_reg;                          // Holds transaction size information
logic [1:0] HTRANS_ref_reg;                         // Transfer type: IDLE/BUSY/NONSEQ/SEQ
logic HWRITE_ref_reg;                               // Indicates read (0) or write (1)

logic [STRB_WIDTH-1:0] active_byte;
logic [OFF_BITS-1:0] lane_offset;
logic [9:0] wraping_boundary;
logic [4:0] current_brust;
logic [4:0] brust_max_size;

integer current_state;
integer next_state;
integer byte_mask;

// Reset and burst counter update
always @(posedge AHB_Manager_interface.HCLK, negedge AHB_Manager_interface.HRESETn) begin
    if (!AHB_Manager_interface.HRESETn) begin
        // Reset state and outputs
        AHB_Manager_interface.HTRANS_ref <= 0;  // IDLE state
        AHB_Manager_interface.HADDR_ref <= 0;
        current_brust <= 0;
        current_state <= IDLE_state;
    end else begin
        current_state <= next_state;
        if (AHB_Manager_interface.HRESP) begin
            current_brust <= 0;
        end else begin
            if (current_state == NONSEQ_state && AHB_Manager_interface.HREADY  && AHB_Manager_interface.HBURST_ref) begin
                current_brust++;
            end else if (current_state == SEQ_state && AHB_Manager_interface.HREADY) begin
                if (current_brust == brust_max_size-1) begin
                    current_brust <= 0;
                end else begin
                    current_brust++;
                end
            end
        end 
    end     
end

// Combinational logic for output control signals
always_comb begin
    case (current_state)
        IDLE_state: begin
            if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
                AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
                AHB_Manager_interface.core_req_opcode == 7'b0100111)
                HTRANS_ref_reg = 2'b10; // NONSEQ
            else 
                HADDR_ref_reg = 2'b00;

            control_signal_update();
        end

        BUSY_state: begin
            if (AHB_Manager_interface.core_req_ready)
                HTRANS_ref_reg = 2'b11; // SEQ
            else 
                HTRANS_ref_reg = 2'b01; // BUSY
        end

        NONSEQ_state: begin
            if (AHB_Manager_interface.HRESP) begin
                HTRANS_ref_reg = 2'b00;  // BUSY
            end else begin
                if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100111) begin
                    if (!AHB_Manager_interface.core_req_ready) begin
                        HTRANS_ref_reg = 2'b01;  // BUSY
                    end else if (!AHB_Manager_interface.HREADY) begin
                        HTRANS_ref_reg = 2'b10;  // NONSEQ
                    end else if (AHB_Manager_interface.HBURST_ref) begin
                        HTRANS_ref_reg = 2'b11;  // SEQ
                    end else
                        HTRANS_ref_reg = 2'b10;  // NONSEQ
                end else
                    HTRANS_ref_reg = 2'b00;

                control_signal_update();
            end 
        end

        SEQ_state: begin
            if (AHB_Manager_interface.HRESP) begin
                HTRANS_ref_reg = 2'b00;  // BUSY
            end else begin
                if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100111) begin
                    if (!AHB_Manager_interface.core_req_ready && current_brust != brust_max_size-1) begin
                        HTRANS_ref_reg = 2'b01;  // BUSY
                    end else if (!AHB_Manager_interface.HREADY) begin
                        HTRANS_ref_reg = 2'b11; // SEQ
                    end else if (current_brust == brust_max_size-1) 
                                HTRANS_ref_reg = 2'b10;  // NONSEQ
                            else 
                                HTRANS_ref_reg = 2'b11;  // SEQ
                end else
                    HTRANS_ref_reg = 2'b00;

                control_signal_update();
            end
        end

        default: begin
            HTRANS_ref_reg = 2'b00; // IDLE
            HADDR_ref_reg = 'b0;
            HWSTRB_ref_reg = 'b0;
        end
    endcase
end

// Combinational next state logic
always @(*) begin
    case (current_state)
        IDLE_state: begin
            if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
                AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
                AHB_Manager_interface.core_req_opcode == 7'b0100111)
                next_state = NONSEQ_state; // NONSEQ
            else 
                next_state = IDLE_state;
            end

        BUSY_state: begin
            if (AHB_Manager_interface.core_req_ready)
                next_state = SEQ_state; // SEQ
            else 
                next_state = BUSY_state; // BUSY
        end

        NONSEQ_state: begin
            if (AHB_Manager_interface.HRESP) begin
                next_state = 2'b00;  // BUSY
            end else begin
                if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100111) begin
                    if (!AHB_Manager_interface.core_req_ready) begin
                        next_state = 2'b01;  // BUSY
                    end else if (!AHB_Manager_interface.HREADY) begin
                        next_state = 2'b10;  // NONSEQ
                    end else if (AHB_Manager_interface.HBURST_ref) begin
                        next_state = 2'b11;  // SEQ
                    end else
                        next_state = 2'b10;  // NONSEQ
                end else
                    next_state = 2'b00;
            end 
        end

        SEQ_state: begin
            if (AHB_Manager_interface.HRESP) begin
                next_state = 2'b00;  // BUSY
            end else begin
                if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
                    AHB_Manager_interface.core_req_opcode == 7'b0100111) begin
                    if (!AHB_Manager_interface.core_req_ready && current_brust != brust_max_size-1) begin
                        next_state = 2'b01;  // BUSY
                    end else if (!AHB_Manager_interface.HREADY) begin
                        next_state = 2'b11; // SEQ
                    end else if (current_brust == brust_max_size-1) 
                                next_state = 2'b10;  // NONSEQ
                            else 
                                next_state = 2'b11;  // SEQ
                end else
                    next_state = 2'b00;
                end
        end

        default: begin
            next_state = IDLE_state;
        end
    endcase
end

// Update output signals on clock edge
always @(posedge AHB_Manager_interface.HCLK or negedge AHB_Manager_interface.HRESETn) begin
    if (!AHB_Manager_interface.HRESETn) begin
        // Reset outputs
        AHB_Manager_interface.HWSTRB_ref <= 0;
        AHB_Manager_interface.HADDR_ref <= 0;
        AHB_Manager_interface.HBURST_ref <= 0;
        AHB_Manager_interface.HSIZE_ref <= 0;
        AHB_Manager_interface.HTRANS_ref <= 0;
        AHB_Manager_interface.HWRITE_ref <= 0;
        previous_operation <= 0;
        previous_strobe <= 0;
        previous_trans <= 0;
        previous_address <= 0;
    end else begin
        if (current_state == BUSY_state || !AHB_Manager_interface.HREADY) begin 
            
        end else begin
            if ((current_state == NONSEQ_state && ((next_state == SEQ_state ) || (next_state == BUSY_state))) || 
                (current_state == SEQ_state && ((next_state == SEQ_state ) || (next_state == BUSY_state)))) begin
                if (AHB_Manager_interface.HBURST_ref[0]) begin
                    case (AHB_Manager_interface.HSIZE_ref)
                        3'b000: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 1;     //8
                        3'b001: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 2;     //16
                        3'b010: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 4;     //32
                        3'b011: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 8;     //64
                        3'b100: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 16;    //128
                        3'b101: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 32;    //256
                        3'b110: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 64;    //512
                        default:AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref; 
                    endcase
                end else begin
                    if ((AHB_Manager_interface.HADDR_ref+4) % wraping_boundary == 0) begin
                        AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref - wraping_boundary + 4;
                    end else begin
                        case (AHB_Manager_interface.HSIZE_ref)
                            3'b000: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 1;     //8
                            3'b001: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 2;     //16
                            3'b010: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 4;     //32
                            3'b011: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 8;     //64
                            3'b100: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 16;    //128
                            3'b101: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 32;    //256
                            3'b110: AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref + 64;    //512
                            default:AHB_Manager_interface.HADDR_ref <= AHB_Manager_interface.HADDR_ref; 
                        endcase
                    end
                end
            end else begin
                AHB_Manager_interface.HADDR_ref <= HADDR_ref_reg;
                AHB_Manager_interface.HBURST_ref <= HBURST_ref_reg;
                AHB_Manager_interface.HSIZE_ref <= HSIZE_ref_reg;
                AHB_Manager_interface.HWRITE_ref <= HWRITE_ref_reg;
            end
        end
            AHB_Manager_interface.HTRANS_ref <= HTRANS_ref_reg;
            AHB_Manager_interface.HWSTRB_ref <= HWSTRB_ref_reg;
            previous_operation <= AHB_Manager_interface.HWRITE_ref;
            previous_strobe <= AHB_Manager_interface.HWSTRB_ref;
            previous_trans <= AHB_Manager_interface.HTRANS_ref;
            previous_address <= AHB_Manager_interface.HADDR_ref; 
    end   
end

// Write data update
always @(posedge AHB_Manager_interface.HCLK) begin
    if (AHB_Manager_interface.HWRITE_ref && (AHB_Manager_interface.HTRANS_ref == 2'b10 || AHB_Manager_interface.HTRANS_ref == 2'b11))
        AHB_Manager_interface.HWDATA_ref <= DATA;
end

// Update core response signals
always @(*) begin
    if (!AHB_Manager_interface.HRESETn || !AHB_Manager_interface.HREADY) begin
        AHB_Manager_interface.core_rsp_status_ref = 0;
        AHB_Manager_interface.core_rsp_ready_ref = 0;
        AHB_Manager_interface.core_rsp_addr_ref = 0;
        AHB_Manager_interface.core_rsp_rdata_ref = 0;
    end else begin
        if (AHB_Manager_interface.HREADY && !previous_operation && (previous_trans != 2'b00 && previous_trans != 2'b01)) begin
            AHB_Manager_interface.core_rsp_status_ref = AHB_Manager_interface.HRESP;
            AHB_Manager_interface.core_rsp_rdata_ref = AHB_Manager_interface.HRDATA;
            AHB_Manager_interface.core_rsp_addr_ref = previous_address;
            AHB_Manager_interface.core_rsp_ready_ref = 1;
        end
    end
end

// Define burst maximum size based on HBURST_ref
always @(*) begin
    case (AHB_Manager_interface.HBURST_ref[2:1])
        0: brust_max_size = 1; 
        1: brust_max_size = 4; 
        2: brust_max_size = 8; 
        3: brust_max_size = 16; 
        default: brust_max_size = 1;
    endcase
end

// Derived signals for burst wrapping and lane offset
assign wraping_boundary = (AHB_Manager_interface.HSIZE_ref/8) * brust_max_size;
assign lane_offset = AHB_Manager_interface.core_req_addr[OFF_BITS-1:0];

// Function to update control signals
function void control_signal_update();
    // Update address and burst parameters based on core request
    if ((AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
        AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
        AHB_Manager_interface.core_req_opcode == 7'b0000111 || 
        AHB_Manager_interface.core_req_opcode == 7'b0100111) && 
        (AHB_Manager_interface.HREADY || AHB_Manager_interface.HTRANS_ref == 2'b00)) begin

        if (AHB_Manager_interface.HRESP && AHB_Manager_interface.HTRANS_ref)
            HADDR_ref_reg = 'b0;
        else
            HADDR_ref_reg = AHB_Manager_interface.core_req_addr;

        HSIZE_ref_reg = AHB_Manager_interface.core_req_size;
        case (AHB_Manager_interface.core_req_burst)
            1: HBURST_ref_reg = 3'b000; // SINGLE
            4: HBURST_ref_reg[2:1] = 2'b01; // 4-beat burst
            8: HBURST_ref_reg[2:1] = 2'b10; // 8-beat burst
            16: HBURST_ref_reg[2:1] = 2'b11; // 16-beat burst
            default: HBURST_ref_reg = 3'b000;
        endcase

        if ((AHB_Manager_interface.core_req_burst == 4) || 
            (AHB_Manager_interface.core_req_burst == 8) || 
            (AHB_Manager_interface.core_req_burst == 16)) begin
            if ((AHB_Manager_interface.core_req_burst * AHB_Manager_interface.core_req_size) > 1024) begin
                HBURST_ref_reg[0] = 1'b0; // Wraping
            end else begin
                HBURST_ref_reg[0] = 1'b1; // Incrementing
            end
        end
    end else begin
        HADDR_ref_reg = 'b0;
    end

    // Set read/write control and prepare write data
    if (AHB_Manager_interface.core_req_opcode == 7'b0000011 || 
        AHB_Manager_interface.core_req_opcode == 7'b0000111) begin
        HWRITE_ref_reg = 0; // Read
    end else if (AHB_Manager_interface.core_req_opcode == 7'b0100011 || 
                 AHB_Manager_interface.core_req_opcode == 7'b0100111) begin
        HWRITE_ref_reg = 1; // Write
        DATA = AHB_Manager_interface.core_req_wdata;
        HWSTRB_ref_reg = AHB_Manager_interface.core_req_strb & active_byte;
        if (Write_Strobes) begin
            case (AHB_Manager_interface.core_req_size)
            3'b000: begin // 8-bit
                active_byte = {{(STRB_WIDTH-1){1'b0}}, 1'b1} << lane_offset;
            end
            3'b001: begin // 16-bit
                active_byte = { { ((STRB_WIDTH>2) ? (STRB_WIDTH-2) : 0) {1'b0} }, 2'b11 } << lane_offset;
            end
            3'b010: begin // 32-bit
                active_byte = { { ((STRB_WIDTH>4) ? (STRB_WIDTH-4) : 0) {1'b0} }, 4'b1111 } << lane_offset;
            end
            3'b011: begin // 64-bit
                active_byte = { { ((STRB_WIDTH>8) ? (STRB_WIDTH-8) : 0) {1'b0} }, 8'hFF } << lane_offset;
            end
            3'b100: begin // 128-bit
                active_byte = { { ((STRB_WIDTH>16) ? (STRB_WIDTH-16) : 0) {1'b0} }, 16'hFFFF } << lane_offset;
            end
            3'b101: begin // 256-bit
                active_byte = { { ((STRB_WIDTH>32) ? (STRB_WIDTH-32) : 0) {1'b0} }, 32'hFFFFFFFF } << lane_offset;
            end
            3'b110: begin // 512-bit
                active_byte = {STRB_WIDTH{1'b1}};
            end
            default: active_byte = {STRB_WIDTH{1'b0}};
        endcase 
        end else begin
            active_byte = 'b0;
        end
        
    end else begin
        DATA = 'b0;
        HWSTRB_ref_reg = 'b0;
        active_byte = 'b0;
    end
endfunction
endmodule