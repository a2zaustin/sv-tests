// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1129
// Based on https://github.com/aionhw/xezim/issues/1130
// Based on https://github.com/aionhw/xezim-core/issues/613


/*
:name: class_module_parameter_argument
:description: each module instance specializes a class with its own parameter value
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package pkg;
  class ones #(int W = 2);
    static function int count();
      logic [W-1:0] x;
      x = '1;
      return $countones(x);
    endfunction
  endclass
endpackage

module child #(parameter int N = 1) (output int a, output int b);
  class holder;
    logic [N-1:0] x;
  endclass

  holder h;

  initial begin
    h = new;
    h.x = '1;
    a = $countones(h.x);
    b = pkg::ones #(N)::count();
  end
endmodule

module top;
  int a3, b3, a5, b5;

  child #(3) u3(.a(a3), .b(b3));
  child #(5) u5(.a(a5), .b(b5));

  initial begin
    #1;
    $display(":assert: (%0d == 3)", a3);
    $display(":assert: (%0d == 3)", b3);
    $display(":assert: (%0d == 5)", a5);
    $display(":assert: (%0d == 5)", b5);
  end
endmodule
