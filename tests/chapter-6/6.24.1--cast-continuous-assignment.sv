// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/361
// Based on https://github.com/aionhw/xezim/issues/2845


/*
:name: cast_continuous_assignment
:description: casts to 2-state and narrower signed types in continuous assignments
:tags: 6.24.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] unknown = 4'b1x0z;
  logic signed [9:0] x = 10'h200;
  logic known;
  longint narrow;

  assign known = (int'(unknown) == 8);
  assign narrow = byte'(x);

  initial begin
    #1;
    $display(":assert: ('%b' == '1')", known);
    $display(":assert: (%0d == 0)", narrow);
    x = 10'h37f;
    #1;
    $display(":assert: (%0d == 127)", narrow);
    x = 10'h0ff;
    #1;
    $display(":assert: (%0d == -1)", narrow);
  end
endmodule
