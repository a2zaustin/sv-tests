// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/394
// Based on https://github.com/aionhw/xezim/issues/931


/*
:name: array_pattern_key_precedence
:description: index keys take precedence over type keys, and type keys over default
:tags: 10.9.1
:type: simulation elaboration parsing
*/
module top;
  localparam int IDX = 2;
  typedef int row_t[2];
  row_t m[2], n[2];
  int v[4];

  assign n = '{row_t: '{7, 8}, default: 0};

  initial begin
    m = '{row_t: '{7, 8}, default: 0};
    v = '{IDX: 9, int: 5, default: 3};
    #1;
    $display(":assert: ([%0d, %0d, %0d, %0d] == [7, 8, 7, 8])", m[0][0], m[0][1], m[1][0], m[1][1]);
    $display(":assert: ([%0d, %0d, %0d, %0d] == [7, 8, 7, 8])", n[0][0], n[0][1], n[1][0], n[1][1]);
    $display(":assert: ([%0d, %0d, %0d, %0d] == [5, 5, 9, 5])", v[0], v[1], v[2], v[3]);
  end
endmodule
