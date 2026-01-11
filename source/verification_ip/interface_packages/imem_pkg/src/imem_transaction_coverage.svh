//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This class records imem transaction information using
//       a covergroup named imem_transaction_cg.  An instance of this
//       coverage component is instantiated in the uvmf_parameterized_agent
//       if the has_coverage flag is set.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class imem_transaction_coverage  extends uvm_subscriber #(.T(imem_transaction ));

  `uvm_component_utils( imem_transaction_coverage )

  T coverage_trans;

  // pragma uvmf custom class_item_additional begin
  T t_cov;
  // Alias to match completed project's field name
  bit [15:0] instruction;
  // pragma uvmf custom class_item_additional end
  
  // ****************************************************************************
  covergroup imem_transaction_cg;
    // pragma uvmf custom covergroup begin
    // UVMF_CHANGE_ME : Add coverage bins, crosses, exclusions, etc. according to coverage needs.
    option.auto_bin_max=1024;
    option.per_instance=1;
    instr_type: coverpoint coverage_trans.instr_type;
    DR: coverpoint coverage_trans.DR;
    SR1: coverpoint coverage_trans.SR1;
    SR2: coverpoint coverage_trans.SR2;
    IMM5: coverpoint coverage_trans.IMM5;
    PCoffset9: coverpoint coverage_trans.PCoffset9;
    PCoffset6: coverpoint coverage_trans.PCoffset6;
    BaseR: coverpoint coverage_trans.BaseR;
    NZP: coverpoint coverage_trans.NZP;
    PC: coverpoint coverage_trans.PC;
    instrmem_rd: coverpoint coverage_trans.instrmem_rd;
    Instr_dout: coverpoint coverage_trans.Instr_dout;
    complete_instr: coverpoint coverage_trans.complete_instr;
    // pragma uvmf custom covergroup end
  endgroup

covergroup add_and_ops_cg;
   option.auto_bin_max=1024;
   option.per_instance=1;
   // 2 Ops in question
   cp_imm_alu_ops : coverpoint instruction[15:12] {
                     bins add_type = {ADD};
                     bins and_type = {AND};
   }

   // Immediate bit for Immediate Ops
   cp_imm_alu_ops_imm_bit : coverpoint instruction[5] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins imm = {1'b1};
   }
   
   // Immediate bit for Register Ops
   cp_reg_alu_ops_imm_bit : coverpoint instruction[5] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins register = {1'b0};
   }

   // DST for both op types
   cp_alu_ops_dr : coverpoint instruction[11:9] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins dst[] = {[3'h0:3'h7]};
   }

   // SR1 for both op types
   cp_imm_alu_ops_sr1 : coverpoint instruction[8:6] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins src[] = {[3'h0:3'h7]};
   }

   // SR2 for register op type
   cp_imm_alu_ops_sr2 : coverpoint instruction[2:0] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins src[] = {[3'h0:3'h7]};
   }

   // Padding for register op types
   cp_reg_alu_ops_padding : coverpoint instruction[4:3] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins padding = {2'b00};
   }

   // Immediate value for immediate op types
   cp_imm_alu_ops_imm_val : coverpoint instruction[4:0] iff(instruction[15:12] == ADD || instruction[15:12] == AND) {
                  bins imm_val[] = {[5'd0:5'd31]};
   }

   // Cross checking to see if imm versions of ADD/AND have been sampled
   cross_imm_alu_ops : cross cp_imm_alu_ops, cp_alu_ops_dr, cp_imm_alu_ops_sr1, cp_imm_alu_ops_imm_bit, cp_imm_alu_ops_imm_val;

   // Cross checking to see all add reg values
   cross_reg_alu_ops : cross cp_imm_alu_ops, cp_alu_ops_dr, cp_imm_alu_ops_sr1, cp_reg_alu_ops_imm_bit, cp_reg_alu_ops_padding, cp_imm_alu_ops_sr2;

endgroup

covergroup not_cg;
   option.auto_bin_max=1024;
   option.per_instance=1;
   // NOT
   cp_not_op : coverpoint instruction[15:12] {
      bins not_type = {NOT};
   }

   // DST 
   cp_not_op_dr : coverpoint instruction[11:9] iff(instruction[15:12] == NOT) {
                  bins dst[] = {[3'h0:3'h7]};
   } 

   // SR1
   cp_not_op_sr1 : coverpoint instruction[8:6] iff(instruction[15:12] == NOT) {
                  bins src[] = {[3'h0:3'h7]};
   }

   // Padding
   cp_not_op_padding : coverpoint instruction[5:0] iff(instruction[15:12] == NOT) {
                     bins padding = {6'd63};
   }

   // Cross checking to sample all possible NOT ops
   cross_not_ops : cross cp_not_op, cp_not_op_dr, cp_not_op_sr1, cp_not_op_padding;

endgroup

covergroup loads_cg;
   option.auto_bin_max=1024;
   option.per_instance=1;

   // LD, LDI, LEA opcodes
   cp_ld_ldi_lea_ops : coverpoint instruction[15:12] {
      bins ld_type = {LD};
      bins ldi_type = {LDI};
      bins lea_type = {LEA};
   }

   // LDR opcode
   cp_ldr_op : coverpoint instruction[15:12] {
      bins ldr_type = {LDR};
   }

   // DR for all opcodes
   cp_loads_dr : coverpoint instruction[11:9] iff(instruction[15:12] == LD || instruction[15:12] == LDI || instruction[15:12] == LEA || instruction[15:12] == LDR) {
      bins dr[] = {[3'd0:3'd7]};
   }

   // BaseR for LDR
   cp_ldr_base_r : coverpoint instruction[8:6] iff(instruction[15:12] == LDR) {
      bins base_r[] = {[3'd0:3'd7]};
   }

   // PC offset 9 for LD, LDI, LEA
   cp_pc_offset_9 : coverpoint instruction[8:0] iff(instruction[15:12] == LD || instruction[15:12] == LDI || instruction[15:12] == LEA) {
      bins pc_offset_9[] = {[9'd0 : 9'd511]};
   }

   // PC offset 6 for LDR
   cp_pc_offset_6 : coverpoint instruction[5:0] iff(instruction[15:12] == LDR) {
      bins pc_offset_6[] = {[6'd0:6'd63]};
   }

   // Cross checking to sample all possible LD, LDI, LEA ops
   cross_ld_ldi_lea_ops : cross cp_ld_ldi_lea_ops, cp_loads_dr, cp_pc_offset_9;

   // Cross checking to sample all possible LDR ops
   cross_ldr_ops : cross cp_ldr_op, cp_loads_dr, cp_ldr_base_r, cp_pc_offset_6;

endgroup

covergroup stores_cg;
   option.auto_bin_max=1024;
   option.per_instance=1;

   // ST & STI opcodes
   cp_st_sti_ops : coverpoint instruction[15:12] {
      bins st_type = {ST};
      bins sti_type = {STI};
   }

   // STR opcode
   cp_str_op : coverpoint instruction[15:12] {
      bins str_type = {STR};
   }

   // SR for all opcodes
   cp_stores_sr : coverpoint instruction[11:9] iff(instruction[15:12] == ST || instruction[15:12] == STI || instruction[15:12] == STR) {
      bins sr[] = {[3'd0:3'd7]};
   }

   // BaseR for STR
   cp_str_base_r : coverpoint instruction[8:6] iff(instruction[15:12] == STR) {
      bins base_r[] = {[3'd0:3'd7]};
   }

   // PC offset 9 for ST, STI
   cp_st_sti_offset_9 : coverpoint instruction[8:0] iff(instruction[15:12] == ST || instruction[15:12] == STI) {
      bins pc_offset_9[] = {[9'd0:9'd511]};
   }

   // PC offset 6 for STR
   cp_str_offset_6 : coverpoint instruction[5:0] iff(instruction[15:12] == STR) {
      bins pc_offset_6[] = {[6'd0:6'd63]};
   }

   // Cross checking to sample all possible ST, STI ops
   cross_st_sti_ops : cross cp_st_sti_ops, cp_stores_sr, cp_st_sti_offset_9;

   // Cross checking to sample all possible STR ops
   cross_str_ops : cross cp_str_op, cp_stores_sr, cp_str_base_r, cp_str_offset_6;

endgroup

covergroup control_cg;
   option.auto_bin_max=1024;
   option.per_instance=1;

   // BR opcode
   cp_br_op : coverpoint instruction[15:12] {
      bins br_type = {BR};
   }

   // JMP opcode
   cp_jmp_op : coverpoint instruction[15:12] {
      bins jmp_type = {JMP};
   }

   // NZP for BR
   cp_nzp : coverpoint instruction[11:9] iff(instruction[15:12] == BR) {
      bins BRZ   = {3'b010};
      bins BRNP  = {3'b101};
      bins BRP   = {3'b001};
      bins BRZP  = {3'b011};
      bins BRN   = {3'b100};
      bins BRNZ  = {3'b110};
      bins BRNZP = {3'b111};
   }

   // 3-bit padding for JMP
   cp_jmp_padding_3 : coverpoint instruction[11:9] iff(instruction[15:12] == JMP) {
      bins padding = {3'b000};
   }

   // Pc offset 9 for BR
   cp_br_pc_offset_9 : coverpoint instruction[8:0] iff(instruction[15:12] == BR) {
      bins pc_offset_9[] = {[9'd0:9'd511]};
   }

   // Base R for JMP
   cp_jmp_base_r : coverpoint instruction[8:6] iff(instruction[15:12] == JMP) {
      bins base_r[] = {[3'd0:3'd7]};
   }

   // 6-bit padding for JMP
   cp_jmp_padding_6 : coverpoint instruction[5:0] iff(instruction[15:12] == JMP) {
      bins padding = {6'b000000};
   }

   // Cross checking to sample all possible BR ops
   cross_br_ops : cross cp_br_op, cp_nzp, cp_br_pc_offset_9;

   // Cross checking to sample all possible JMP ops
   cross_jmp_ops : cross cp_jmp_op, cp_jmp_padding_3, cp_jmp_base_r, cp_jmp_padding_6;

endgroup

  // ****************************************************************************
  // FUNCTION : new()
  // This function is the standard SystemVerilog constructor.
  //
  function new(string name="", uvm_component parent=null);
    super.new(name,parent);
    imem_transaction_cg=new;
    add_and_ops_cg=new;
    not_cg=new;
    loads_cg=new;
    stores_cg=new;
    control_cg=new;
  endfunction

  // ****************************************************************************
  // FUNCTION : build_phase()
  // This function is the standard UVM build_phase.
  //
  function void build_phase(uvm_phase phase);
    imem_transaction_cg.set_inst_name($sformatf("imem_transaction_cg_%s",get_full_name()));
    add_and_ops_cg.set_inst_name($sformatf("add_and_ops_cg%s",get_full_name()));
    not_cg.set_inst_name($sformatf("not_cg%s",get_full_name()));
    loads_cg.set_inst_name($sformatf("loads_cg%s",get_full_name()));
    stores_cg.set_inst_name($sformatf("stores_cg%s",get_full_name()));
    control_cg.set_inst_name($sformatf("control_cg%s",get_full_name()));
  endfunction

  // ****************************************************************************
  // FUNCTION: write (T t)
  // This function is automatically executed when a transaction arrives on the
  // analysis_export.  It copies values from the variables in the transaction 
  // to local variables used to collect functional coverage.  
  //
  virtual function void write (T t);
    `uvm_info("COV","Received transaction",UVM_HIGH);
    coverage_trans = t;
    t_cov = t;
    // Set instruction alias to match Instr_dout for compatibility with completed project
    instruction = t.Instr_dout;
    imem_transaction_cg.sample();
    add_and_ops_cg.sample();
    not_cg.sample();
    loads_cg.sample();
    stores_cg.sample();
    control_cg.sample();
  endfunction

endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end

