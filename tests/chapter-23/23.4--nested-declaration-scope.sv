// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/522
// Based on https://github.com/aionhw/xezim-core/issues/498


/*
:name: nested_declaration_scope
:description: nested modules and interfaces are local to the enclosing module
:tags: 23.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module m1(output int o, output int w);
  localparam int K = 4;

  interface bus;
    logic [3:0] x;
  endinterface

  module sub(output int y);
    assign y = K;
  endmodule

  bus b();
  sub s(w);
  assign o = $bits(b.x);
endmodule

module m2(output int o, output int w);
  localparam int K = 9;

  interface bus;
    logic [7:0] x;
  endinterface

  module sub(output int y);
    assign y = K + 1;
  endmodule

  bus b();
  sub s(w);
  assign o = $bits(b.x);
endmodule

module top;
  int o1, w1, o2, w2;

  m1 u1(o1, w1);
  m2 u2(o2, w2);

  initial begin
    #1;
    $display(":assert: ((%0d == 4) and (%0d == 4))", o1, w1);
    $display(":assert: ((%0d == 8) and (%0d == 10))", o2, w2);
  end
endmodule
