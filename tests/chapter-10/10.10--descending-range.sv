// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1322
// Based on https://github.com/aionhw/xezim/issues/2211


/*
:name: unpacked_concat_descending_range
:description: unpacked array concatenation fills targets and reads operands from left to right
:tags: 10.10
:type: simulation elaboration parsing
*/
module top;
  int one = 1;
  int up[0:2] = '{2, 3, 4};
  int down[3:0];
  int src[1:0];
  int r[0:2];

  initial begin
    down = {one, up};
    $display(":assert: ([%0d, %0d, %0d, %0d] == [1, 2, 3, 4])", down[3], down[2], down[1], down[0]);
    src[1] = 8;
    src[0] = 9;
    r = {one, src};
    $display(":assert: ([%0d, %0d, %0d] == [1, 8, 9])", r[0], r[1], r[2]);
  end
endmodule
