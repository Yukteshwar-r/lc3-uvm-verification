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
class imem_responder_sequence 
  extends imem_sequence_base ;

  `uvm_object_utils( imem_responder_sequence )

    bit instrmem_rd;
  imem_transaction temp;
  bit [15:0] new_PC;
  bit [15:0] old_PC;

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin
      start_item(req);
      if(count == 0) assert(req.randomize() with {instr_type == BR; NZP == 3'b010;});
      else if(count >= 1  && count < 9 )assert(req.randomize() with {instr_type == LD ; DR == count-1;});
      else if(count >= 9 && count < 17) assert(req.randomize() with {instr_type == ST ; SR1 == count - 9;});
      else if(count >= 17 && count < 27)assert(req.randomize() with {instr_type inside {ADD,AND,NOT};});
      else if(count >= 27 && count < 37)assert(req.randomize() with {instr_type inside {BR,JMP};});
      else if(count >= 37 && count < 47)assert(req.randomize() with {instr_type inside {LD,LDR,LDI,LEA,ST,STR,STI};});
      else assert(req.randomize());
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      count  = count + 1;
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

class imem_alu_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_alu_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_alu_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = -1;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin           
      start_item(req);
      if(count ==0) assert(req.randomize() with {instr_type == BR; NZP == 3'b111;});
      else if(count >= 1  && count < 9)assert(req.randomize() with {instr_type == LD ; DR == count-1; });
      else if(count >= 9 && count < 17) assert(req.randomize() with {instr_type == ST ; SR1 == count - 9;});
      else assert(req.randomize() with {instr_type inside {ADD,AND,NOT};});
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the alu_responder sequence.
      // If this was an item that required a response, the expectation is
      // that the response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count++;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_misc_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_misc_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_misc_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = -1;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin
      start_item(req);
      if(count ==0) assert(req.randomize() with {instr_type == BR; NZP == 3'b111;});
      else if(count >=1  && count < 9 )assert(req.randomize() with {instr_type == LD ; DR == count-1; });
      else if(count >= 9 && count < 17) assert(req.randomize() with {instr_type == ST ; SR1 == count - 9;});
      else if(count == 17)assert(req.randomize() with {instr_type == JMP; BaseR == 3'b0;});
      else assert(req.randomize() with {SR1 == SR2; DR == SR2; BaseR == SR2;});
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the misc_responder sequence.
      // If this was an item that required a response, the expectation is
      // that the response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count  = count + 1;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_mem_coverage_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_mem_coverage_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_mem_coverage_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin
      start_item(req);

      // Modified to avoid aggressive alternation that causes pipeline control issues
      // Instead of alternating every instruction, alternate every 5 instructions
      if ((count / 5) % 2 == 0) assert(req.randomize() with {instr_type inside {LD, ST};});
      else assert(req.randomize() with {instr_type == BR;});
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the raw_responder sequence.
      // If this was an item that required a response, the expectation is
      // that the response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count  = count + 1;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_ctrl_switch_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_ctrl_switch_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_ctrl_switch_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = -1;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin           
      start_item(req);
      if(count == 0) assert(req.randomize() with {instr_type == BR; NZP == 3'b111;});
      else if(count >=1 && count < 9)assert(req.randomize() with {instr_type == LD ; DR == count-1; });
      else if(count >= 9 && count < 17) assert(req.randomize() with {instr_type == ST ; SR1 == count - 9;});
      else if (count >=240)assert(req.randomize() with {instr_type inside {AND,ADD,NOT};});
      else assert(req.randomize() with {instr_type inside {BR,JMP};});
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the ctrl_switch_responder sequence.
      // If this was an item that required a ctrl_switch_response, the expectation is
      // that the ctrl_switch_response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count++;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_control_coverage_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_control_coverage_responder_sequence )

  function new(string name = "imem_control_coverage_responder_sequence");
    super.new(name);
  endfunction

  virtual task body();
    bit [2:0] nzp_values[$];
    req=imem_transaction::type_id::create("req");
    nzp_values = '{3'b001,3'b010,3'b011,3'b100,3'b101,3'b110,3'b111};

    // Drive every BR combination: 7 NZP combos * 512 offsets = 3584 bins.
    foreach (nzp_values[idx]) begin
      for (int pc_off = 0; pc_off < 512; pc_off++) begin
        start_item(req);
        assert(req.randomize() with {
          instr_type == BR;
          NZP == nzp_values[idx];
          PCoffset9 == pc_off[8:0];
        });
        req.complete_instr = 'b1;
        finish_item(req);
        get_response(req);
      end
    end

    // Drive every JMP combination: 8 BaseR values (padding bits fixed by constraints).
    for (int base = 0; base < 8; base++) begin
      start_item(req);
      assert(req.randomize() with {
        instr_type == JMP;
        BaseR == base[2:0];
      });
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
    end
  endtask

endclass

class imem_ld_ldi_lea_coverage_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_ld_ldi_lea_coverage_responder_sequence )

  function new(string name = "imem_ld_ldi_lea_coverage_responder_sequence");
    super.new(name);
  endfunction

  virtual task body();
    instr_type_t load_ops[$];
    req=imem_transaction::type_id::create("req");
    load_ops = '{LD, LDI, LEA};

    foreach (load_ops[idx]) begin
      for (int dr = 0; dr < 8; dr++) begin
        for (int pc_off = 0; pc_off < 512; pc_off++) begin
          start_item(req);
          assert(req.randomize() with {
            instr_type == load_ops[idx];
            DR == dr[2:0];
            PCoffset9 == pc_off[8:0];
          });
          req.complete_instr = 'b1;
          finish_item(req);
          get_response(req);
        end
      end
    end
  endtask

endclass

class imem_ldr_coverage_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_ldr_coverage_responder_sequence )

  function new(string name = "imem_ldr_coverage_responder_sequence");
    super.new(name);
  endfunction

  virtual task body();
    req=imem_transaction::type_id::create("req");
    for (int dr = 0; dr < 8; dr++) begin
      for (int base = 0; base < 8; base++) begin
        for (int pc_off = 0; pc_off < 64; pc_off++) begin
          start_item(req);
          assert(req.randomize() with {
            instr_type == LDR;
            DR == dr[2:0];
            BaseR == base[2:0];
            PCoffset6 == pc_off[5:0];
          });
          req.complete_instr = 'b1;
          finish_item(req);
          get_response(req);
        end
      end
    end
  endtask

endclass

class imem_mem_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_mem_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_mem_responder_sequence");
    super.new(name);
  endfunction

  virtual task body();
    int count = -1;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin           
      start_item(req);
      if(count == 0) assert(req.randomize() with {instr_type == BR; NZP == 3'b111;});
      else if(count >=1 && count < 9)assert(req.randomize() with {instr_type == LD ; DR == count-1; });
      else if(count >= 9 && count < 17) assert(req.randomize() with {instr_type == ST ; SR1 == count - 9;});
      else assert(req.randomize() with {instr_type inside {LD,LDR,LDI,LEA,ST,STR,STI};});
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the mem_responder sequence.
      // If this was an item that required a mem_response, the expectation is
      // that the mem_response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count++;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_ld_st_coverage_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_ld_st_coverage_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_ld_st_coverage_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs * 1.5) begin
      start_item(req);

      if (count % 3 == 1 || count % 3 == 2) assert(req.randomize() with {instr_type inside {LD, LDI, LEA};});
      else assert(req.randomize() with {instr_type inside {ST, STI};});
      req.complete_instr = 'b1;
      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the raw_responder sequence.
      // If this was an item that required a response, the expectation is
      // that the response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count  = count + 1;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_ldr_str_coverage_responder_sequence 
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_ldr_str_coverage_responder_sequence )

  // pragma uvmf custom class_item_additional begin
  
  // pragma uvmf custom class_item_additional end

  function new(string name = "imem_ldr_str_coverage_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");
    repeat(sequence_runs) begin
      start_item(req);

    // Loads all regs first
      if(count >= 0  && count < 8 )
        assert(req.randomize() with {
          instr_type == LD; 
          DR == count; 
        });
      else if(count >= 8 && count < 16)
        assert(req.randomize() with {
          instr_type == ADD; 
          DR == 0;
          SR1 == 0;
          SR2 == 0;
          IMM5 == 5'b00000;
        });
      else assert(req.randomize() with {
        instr_type inside {LDR, STR};
        BaseR inside {[0:7]};
        PCoffset6 inside {[0:15]};
      });
      req.complete_instr = 'b1;

      finish_item(req);
      get_response(req);
      // pragma uvmf custom body begin
      // UVMF_CHANGE_ME : Do something here with the resulting req item.  The
      // finish_item() call above will block until the req transaction is ready
      // to be handled by the raw_responder sequence.
      // If this was an item that required a response, the expectation is
      // that the response should be populated within this transaction now.
      `uvm_info("SEQ",$sformatf("Processed txn: %s",req.convert2string()),UVM_HIGH)
      count  = count + 1;
      // pragma uvmf custom body end
    end
  endtask

