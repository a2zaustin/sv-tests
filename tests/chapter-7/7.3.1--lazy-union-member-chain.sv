// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/90
// Based on https://github.com/lazyverilog/LazyVerilog/issues/74
// Based on https://github.com/lazyverilog/LazyVerilog/issues/112


/*
:name: lazy_union_member_chain
:description: member chain through a packed union inside a packed struct
:tags: 7.3.1
:type: simulation elaboration parsing
*/
module top;
  typedef struct packed {
    logic [1:0] rw;
    logic [1:0] priv;
    logic [7:0] address;
  } csr_t;
  typedef union packed {
    logic [11:0] address;
    csr_t        decode;
  } csr_addr_t;
  typedef struct packed {
    logic      valid;
    csr_addr_t csr;
  } req_t;

  req_t r;

  initial begin
    r.valid = 1'b0;
    r.csr.address = 12'h345;
    $display(":assert: (%0d == 0)", r.csr.decode.rw);
    $display(":assert: (%0d == 3)", r.csr.decode.priv);
    $display(":assert: (%0d == 69)", r.csr.decode.address);
    r.csr.decode.rw = 2'd2;
    $display(":assert: ('%h' == 'b45')", r.csr.address);
  end
endmodule
