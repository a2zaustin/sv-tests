// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/659
// Based on https://github.com/aionhw/xezim-core/issues/562


/*
:name: cond_op_unpacked_array_operands
:description: conditional operator with unpacked array operands
:tags: 11.4.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic sel = 0;
  int a[2] = '{11, 12};
  int b[2] = '{21, 22};
  int c[2], w[2];
  int da[] = '{1, 2, 3};
  int db[] = '{4};
  int d[];

  assign w = sel ? a : b;

  initial begin
    c = sel ? a : b;
    d = sel ? da : db;
    #1;
    $display(":assert: ([%0d, %0d] == [21, 22])", c[0], c[1]);
    $display(":assert: ([%0d, %0d] == [21, 22])", w[0], w[1]);
    $display(":assert: ([%0d, %0d] == [1, 4])", d.size(), d[0]);
    sel = 1;
    c = sel ? a : b;
    d = sel ? da : db;
    #1;
    $display(":assert: ([%0d, %0d] == [11, 12])", c[0], c[1]);
    $display(":assert: ([%0d, %0d] == [11, 12])", w[0], w[1]);
    $display(":assert: ([%0d, %0d] == [3, 3])", d.size(), d[2]);
  end
endmodule
