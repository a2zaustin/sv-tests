// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/787


/*
:name: buf_not_multiple_outputs
:description: buf and not drive several outputs and turn a z input into x
:tags: 28.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a;
  wire b1, b2, b3, n1, n2;

  buf g1 (b1, b2, b3, a);
  not g2 (n1, n2, a);

  initial begin
    a = 0; #1 $display(":assert: ('%b' == '00011')", {b1, b2, b3, n1, n2});
    a = 1; #1 $display(":assert: ('%b' == '11100')", {b1, b2, b3, n1, n2});
    a = 1'bx; #1 $display(":assert: ('%b' == 'xxxxx')", {b1, b2, b3, n1, n2});
    a = 1; #1;
    a = 1'bz; #1 $display(":assert: ('%b' == 'xxxxx')", {b1, b2, b3, n1, n2});
  end
endmodule
