////////////////////////////////////////////////////////////////////////////////
//Name: Abdelrahman Mohamed Ragab 
// Module-Name: AHB_Manager_top
////////////////////////////////////////////////////////////////////////////////

import uvm_pkg::*;
import AHB_Manager_test_pkg::*;
`include "uvm_macros.svh";

module AHB_Manager_top ();

bit clk;

initial begin
    clk <= 0;

    forever begin
        #50;
        clk <= !clk;
    end
end

AHB_interface AHB_interface (clk);

AHB_Manager AHB_Manager (AHB_interface);

AHB_Manager_golden_reference AHB_Manager_golden_reference (AHB_interface);

bind AHB_Manager AHB_Manager_assertions AHB_Manager_assertions (AHB_Manager_interface);

initial begin
    uvm_config_db #(virtual AHB_interface)::set(null,"*","int",AHB_interface);
    run_test("AHB_Manager_test_class");
end
endmodule



