////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: memory
////////////////////////////////////////////////////////////////////////////////

// Memory module: Provides a simple byte-addressable memory with read/write capabilities.
module memory # (
    parameter MEM_SIZE = 1024,          // 1KB memory size
    parameter ADDR_WIDTH = 32,          // Address bus width
    parameter DATA_WIDTH = 32,          // Data bus width for transactions
    parameter STRB_WIDTH = DATA_WIDTH/8,  // Write strobe width (one bit per byte)
    parameter BASE_ADDR             // Base address of the memory
) (
    input clk,                        // Clock signal
    input rst_n,                      // Active-low reset signal
    input [ADDR_WIDTH-1:0] addr,        // Memory address for access
    input [DATA_WIDTH-1:0] wdata,       // Data to be written on a write operation
    input [STRB_WIDTH-1:0] wstrb,       // Write strobe signals to select valid bytes
    input write_en,                   // Write enable signal
    input read_en,                    // Read enable signal
    output logic [DATA_WIDTH-1:0] rdata,  // Read data output (DATA_WIDTH+1 bits as defined)
    output logic ready                // Ready signal indicating end of operation
); 
    // Declare memory storage as an array of 8-bit elements.
    logic [7:0] mem [BASE_ADDR:(BASE_ADDR+MEM_SIZE)-1];

    logic wr_en;
    logic rd_en;

    // Write operation: On a positive clock edge, if write_en is asserted,
    // update each byte of the target word according to the write strobe.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset: Initialize memory to zero.
            for (int i = BASE_ADDR; i < BASE_ADDR+MEM_SIZE; i++) begin
                mem[i] <= 8'b0;
            end
            wr_en <= 1'b0;
        end else if (write_en) begin
                // Write each active byte based on the strobe signal.
                for (int i = 0; i < STRB_WIDTH; i++) begin
                    mem[addr+i] <= wdata[i*8 +: 8];
                end
                wr_en <= 1'b1;  // Indicate write completion.
            end else begin
            wr_en <= 1'b0;  // No write operation; ready remains low.
        end
    end

    // Read operation: On a positive clock edge, if read_en is asserted,
    // concatenate 4 bytes from consecutive memory locations to form a word.
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset: Clear the read data.
            rdata <= 32'b0;
            rd_en <= 1'b0;
        end else if (read_en) begin
            // Concatenate memory bytes (little-endian order).
            rdata <= {mem[addr+3],
                      mem[addr+2],
                      mem[addr+1],
                      mem[addr]};
            rd_en <= 1'b1;  // Signal that read data is valid.
        end else begin
            rd_en <= 1'b0;  // No read operation; ready remains low.
        end
    end

    assign ready = wr_en || rd_en;


    
endmodule