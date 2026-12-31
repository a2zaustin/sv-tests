// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/46
// Based on https://github.com/lazyverilog/LazyVerilog/issues/52
// Based on https://github.com/lazyverilog/LazyVerilog/issues/55


/*
:name: lazy_macro_generated_typedef
:description: static method called through a typedef that a macro declares in each class
:tags: 8.23
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define OBJECT_UTILS(T) \
  typedef registry #(T) type_id;

class registry #(type T = int);
  static int made = 0;
  static function T create();
    T obj;
    obj = new;
    made++;
    return obj;
  endfunction
endclass

class packet;
  `OBJECT_UTILS(packet)
  int id = 7;
endclass

class frame;
  `OBJECT_UTILS(frame)
  int id = 9;
endclass

module top;
  initial begin
    packet p;
    frame f;
    p = packet::type_id::create();
    f = frame::type_id::create();
    f = frame::type_id::create();
    $display(":assert: (%0d == 7)", p.id);
    $display(":assert: (%0d == 9)", f.id);
    $display(":assert: (%0d == 1)", packet::type_id::made);
    $display(":assert: (%0d == 2)", registry #(frame)::made);
  end
endmodule
