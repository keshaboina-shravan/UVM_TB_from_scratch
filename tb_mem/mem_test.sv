`include "mem_env.sv"
class mem_test extends uvm_test;
  // register to factory 
  `uvm_component_utils(mem_test) //factoryregistratio
  
    
// standard  construcetor 
  function new(string name ,uvm_component parent);
    super.new(name, parent);
  endfunction
  
  mem_env env;
  
  
  // phases    
  ///////////////////// Build phase /////////////////////
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  
   /////// creating the object using factory method 
    env = mem_env::type_id::create("env",this);  
    
  endfunction
  
//////////////////////// end of eloboration phase /////////////////
  
  function void end_of_elaboration;
    print();
  endfunction

  
endclass