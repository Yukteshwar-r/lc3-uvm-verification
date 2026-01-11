//----------------------------------------------------------------------
// Created with uvmf_gen version 2023.4_2
//----------------------------------------------------------------------
// pragma uvmf custom header begin
// pragma uvmf custom header end
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//     
// DESCRIPTION: 
// This file contains defines and typedefs to be compiled for use in
// the simulation running on the emulator when using Veloce.
//
//----------------------------------------------------------------------
//----------------------------------------------------------------------
//
                                                                               

typedef enum bit[2:0] { READ_MEM        = 3'b000, READ_MEM_INDIRECT = 3'b001, WRITE_MEM       = 3'b010, INIT_STATE      = 3'b100 } mem_state_t;

// pragma uvmf custom additional begin
// pragma uvmf custom additional end

