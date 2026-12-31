// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/37
// Based on https://github.com/lazyverilog/LazyVerilog/issues/48
// Based on https://github.com/lazyverilog/LazyVerilog/issues/83


/*
:name: lazy_wildcard_import_kinds
:description: types, enum labels, parameters, functions and classes used through a wildcard import
:tags: 26.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package common_pkg;
  typedef int my_int_t;
  typedef enum int {RED, GREEN} color_e;
  localparam int WIDTH = 8;
  function automatic my_int_t triple(my_int_t v);
    return 3 * v;
  endfunction
  class counter;
    int total = 0;
    task step(int by);
      total += by;
    endtask
  endclass
endpackage

module top;
  import common_pkg::*;
  my_int_t x;
  color_e c;
  logic [WIDTH-1:0] bus;
  counter h;

  initial begin
    x = triple(5);
    c = GREEN;
    h = new;
    h.step(3);
    $display(":assert: (%0d == 15)", x);
    $display(":assert: (%0d == 1)", c);
    $display(":assert: (%0d == 8)", $bits(bus));
    $display(":assert: (%0d == 3)", h.total);
  end
endmodule
