////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Slave_Interconnect_top
////////////////////////////////////////////////////////////////////////////////

import uvm_pkg::*;
import AHB_Slave_Interconnect_test_pkg::*;
`include "uvm_macros.svh";

module AHB_Slave_Interconnect_top ();

bit clk;

initial begin
    clk <= 0;

    forever begin
        #50;
        clk <= !clk;
    end
end

AHB_interface AHB_interface (clk);

AHB_Slave_Interconnect_wrapper AHB_Slave_Interconnect_wrapper (AHB_interface);

AHB_Slave_Interconnect_wrapper_golden_reference AHB_Slave_Interconnect_wrapper_golden_reference (AHB_interface);

bind AHB_Slave_Interconnect_wrapper AHB_Slave_Interconnect_assertions AHB_Slave_Interconnect_assertions (AHB_Slave_Interconnect_wrapper_interface);

initial begin
    uvm_config_db #(virtual AHB_interface)::set(null,"*","int",AHB_interface);
    run_test("AHB_Slave_Interconnect_test_class");
end


endmodule