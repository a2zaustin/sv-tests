// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/521
// Based on https://github.com/aionhw/xezim-core/issues/507


/*
:name: rtran_chain_strength
:description: every rtran of a chain reduces the strength once more
:tags: 28.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d = 1;
  wire a, b, c;
  wire p, q, r;

  // declared away from the driver first
  assign c = d;
  rtran t1 (a, b);
  rtran t2 (b, c);

  assign p = d;
  rtranif1 t3 (p, q, 1'b1);
  rtranif0 t4 (q, r, 1'b0);

  initial begin
    #1;
    $display(":assert: ('%v' == 'We1')", a);
    $display(":assert: ('%v' == 'Pu1')", b);
    $display(":assert: ('%v' == 'St1')", c);
    $display(":assert: ('%v' == 'St1')", p);
    $display(":assert: ('%v' == 'Pu1')", q);
    $display(":assert: ('%v' == 'We1')", r);
  end
endmodule
