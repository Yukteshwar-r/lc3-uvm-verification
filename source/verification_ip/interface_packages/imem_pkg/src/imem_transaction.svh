//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: This class defines the variables required for an imem
//    transaction.  Class variables to be displayed in waveform transaction
//    viewing are added to the transaction viewing stream in the add_to_wave
//    function.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
class imem_transaction  extends uvmf_transaction_base;

  `uvm_object_utils( imem_transaction )

  rand instr_type_t instr_type ;
  rand bit [2:0] DR ;
  rand bit [2:0] SR1 ;
  rand bit [2:0] SR2 ;
  rand bit [4:0] IMM5 ;
  rand bit [8:0] PCoffset9 ;
  rand bit [5:0] PCoffset6 ;
  rand bit [2:0] BaseR ;
  rand bit [2:0] NZP ;
  bit [15:0] PC ;
  bit instrmem_rd ;
  rand bit [15:0] Instr_dout ;
  bit complete_instr ;

  //Constraints for the transaction variables:
  constraint unique_c {instr_type dist { ADD := 1, AND := 1, NOT := 1, LD := 1, LDR := 1, LDI := 1, LEA := 1, ST := 1, STR := 1, STI := 1, BR := 1, JMP := 1 };}
  constraint inst_selection {(instr_type == ADD  || instr_type == AND  || instr_type == NOT) -> Instr_dout[11:6] == {DR,SR1};
(instr_type == LD   || instr_type == LDR  || instr_type == LDI  || instr_type == LEA) -> Instr_dout[11:9] == {DR};
(instr_type == ST   || instr_type == STR  || instr_type == STI) -> Instr_dout[11:9] == SR1;
instr_type == BR -> Instr_dout[11:9] == NZP; instr_type == JMP -> Instr_dout[11:9] == 3'b000;}
  constraint inst_selection_2 {(instr_type == ADD  || instr_type == AND) -> Instr_dout[5:0] inside {{3'b000,SR2} , {1,IMM5}}; instr_type == NOT -> Instr_dout[5:0] == 6'b111111; ( instr_type == LD   || instr_type == LDI  || instr_type == LEA  || instr_type == ST   || instr_type == STI  || instr_type == BR )   -> Instr_dout[8:0] == PCoffset9;
( instr_type == LDR  || instr_type == STR )  -> Instr_dout[8:0] == {BaseR,PCoffset6};
instr_type == JMP -> Instr_dout[8:0] == {BaseR,5'b0};}
  constraint opcode_match {Instr_dout[15:12] == instr_type;}

  // pragma uvmf custom class_item_additional begin
  // pragma uvmf custom class_item_additional end

  //*******************************************************************
  //*******************************************************************
  // Macros that define structs and associated functions are
  // located in imem_macros.svh

  //*******************************************************************
  // Monitor macro used by imem_monitor and imem_monitor_bfm
  // This struct is defined in imem_macros.svh
  `imem_MONITOR_STRUCT
    imem_monitor_s imem_monitor_struct;
  //*******************************************************************
  // FUNCTION: to_monitor_struct()
  // This function packs transaction variables into a imem_monitor_s
  // structure.  The function returns the handle to the imem_monitor_struct.
  // This function is defined in imem_macros.svh
  `imem_TO_MONITOR_STRUCT_FUNCTION 
  //*******************************************************************
  // FUNCTION: from_monitor_struct()
  // This function unpacks the struct provided as an argument into transaction 
  // variables of this class.
  // This function is defined in imem_macros.svh
  `imem_FROM_MONITOR_STRUCT_FUNCTION 

  //*******************************************************************
  // Initiator macro used by imem_driver and imem_driver_bfm
  // to communicate initiator driven data to imem_driver_bfm.
  // This struct is defined in imem_macros.svh
  `imem_INITIATOR_STRUCT
    imem_initiator_s imem_initiator_struct;
  //*******************************************************************
  // FUNCTION: to_initiator_struct()
  // This function packs transaction variables into a imem_initiator_s
  // structure.  The function returns the handle to the imem_initiator_struct.
  // This function is defined in imem_macros.svh
  `imem_TO_INITIATOR_STRUCT_FUNCTION  
  //*******************************************************************
  // FUNCTION: from_initiator_struct()
  // This function unpacks the struct provided as an argument into transaction 
  // variables of this class.
  // This function is defined in imem_macros.svh
  `imem_FROM_INITIATOR_STRUCT_FUNCTION 

  //*******************************************************************
  // Responder macro used by imem_driver and imem_driver_bfm
  // to communicate Responder driven data to imem_driver_bfm.
  // This struct is defined in imem_macros.svh
  `imem_RESPONDER_STRUCT
    imem_responder_s imem_responder_struct;
  //*******************************************************************
  // FUNCTION: to_responder_struct()
  // This function packs transaction variables into a imem_responder_s
  // structure.  The function returns the handle to the imem_responder_struct.
  // This function is defined in imem_macros.svh
  `imem_TO_RESPONDER_STRUCT_FUNCTION 
  //*******************************************************************
  // FUNCTION: from_responder_struct()
  // This function unpacks the struct provided as an argument into transaction 
  // variables of this class.
  // This function is defined in imem_macros.svh
  `imem_FROM_RESPONDER_STRUCT_FUNCTION 
  // ****************************************************************************
  // FUNCTION : new()
  // This function is the standard SystemVerilog constructor.
  //
  function new( string name = "" );
    super.new( name );
  endfunction

  // ****************************************************************************
  // FUNCTION: convert2string()
  // This function converts all variables in this class to a single string for 
  // logfile reporting.
  //
  virtual function string convert2string();
    // pragma uvmf custom convert2string begin
    // UVMF_CHANGE_ME : Customize format if desired.
    return $sformatf("instr_type:0x%x DR:0x%x SR1:0x%x SR2:0x%x IMM5:0x%x PCoffset9:0x%x PCoffset6:0x%x BaseR:0x%x NZP:0x%x PC:0x%x instrmem_rd:0x%x Instr_dout:0x%x complete_instr:0x%x ",instr_type,DR,SR1,SR2,IMM5,PCoffset9,PCoffset6,BaseR,NZP,PC,instrmem_rd,Instr_dout,complete_instr);
    // pragma uvmf custom convert2string end
  endfunction

  //*******************************************************************
  // FUNCTION: do_print()
  // This function is automatically called when the .print() function
  // is called on this class.
  //
  virtual function void do_print(uvm_printer printer);
    // pragma uvmf custom do_print begin
    // UVMF_CHANGE_ME : Current contents of do_print allows for the use of UVM 1.1d, 1.2 or P1800.2.
    // Update based on your own printing preference according to your preferred UVM version
    $display(convert2string());
    // pragma uvmf custom do_print end
  endfunction

  //*******************************************************************
  // FUNCTION: do_compare()
  // This function is automatically called when the .compare() function
  // is called on this class.
  //
  virtual function bit do_compare (uvm_object rhs, uvm_comparer comparer);
    imem_transaction  RHS;
    if (!$cast(RHS,rhs)) return 0;
    // pragma uvmf custom do_compare begin
    // UVMF_CHANGE_ME : Eliminate comparison of variables not to be used for compare
    return (super.do_compare(rhs,comparer)
            );
    // pragma uvmf custom do_compare end
  endfunction

  //*******************************************************************
  // FUNCTION: do_copy()
  // This function is automatically called when the .copy() function
  // is called on this class.
  //
  virtual function void do_copy (uvm_object rhs);
    imem_transaction  RHS;
    if(!$cast(RHS,rhs))begin
      `uvm_fatal("CAST","Transaction cast in do_copy() failed!")
    end
    // pragma uvmf custom do_copy begin
    super.do_copy(rhs);
    this.instr_type = RHS.instr_type;
    this.DR = RHS.DR;
    this.SR1 = RHS.SR1;
    this.SR2 = RHS.SR2;
    this.IMM5 = RHS.IMM5;
    this.PCoffset9 = RHS.PCoffset9;
    this.PCoffset6 = RHS.PCoffset6;
    this.BaseR = RHS.BaseR;
    this.NZP = RHS.NZP;
    this.PC = RHS.PC;
    this.instrmem_rd = RHS.instrmem_rd;
    this.Instr_dout = RHS.Instr_dout;
    this.complete_instr = RHS.complete_instr;
    // pragma uvmf custom do_copy end
  endfunction

  // ****************************************************************************
  // FUNCTION: add_to_wave()
  // This function is used to display variables in this class in the waveform 
  // viewer.  The start_time and end_time variables must be set before this 
  // function is called.  If the start_time and end_time variables are not set
  // the transaction will be hidden at 0ns on the waveform display.
  // 
  virtual function void add_to_wave(int transaction_viewing_stream_h);
    `ifdef QUESTA
    if (transaction_view_h == 0) begin
      transaction_view_h = $begin_transaction(transaction_viewing_stream_h,"imem_transaction",start_time);
    end
    super.add_to_wave(transaction_view_h);
    // pragma uvmf custom add_to_wave begin
    // UVMF_CHANGE_ME : Color can be applied to transaction entries based on content, example below
    // case()
    //   1 : $add_color(transaction_view_h,"red");
    //   default : $add_color(transaction_view_h,"grey");
    // endcase
    // UVMF_CHANGE_ME : Eliminate transaction variables not wanted in transaction viewing in the waveform viewer
    $add_attribute(transaction_view_h,instr_type,"instr_type");
    $add_attribute(transaction_view_h,DR,"DR");
    $add_attribute(transaction_view_h,SR1,"SR1");
    $add_attribute(transaction_view_h,SR2,"SR2");
    $add_attribute(transaction_view_h,IMM5,"IMM5");
    $add_attribute(transaction_view_h,PCoffset9,"PCoffset9");
    $add_attribute(transaction_view_h,PCoffset6,"PCoffset6");
    $add_attribute(transaction_view_h,BaseR,"BaseR");
    $add_attribute(transaction_view_h,NZP,"NZP");
    $add_attribute(transaction_view_h,PC,"PC");
    $add_attribute(transaction_view_h,instrmem_rd,"instrmem_rd");
    $add_attribute(transaction_view_h,Instr_dout,"Instr_dout");
    $add_attribute(transaction_view_h,complete_instr,"complete_instr");
    // pragma uvmf custom add_to_wave end
    $end_transaction(transaction_view_h,end_time);
    $free_transaction(transaction_view_h);
    `endif // QUESTA
  endfunction

endclass

// pragma uvmf custom external begin
// pragma uvmf custom external end

