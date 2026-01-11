//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This class can be used to provide stimulus when an interface
//              has been configured to run in a responder mode. It
//              will never finish by default, always going back to the driver
//              and driver BFM for the next transaction with which to respond.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class dmem_responder_sequence #(
      int MEM_ADDR_WIDTH = 16,
      int MEM_DATA_WIDTH = 16
      )

  extends dmem_sequence_base #(
      .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
      .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
      )
;

  `uvm_object_param_utils( dmem_responder_sequence #(
                           MEM_ADDR_WIDTH,
                           MEM_DATA_WIDTH
                           )
)

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  bit Data_rd;

  function new(string name = "dmem_responder_sequence");
    super.new(name);
    Data_rd = 1'b0;
  endfunction

  task body();
    req=dmem_transaction#(
                .MEM_ADDR_WIDTH(MEM_ADDR_WIDTH),
                .MEM_DATA_WIDTH(MEM_DATA_WIDTH)
                )
::type_id::create("req");
    forever begin
      start_item(req);
      if(Data_rd)begin
        if(!req.randomize()) `uvm_fatal("SEQ", "dmem_random_sequence::body()-dmem_transaction randomization failed")
      end
      req.complete_data = 'b1;
      finish_item(req);
      get_response(req);
      Data_rd = req.Data_rd;
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the responder sequence.
      // If this was an item that required a response, the expectation is
      // that the response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      // pragma uvmf custom body end
    end
  endtask

endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end

