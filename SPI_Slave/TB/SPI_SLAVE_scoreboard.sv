class spi_slave_scoreboard extends uvm_scoreboard;
`uvm_component_utils(spi_slave_scoreboard)


function new(string path = "spi_slave_scoreboard", uvm_component parent = null);
super.new(path,parent);
endfunction

uvm_analysis_imp#(spi_slave_sequence_item,spi_slave_scoreboard) sco_imp;


virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);
sco_imp = new("sco_imp",this);
endfunction



virtual function write(spi_slave_sequence_item tr);

//do ur check

endfunction
endclass