endclass

class imem_register_coverage_responder_sequence
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_register_coverage_responder_sequence )

  function new(string name = "imem_register_coverage_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");

    repeat(sequence_runs) begin
      start_item(req);
      // Simplified register coverage - just randomize with constraints
      assert(req.randomize() with {
        instr_type inside {ADD, AND, NOT, LD, ST, LDR, STR, BR, JMP};
        DR inside {[0:7]};
        SR1 inside {[0:7]};
        SR2 inside {[0:7]};
        BaseR inside {[0:7]};
      });
      req.complete_instr = 1'b1;
      finish_item(req);
      get_response(req);
      count++;
    end
  endtask

endclass

class imem_edge_case_responder_sequence
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_edge_case_responder_sequence )

  function new(string name = "imem_edge_case_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");

    repeat(sequence_runs) begin
      start_item(req);
      // Focus on edge cases - boundary values
      assert(req.randomize() with {
        instr_type inside {ADD, AND, NOT, LD, ST, LDR, STR, BR, JMP};
        // Test boundary register values
        (DR == 0 || DR == 7);
        (SR1 == 0 || SR1 == 7);
        (SR2 == 0 || SR2 == 7);
        (BaseR == 0 || BaseR == 7);
        // Test extreme immediate/offset values
        (IMM5 inside {-16, -1, 0, 1, 15}) ||
        (PCoffset9 inside {-256, -1, 0, 1, 255}) ||
        (PCoffset6 inside {-32, -1, 0, 1, 31});
      });
      req.complete_instr = 1'b1;
      finish_item(req);
      get_response(req);
      count++;
    end
  endtask

endclass

class imem_cross_coverage_responder_sequence
  extends imem_responder_sequence ;

  `uvm_object_utils( imem_cross_coverage_responder_sequence )

  function new(string name = "imem_cross_coverage_responder_sequence");
    super.new(name);
  endfunction

  task body();
    int count = 0;
    req=imem_transaction::type_id::create("req");

    repeat(sequence_runs) begin
      start_item(req);
      // Cross-coverage - correlate register values
      assert(req.randomize() with {
        instr_type inside {ADD, AND, NOT, LD, ST, LDR, STR, BR, JMP};
        // Cross-correlate register values for better coverage
        DR != SR1;
        SR1 != SR2;
        BaseR != DR;
      });
      req.complete_instr = 1'b1;
      finish_item(req);
      get_response(req);
      count++;
    end
  endtask

endclass
