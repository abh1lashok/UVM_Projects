import uvm_pkg::*
`include "uvm_macros.svh"


class spi_slave_monitor extends uvm_monitor;
`uvm_component_utils(spi_slave_monitor)


function new(string path = "spi_slave_monitor", uvm_component parent = null);
super.new(path, parent);
endfunction

spi_slave_sequence_item tr;
virtual spi_slave_if dut_if;

uvm_analysis_port#(spi_slave_sequence_item) mon_ap;

virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    tr = spi_slave_sequence_item::type_id::create("tr");
    if(!uvm_config_db#(virtual spi_slave_if)::get(this,"*","dut_if",dut_if)) `uvm_info("MON","Interface not connected",UVM_NONE);
    mon_ap = new("mon_ap",this);
endfunction


virtual task run_phase(uvm_phase phase);
    forever begin

    //monitor
    end
endtask



endclass