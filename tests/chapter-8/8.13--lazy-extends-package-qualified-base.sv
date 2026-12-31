// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/33
// Based on https://github.com/lazyverilog/LazyVerilog/issues/34
// Based on https://github.com/lazyverilog/LazyVerilog/issues/43


/*
:name: lazy_extends_package_qualified_base
:description: class that extends a specialization of a class named with its package
:tags: 8.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package cfg_pkg;
  class base_cfg #(int W = 8);
    logic [W-1:0] mask = '1;
    int depth = 2;
    function int width();
      return W;
    endfunction
  endclass
endpackage

class child_cfg extends cfg_pkg::base_cfg #(16);
  int extra = 3;
  function int total();
    return depth + extra + width();
  endfunction
endclass

module top;
  initial begin
    child_cfg c;
    cfg_pkg::base_cfg #(4) b;
    c = new;
    b = new;
    $display(":assert: (%0d == 21)", c.total());
    $display(":assert: (%0d == 65535)", c.mask);
    $display(":assert: (%0d == 4)", b.width());
  end
endmodule
