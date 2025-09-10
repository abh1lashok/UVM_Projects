class spi_slave_agent extends uvm_agent;
`uvm_component_utils(spi_slave_agent)


function new(string path = "spi_slave_agent", uvm_component parent = null);
super.new(path,parent);
endfunction

spi_slave_driver drv;
spi_slave_monitor mon;
uvm_sequencer#(spi_slave_sequence_item) seqr;


virtual function void build_phase(uvm_phase phase);
super.build_phase(phase);

drv = spi_slave_driver::type_id::create("drv",this);
mon = spi_slave_monitor::type_id::create("mon",this);
seqr = uvm_sequencer#(spi_slave_sequence_item)::type_id::create("seqr",this);


endfunction 



virtual function void connect_phase(uvm_phase phase);
super.connect_phase(phase);
drv.seq_item_port.connect(seqr.seq_item_export);
endfunction




endclass