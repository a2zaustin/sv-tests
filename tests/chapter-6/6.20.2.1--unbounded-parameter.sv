// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: unbounded_parameter
:description: a parameter with the value $ is detected by $isunbounded in a generate condition
:tags: 6.20.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(parameter int MAX = 4) (output int o);
  if ($isunbounded(MAX)) begin : gen
    assign o = 1;
  end else begin : gen
    assign o = 2;
  end
endmodule

module top;
  int a, b;
  child #($) u0 (.o(a));
  child #(-1) u1 (.o(b));

  initial begin
    #1;
    $display(":assert: (%0d == 1)", a);
    $display(":assert: (%0d == 2)", b);
  end
endmodule
