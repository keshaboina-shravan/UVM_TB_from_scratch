class mem_sequence extends uvm_sequence#(mem_seq_item);

`uvm_object_utils(mem_sequence)

function new (string name = "mem_seq_item");
  super.new(name);
endfunction
/// task 
task body();  
  mem_seq_item seq_item;
  
 
  begin
    /// create the object
    seq_item = mem_seq_item::type_id::create("seq_item");
    
    ////  1 . wait for grant from the sequencer
    wait_for_grant();
    ////   2 . randomizee     
    seq_item.randomize();
    ////  3 . send  req  
    send_request(seq_item);
    //// 4 .wait for  item done 
    wait_for_item_done();
    
  end
endtask 




endclass