class spi_slave_env extends uvm_env;
`uvm_component_utils(spi_slave_env)


function new(string path = "spi_slave env", uvm_component parent = null);
super.new(path, parent);
endfunction

spi_slave_agent agent;
spi_slave_scoreboard sco;

virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);   
    sco = spi_slave_scoreboard::type_id::create("sco", this);
    agent = spi_slave_agent::type_id::create("agent",this);
endfunction

virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agent.mon.mon_ap.connect(sco.sco_imp);
endfunction

endclass